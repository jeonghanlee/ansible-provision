#!/bin/bash -p
# Installs a checksum-pinned Maven assembly through the matching aa-env rules.
# Configuration is literal TSV data; database credentials stay on the target.
set -euo pipefail
export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
export LC_ALL=C
unset BASH_ENV ENV CDPATH GIT_DIR GIT_WORK_TREE GIT_CONFIG_COUNT MAKEFLAGS MFLAGS
umask 0077

readonly CONFIG=/etc/ansible-provision/archiver-install.tsv
readonly STATE=/var/lib/ansible-provision/archiver
readonly CACHE=/var/cache/ansible-provision/archiver
readonly UNIT=archiver-install.service
readonly APP_UNIT=epicsarchiverap-maven.service
declare -A cfg=()
mode=launch
force=false

function die {
    printf 'ARCHIVER_INSTALL_PRECONDITION: %s\n' "$*" >&2
    exit 2
}

function root_directory_path {
    local directory="$1" permissions
    while [[ "${directory}" != / ]]; do
        [[ ! -L "${directory}" ]] || die "root execution path contains a symlink"
        if [[ -e "${directory}" ]]; then
            [[ -d "${directory}" && "$(stat -c %u "${directory}")" == 0 ]] || die "root execution path must belong to root"
            permissions=$(stat -c %a "${directory}")
            (( (8#${permissions} & 022) == 0 )) || die "root execution path must not be writable by group or others"
        fi
        directory="${directory%/*}"
        directory="${directory:-/}"
    done
}

function read_config {
    local key value
    [[ -f "${CONFIG}" && ! -L "${CONFIG}" ]] || die "missing regular configuration"
    [[ "$(stat -c %u "${CONFIG}")" == 0 ]] || die "configuration must belong to root"
    [[ "$(stat -c %a "${CONFIG}")" == 600 ]] || die "configuration must have mode 0600"
    while IFS=$'\t' read -r key value; do
        value="${value//$'\r'/}"
        case "${key}" in
            distribution_id|distribution_url|distribution_sha256|war_mgmt|war_engine|war_etl|war_retrieval|env_repo|env_ref|src_ref|src_parent|group|user|gid|site|install_parent|storage|heap|java_opts|loglevel|ca_addr|ca_auto|sts_gran|sts_hold|mts_gran|mts_hold|lts_gran|db_socket|db_name|db_user|pass_file) ;;
            *) die "unknown configuration key" ;;
        esac
        [[ ! -v "cfg[${key}]" ]] || die "duplicate configuration key: ${key}"
        cfg["${key}"]="${value}"
    done < "${CONFIG}"
}

function validate_config {
    local key rank previous=0 supplied=0
    for key in distribution_sha256 war_mgmt war_engine war_etl war_retrieval; do
        [[ "${cfg[${key}]:-}" =~ ^[0-9a-f]{64}$ ]] || die "${key} requires a SHA-256"
    done
    for key in env_ref src_ref; do
        [[ "${cfg[${key}]:-}" =~ ^[0-9a-f]{40}$ ]] || die "${key} requires a full commit"
    done
    [[ "${cfg[distribution_id]:-}" =~ ^[A-Za-z0-9][A-Za-z0-9._-]*$ ]] || die "invalid distribution identity"
    case "${cfg[distribution_url]:-}" in
        https://?*|http://?*|file:///?*) ;;
        *) die "distribution_url requires an HTTP(S) or absolute file URL" ;;
    esac
    [[ "${cfg[env_repo]:-}" =~ ^https://[A-Za-z0-9./_-]+$ ]] || die "invalid env repository URL"
    for key in src_parent install_parent storage pass_file; do
        [[ "${cfg[${key}]:-}" =~ ^/[A-Za-z0-9_./-]+$ && "${cfg[${key}]}" != / ]] || die "invalid ${key} path"
        [[ "/${cfg[${key}]}/" != *'/../'* && "/${cfg[${key}]}/" != *'/./'* ]] || die "noncanonical ${key} path"
    done
    for key in group user db_name db_user site; do
        [[ "${cfg[${key}]:-}" =~ ^[A-Za-z_][A-Za-z0-9_-]*$ ]] || die "invalid ${key}"
    done
    [[ -z "${cfg[gid]}" || "${cfg[gid]}" =~ ^[1-9][0-9]*$ ]] || die "invalid group ID"
    [[ "${cfg[heap]}" =~ ^[1-9][0-9]*[MG]$ ]] || die "invalid JVM heap"
    [[ "${cfg[java_opts]}" != *[!0-9A-Za-z.:_,=/*%+\ -]* ]] || die "invalid JVM options"
    case "${cfg[loglevel]}" in ''|OFF|FATAL|ERROR|WARN|INFO|DEBUG|TRACE|ALL) ;; *) die "invalid log level" ;; esac
    [[ "${cfg[ca_addr]}" != *[!0-9A-Za-z.:_\ -]* ]] || die "invalid CA address list"
    case "${cfg[ca_auto]}" in ''|YES|NO) ;; *) die "invalid CA auto address setting" ;; esac
    [[ "${cfg[ca_auto]}" != NO || -n "${cfg[ca_addr]}" ]] || die "CA auto NO requires an address list"
    for key in sts_gran mts_gran lts_gran; do
        case "${cfg[${key}]}" in
            '') continue ;;
            PARTITION_5MIN) rank=1 ;; PARTITION_15MIN) rank=2 ;;
            PARTITION_30MIN) rank=3 ;; PARTITION_HOUR) rank=4 ;;
            PARTITION_DAY) rank=5 ;; PARTITION_MONTH) rank=6 ;;
            PARTITION_YEAR) rank=7 ;; *) die "invalid store granularity" ;;
        esac
        (( rank > previous )) || die "store granularities must increase from STS to LTS"
        previous="${rank}"
        supplied=$((supplied + 1))
    done
    [[ "${supplied}" == 0 || "${supplied}" == 3 ]] || die "set all three store granularities or none"
    for key in sts_hold mts_hold; do
        [[ -z "${cfg[${key}]}" || "${cfg[${key}]}" =~ ^[1-9][0-9]*$ ]] || die "invalid store hold"
    done
    if [[ "${cfg[db_socket]}" == auto ]]; then
        if [[ -f /etc/redhat-release ]]; then cfg[db_socket]=/run/mariadb/mariadb.sock
        else cfg[db_socket]=/run/mysqld/mysqld.sock; fi
    fi
    [[ "${cfg[db_socket]}" =~ ^/[A-Za-z0-9_./-]+$ ]] || die "distribution requires a MariaDB Unix socket"
}

function config_hash {
    # A transport locator may change without changing the selected artifact.
    grep -v $'^distribution_url\t' "${CONFIG}" | sha256sum | cut -d ' ' -f 1
}

function instances_live {
    local instance args
    systemctl is-active --quiet "${APP_UNIT}" || return 1
    args=$(ps -ww -C java -o args=) || return 1
    for instance in mgmt engine etl retrieval; do
        [[ "${args}" == *"-Dcatalina.base=${cfg[install_parent]}/epicsarchiverap-maven/${instance} "* ]] || return 1
    done
}

function launch {
    local state want existing proxy_key
    local -a environment=()
    state=$(systemctl is-active "${UNIT}" 2>/dev/null) || true
    case "${state}" in
        active|activating|deactivating|reloading) printf '%s\n' ARCHIVER_INSTALL_RUNNING; return ;;
    esac
    want=$(config_hash)
    if [[ -d "${cfg[install_parent]}/epicsarchiverap-maven" && "${force}" != true ]]; then
        [[ -s "${STATE}/install.config" ]] || die "installed appliance has no distribution stamp; explicit reinstall required"
        existing=$(cat "${STATE}/install.config")
        [[ "${existing}" == "${want}" ]] || die "configuration or artifact drift; explicit archiver_force_reinstall required"
        if instances_live; then printf '%s\n' ARCHIVER_INSTALL_SKIPPED
        else systemctl restart "${APP_UNIT}"; printf '%s\n' ARCHIVER_INSTALL_REPAIRED; fi
        return
    fi
    [[ -S "${cfg[db_socket]}" && -s "${cfg[pass_file]}" ]] || die "apply mariadb_uds before installation"
    install -d -m 0700 "${STATE}"
    if [[ -e "${STATE}/install.done" ]]; then
        mv "${STATE}/install.done" "${STATE}/install.done.$(date -u +%Y%m%dT%H%M%S%N).previous"
    fi
    # Package managers and Git retain the provider's native configuration.
    # Forward existing proxy values as data without sourcing profile scripts.
    for proxy_key in http_proxy https_proxy ftp_proxy no_proxy HTTP_PROXY HTTPS_PROXY FTP_PROXY NO_PROXY; do
        if [[ -v "${proxy_key}" ]]; then environment+=("--setenv=${proxy_key}=${!proxy_key}"); fi
    done
    systemd-run --unit="${UNIT}" --collect "${environment[@]}" /usr/local/sbin/archiver-install.bash --install "${force}"
    printf '%s\n' ARCHIVER_INSTALL_STARTED
}

function install_appliance {
    local cache package attempt payload listing member detail component actual
    local top src java_home db_pass key value install_root backup
    local -a native_make=()
    [[ -S "${cfg[db_socket]}" && -s "${cfg[pass_file]}" ]] || die "missing database prerequisite"
    if [[ -f /etc/redhat-release ]]; then
        java_home=/usr/lib/jvm/java-21-openjdk
        dnf install -y git tree make unzip sed curl wget
    elif [[ -f /etc/debian_version ]]; then
        java_home=/usr/lib/jvm/java-21-openjdk-amd64
        export DEBIAN_FRONTEND=noninteractive
        apt-get update
        apt-get install -y git tree make unzip sed curl wget
    else die "unsupported OS family"; fi
    [[ -x "${java_home}/bin/java" ]] || die "apply java first"
    [[ -x /opt/tomcat9/bin/catalina.sh && -s /opt/tomcat9/lib/catalina.jar ]] || die "apply tomcat first"
    install -d -m 0700 "${CACHE}"
    cache="${CACHE}/${cfg[distribution_sha256]}"
    [[ ! -L "${cache}" ]] || die "cache must not be a symlink"
    install -d -m 0700 "${cache}"
    package="${cache}/distribution.tar.gz"
    [[ ! -L "${package}" ]] || die "package must not be a symlink"
    if [[ ! -f "${package}" ]]; then
        attempt=$(mktemp -d "${cache}/download.XXXXXXXX")
        curl --fail --location --output "${attempt}/distribution.tar.gz" "${cfg[distribution_url]}"
        printf '%s  %s\n' "${cfg[distribution_sha256]}" "${attempt}/distribution.tar.gz" | sha256sum --check --status
        mv "${attempt}/distribution.tar.gz" "${package}"
    fi
    printf '%s  %s\n' "${cfg[distribution_sha256]}" "${package}" | sha256sum --check --status
    listing=$(tar -tzf "${package}")
    while IFS= read -r member; do
        [[ "${member}" != /* && "/${member}/" != *'/../'* && "${member}" != *$'\t'* ]] || die "unsafe archive member"
    done <<< "${listing}"
    detail=$(tar -tvzf "${package}")
    while IFS= read -r member; do
        case "${member:0:1}" in -|d) ;; *) die "archive must contain only regular files and directories" ;; esac
    done <<< "${detail}"
    payload=$(mktemp -d "${cache}/payload.XXXXXXXX")
    tar --no-same-owner --no-same-permissions -xzf "${package}" -C "${payload}"
    for component in mgmt engine etl retrieval; do
        [[ -s "${payload}/${component}.war" ]] || die "missing ${component}.war"
        actual=$(sha256sum "${payload}/${component}.war")
        [[ "${actual%% *}" == "${cfg[war_${component}]}" ]] || die "${component}.war hash mismatch"
    done
    for component in core appserver jul api; do
        compgen -G "${payload}/tomcat-log4j/log4j-${component}-*.jar" >/dev/null || die "missing Tomcat Log4j ${component}"
    done
    [[ -s "${payload}/install_scripts/archappl_mysql.sql" ]] || die "missing packaged MariaDB schema"

    if ! getent group "${cfg[group]}" >/dev/null; then
        if [[ -n "${cfg[gid]}" ]]; then groupadd -g "${cfg[gid]}" "${cfg[group]}"
        else groupadd "${cfg[group]}"; fi
    fi
    if ! id "${cfg[user]}" >/dev/null 2>&1; then
        useradd --system -g "${cfg[group]}" -M -s /usr/sbin/nologin "${cfg[user]}"
    fi
    top="${cfg[src_parent]}/epicsarchiverap-env"
    [[ ! -L "${cfg[src_parent]}" && ! -L "${top}" ]] || die "source paths must not be symlinks"
    install -d -m 0755 "${cfg[src_parent]}"
    if [[ ! -e "${top}" ]]; then git clone "${cfg[env_repo]}" "${top}"; fi
    git -C "${top}" checkout --detach "${cfg[env_ref]}"
    [[ "$(git -C "${top}" rev-parse HEAD)" == "${cfg[env_ref]}" ]] || die "env commit mismatch"
    printf 'SRC_TAG:=%s\n' "${cfg[src_ref]}" > "${top}/configure/RELEASE.local"
    # Native src_version reads this checkout's Git identity. No build runs.
    # The native SQL helper requires Make's path queries without directory banners.
    cd "${top}"
    make init
    src="${top}/epicsarchiverap-maven-src"
    [[ "$(git -C "${src}" rev-parse HEAD)" == "${cfg[src_ref]}" ]] || die "Maven metadata commit mismatch"
    IFS= read -r db_pass < "${cfg[pass_file]}"
    [[ "${db_pass}" =~ ^[A-Za-z0-9]+$ ]] || die "password is not supported by the native Make renderer"
    [[ ! -L "${cfg[src_parent]}/CONFIG_SITE.local" && ! -L "${cfg[src_parent]}/CONFIG_EPICSENV.local" ]] || die "configuration paths must not be symlinks"
    {
        printf 'AA_USERID:=%s\nAA_GROUPID:=%s\nJAVA_HOME=%s\nTOMCAT_HOME=/opt/tomcat9\n' "${cfg[user]}" "${cfg[group]}" "${java_home}"
        printf 'DB_BACKEND:=mariadb\nDB_NAME=%s\nDB_USER=%s\nDB_USER_PASS=%s\nDB_SOCKET:=%s\n' "${cfg[db_name]}" "${cfg[db_user]}" "${db_pass}" "${cfg[db_socket]}"
        printf 'ARCHAPPL_STORAGE_TOP=%s\nAA_INSTALL_PATH=%s\nAA_JAVA_HEAPSIZE=%s\nARCHAPPL_SITEID:=%s\n' "${cfg[storage]}" "${cfg[install_parent]}" "${cfg[heap]}" "${cfg[site]}"
        for key in 'AA_JAVA_OPTS:java_opts' 'ARCHAPPL_ROOT_LOGGER_LEVEL:loglevel' 'ARCHAPPL_STS_GRANULARITY:sts_gran' 'ARCHAPPL_STS_HOLD:sts_hold' 'ARCHAPPL_MTS_GRANULARITY:mts_gran' 'ARCHAPPL_MTS_HOLD:mts_hold' 'ARCHAPPL_LTS_GRANULARITY:lts_gran'; do
            value="${cfg[${key#*:}]}"
            if [[ -n "${value}" ]]; then printf '%s:=%s\n' "${key%%:*}" "${value}"; fi
        done
    } > "${cfg[src_parent]}/CONFIG_SITE.local"
    chmod 0600 "${cfg[src_parent]}/CONFIG_SITE.local"
    {
        if [[ -n "${cfg[ca_addr]}" ]]; then printf 'EPICS_CA_ADDR_LIST:=%s\n' "${cfg[ca_addr]}"; fi
        if [[ -n "${cfg[ca_auto]}" ]]; then printf 'EPICS_CA_AUTO_ADDR_LIST:=%s\n' "${cfg[ca_auto]}"; fi
    } > "${cfg[src_parent]}/CONFIG_EPICSENV.local"
    # Make command-line variables override the producer's immediate assignments.
    native_make=(make "ARCHAPPL_WARS_TARGET_PATH=${payload}" "SQL_AA_ORIG_SQL=${payload}/install_scripts/archappl_mysql.sql")
    "${native_make[@]}" db.conf
    "${native_make[@]}" conf.archapplproperties
    "${native_make[@]}" sql.fill
    actual=$(MYSQL_PWD="${db_pass}" mysql --protocol=SOCKET --socket="${cfg[db_socket]}" -u "${cfg[db_user]}" -N -B "${cfg[db_name]}" -e "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='${cfg[db_name]}' AND table_name IN ('PVTypeInfo','PVAliases','ArchivePVRequests','ExternalDataServers')")
    [[ "${actual}" == 4 ]] || die "the application account cannot read all four schema tables"
    install_root="${cfg[install_parent]}/epicsarchiverap-maven"
    if [[ -e "${install_root}" ]]; then
        [[ "${force}" == true ]] || die "an appliance appeared during installation"
        systemctl stop "${APP_UNIT}"
        backup="${install_root}.previous.$(date -u +%Y%m%dT%H%M%S%N)"
        mv "${install_root}" "${backup}"
    fi
    "${native_make[@]}" conf.storage
    "${native_make[@]}" install
    "${native_make[@]}" sd_start
    systemctl is-active --quiet "${APP_UNIT}"
    install -d -m 0700 "${STATE}"
    config_hash > "${STATE}/install.config.new"
    mv "${STATE}/install.config.new" "${STATE}/install.config"
    printf '%s\n' "${payload}" > "${STATE}/payload.path"
    touch "${STATE}/install.done"
    printf '%s\n' ARCHIVER_INSTALL_COMPLETE
}

[[ "${EUID}" == 0 ]] || die "root is required"
[[ $- == *p* ]] || die "execute directly or with bash -p"
case "${1:-}" in
    --check) mode=check ;;
    --install) mode=install; force="${2:-false}" ;;
    --force) force=true ;;
    '') ;;
    *) die "unknown operation" ;;
esac
[[ "${force}" == true || "${force}" == false ]] || die "invalid reinstall selection"
read_config
validate_config
root_directory_path "${STATE}"
root_directory_path "${CACHE}"
root_directory_path "${cfg[src_parent]}"
root_directory_path "${cfg[install_parent]}"
case "${mode}" in
    check) printf '%s\n' ARCHIVER_INSTALL_INPUTS_VALID ;;
    install) install_appliance ;;
    launch) launch ;;
esac
