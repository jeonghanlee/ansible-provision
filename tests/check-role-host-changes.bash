#!/usr/bin/env bash
#
# Verifies the host-state behavior of the con, procserv, conserver, nfs_sim and
# iocrunner roles by running the shipped operator playbooks against disposable
# Rocky Linux 8.10 and Debian 13 containers.
#
# Boundaries of the run:
#   - nfs_sim starts at the symlink task; a container runs no NFS server.
#   - The ioc group cases start at the member read, except the both-lists and
#     check-mode cases, which run the whole operator. The ioc-runner deployment
#     task is not covered.
#   - Build cases that observe the workspace or force a failure, and all kept
#     source cases, use local Git repositories with fixture Makefiles.
#
# Usage: check-role-host-changes.bash [--mutations [id...]]
#
# Single-quoted expressions are expanded later, by eval or inside a container.
# shellcheck disable=SC2016

set -euo pipefail

declare -g SCRIPT_DIR TOP WORKSPACE TREE INVENTORY RUN_LOG
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TOP="$(cd "${SCRIPT_DIR}/.." && pwd)"
TREE="${ROLE_TREE:-${TOP}}"

declare -gr HOST_ROCKY="rhc-$$-rocky8"
declare -gr HOST_DEB="rhc-$$-deb13"
declare -gar HOSTS=("${HOST_ROCKY}" "${HOST_DEB}")
declare -gr LINK="/home/vmadmin/gitsrc-nfs-sim"
declare -gr TARGET="/home/nfs/simulation/vmadmin/gitsrc"

# Mutation id, file, search text, replacement, expected failing checks.
declare -gar MUTATIONS=(
    'always-build|roles/common/files/source-build.bash|if up_to_date; then|if false; then|U1'
    'any-commit|roles/common/files/source-build.bash|[[ -n "${wanted}" && "${commit}" == "${wanted}"* ]] \|\| return 1|true|U2 U4'
    'any-file|roles/common/files/source-build.bash|"${install_record}" \|\| return 1\n    done|"${install_record}" \|\| true\n    done|U3'
    'keep-record|roles/common/files/source-build.bash|    rm -f -- "${install_record}"|    true|U5'
    'ignored-step|roles/common/files/source-build.bash|as_owner make\n    else|as_owner make \|\| true\n    else|B4'
    'fixed-path|roles/common/files/source-build.bash|src="${workspace}/${SRC_NAME}"|src="/tmp/${APP}"; rm -rf "${src}"|B1 B2'
    'link-guard|roles/nfs_sim/tasks/main.yml|    if [ -e "$link" ] && [ ! -L "$link" ]; then|    if false; then|N4'
    'both-lists|roles/iocrunner/tasks/main.yml|intersect(epics_ioc_engineers_removed) \| length == 0|intersect(epics_ioc_engineers_removed) \| length >= 0|G4'
    'no-install|roles/procserv/tasks/main.yml|INSTALL_ARGS="install" /bin/bash|INSTALL_ARGS="--version" /bin/bash|B3'
    'root-build|roles/common/files/source-build.bash|as_owner make "${target}"|make "${target}"|K1'
    'no-chown|roles/common/files/source-build.bash|chown -R -h -- "${owner}:" "${src}"|true|K2'
    'init-again|roles/common/files/source-build.bash|[[ "${target}" == init ]] \|\| kept_targets|kept_targets|K3'
    'old-upstream|roles/common/files/source-build.bash|\|\| die "fetched for another version|\|\| true "fetched for another version|K4'
    'open-path|roles/common/files/source-build.bash|    require_private_chain "${anchor}"|    true|K5'
    'any-origin|roles/common/files/source-build.bash|\|\| die "source path holds another repository|\|\| true "source path holds another repository|K7'
    'no-link|roles/nfs_sim/tasks/main.yml|      ln -sfn "$target" "$link"\n      chown -h {{ nfs_sim_user }}:{{ nfs_sim_group }} "$link"|      true|N1 N2 N3'
    'relink|roles/nfs_sim/tasks/main.yml|if [ ! -L "$link" ] \|\| [ "$(readlink "$link")" != "$target" ]; then|if true; then|N2'
    'keep-wrong|roles/nfs_sim/tasks/main.yml| \|\| [ "$(readlink "$link")" != "$target" ]; then|; then|N3'
    'no-removal|roles/iocrunner/tasks/main.yml|gpasswd -d "${u}" ioc >/dev/null; state=changed|state=changed|G1 G2'
    'always-changed|roles/iocrunner/tasks/main.yml|    state=unchanged|    state=changed|G2 G3'
    'report|roles/iocrunner/tasks/main.yml|difference(epics_ioc_engineers + epics_ioc_engineers_removed)|difference(epics_ioc_engineers + members)|G5'
    'no-verify|roles/iocrunner/tasks/main.yml|"${u}" >&2\n        exit 1|"${u}" >&2|G6'
    'check-mode|roles/iocrunner/tasks/main.yml|  changed_when: false\n  check_mode: false|  changed_when: false|G7'
)

declare -g TEST_TOTAL=0 TEST_PASSED=0 TEST_FAILED=0 TEST_COMPLETE=0
declare -ga FAILED_DETAILS=() FAILED_IDS=()

function die {
    printf "error: %s\n" "$*" >&2
    exit 2
}

function check {
    local id="$1" name="$2" host="$3"
    shift 3
    TEST_TOTAL=$((TEST_TOTAL + 1))
    if "$@"; then
        TEST_PASSED=$((TEST_PASSED + 1))
        printf "[ PASS ] %s %s (%s)\n" "${id}" "${name}" "${host##*-}"
    else
        TEST_FAILED=$((TEST_FAILED + 1))
        FAILED_IDS+=("${id}")
        FAILED_DETAILS+=("${id} ${name} (${host##*-})")
        printf "[ FAIL ] %s %s (%s)\n" "${id}" "${name}" "${host##*-}"
    fi
}

function in_host {
    local host="$1"
    docker exec "${host}" sh -c "$2"
}

# Runs one operator playbook on one host; sets PLAY_RC and PLAY_OUT.
declare -g PLAY_RC=0 PLAY_OUT=""
function play {
    local host="$1" operator="$2"
    shift 2
    PLAY_RC=0
    PLAY_OUT="$(cd "${TREE}" && ANSIBLE_NOCOLOR=1 ansible-playbook -i "${INVENTORY}" --limit "${host}" \
        "$@" "playbooks/operators/${operator}.yml" 2>&1)" || PLAY_RC=$?
    printf "=== %s %s rc=%s\n%s\n" "${host}" "${operator}" "${PLAY_RC}" "${PLAY_OUT}" >> "${RUN_LOG}"
}

function succeeded { [[ "${PLAY_RC}" -eq 0 ]]; }
function refused_with { [[ "${PLAY_RC}" -ne 0 && "${PLAY_OUT}" == *"$1"* ]]; }

function cleanup {
    local rc=$?
    docker rm -f "${HOSTS[@]}" >/dev/null 2>&1 || true
    printf "\nTotal %d  Passed %d  Failed %d\n" "${TEST_TOTAL}" "${TEST_PASSED}" "${TEST_FAILED}"
    local detail
    for detail in "${FAILED_DETAILS[@]}"; do
        printf "  [FAIL] %s\n" "${detail}"
    done
    if [[ "${TEST_COMPLETE}" -ne 1 ]]; then
        printf "[VERDICT] Incomplete\nRetained: %s\n" "${WORKSPACE}"
        [[ "${rc}" -ne 0 ]] || rc=2
    elif [[ "${TEST_FAILED}" -gt 0 ]]; then
        printf "[VERDICT] Failed\nRetained: %s\n" "${WORKSPACE}"
        rc=1
    else
        printf "[VERDICT] Passed\n"
        rm -rf -- "${WORKSPACE:?}"
    fi
    exit "${rc}"
}

function make_repo {
    local host="$1" name="$2" body="$3"
    printf '%b' "${body}" > "${WORKSPACE}/Makefile.${name}"
    in_host "${host}" "mkdir -p /srv/${name}"
    docker cp "${WORKSPACE}/Makefile.${name}" "${host}:/srv/${name}/Makefile"
    in_host "${host}" "chown -R root:root /srv/${name} && cd /srv/${name} && git init -q \
        && git add Makefile && git -c user.email=t@example.org -c user.name=test commit -qm fixture"
}

function prepare_host {
    local host="$1" image="$2" install="$3"
    docker run -d --rm --name "${host}" "${image}" sleep 3600 >/dev/null
    in_host "${host}" "${install}" >> "${RUN_LOG}" 2>&1 || die "package setup failed on ${host}"
    in_host "${host}" "groupadd ioc && for u in vmadmin alice bob carol; do useradd -m \$u; done \
        && useradd -m -g ioc dora && mkdir -p ${TARGET}"
    make_repo "${host}" observe 'all:\n\t@{ pwd; stat -c "%U %a" ..; } > /srv/observed\ninstall:\n\t@install -m 0755 /bin/true ${DESTDIR}/bin/con\n'
    make_repo "${host}" broken 'all:\n\t@false\ninstall:\n\t@true\n'
    make_repo "${host}" plain 'all:\n\t@true\ninstall:\n\t@install -m 0755 /bin/true ${DESTDIR}/bin/con\n'
    make_repo "${host}" upstream 'init:\n\t@mkdir -p conserver-src && echo fetched > conserver-src/file\nconf:\n\t@true\nbuild:\n\t@id -un > built-by\ninstall:\n\t@id -un > /srv/installed-by && touch installed\n\t@install -m 0755 /bin/true /usr/local/sbin/conserver\n\t@install -m 0755 /bin/true /usr/local/bin/console\n'
    make_repo "${host}" counted 'all:\n\t@echo built >> /srv/builds\ninstall:\n\t@install -m 0755 /bin/true ${DESTDIR}/bin/con\n'
    in_host "${host}" 'cd /srv/counted && git tag v1 && : > /srv/builds && chmod 0666 /srv/builds'
    in_host "${host}" 'for r in plain upstream counted; do git config --system --add safe.directory /srv/$r; \
        git config --system --add safe.directory /srv/$r/.git; done'
    play "${host}" provenance
    succeeded || die "provenance setup failed on ${host}"
}

function build_cases {
    local host="$1" role installed=1
    in_host "${host}" 'mkdir -p /tmp/con && touch /tmp/con/keep'
    play "${host}" con -e repo_con=file:///srv/observe
    check B1 "build runs in a new root-only workspace" "${host}" in_host "${host}" \
        'grep -qE "^/tmp/con-build\.[^/]+/con$" /srv/observed && grep -qx "root 700" /srv/observed'
    check B2 "directory at the former fixed path is untouched" "${host}" in_host "${host}" 'test -f /tmp/con/keep'
    in_host "${host}" 'rm -rf /tmp/con /usr/local/bin/con'
    for role in con procserv conserver; do
        play "${host}" "${role}"
        succeeded || installed=0
    done
    check B3 "con, procserv and conserver install" "${host}" eval \
        '[[ '"${installed}"' -eq 1 ]] && in_host '"${host}"' "test -x /usr/local/bin/con && test -x /usr/local/bin/procServ && test -x /usr/local/sbin/conserver"'
    play "${host}" con -e repo_con=file:///srv/broken
    check B4 "failed make step fails the task and leaves no workspace" "${host}" eval \
        '[[ '"${PLAY_RC}"' -ne 0 ]] && in_host '"${host}"' "! ls -d /tmp/con-build.* >/dev/null 2>&1"'
}

function new_version {
    local host="$1" name="$2"
    in_host "${host}" "cd /srv/${name} && echo next > VERSION && git add VERSION \
        && git -c user.email=t@example.org -c user.name=test commit -qm next && git tag v2"
}

function kept_cases {
    local host="$1"
    local src=/home/alice/gitsrc/conserver
    local con_src=/home/alice/gitsrc/con
    local -a kept=(-e "path_conserver_src=${src}" -e repo_conserver=file:///srv/upstream)
    local -a kept_con=(-e "path_con_src=${con_src}" -e repo_con=file:///srv/plain)

    play "${host}" conserver "${kept[@]}"
    check K1 "kept source is built by its owner and installed by root" "${host}" eval \
        'succeeded && in_host '"${host}"' "grep -qx alice ${src}/built-by && grep -qx root /srv/installed-by"'
    check K2 "kept source belongs to its owner after the run" "${host}" in_host "${host}" \
        "test -d ${src}/.git && test -z \"\$(find ${src} ! -user alice)\""
    in_host "${host}" "echo edited > ${src}/conserver-src/file"
    play "${host}" conserver "${kept[@]}"
    check K3 "second run keeps the edit in the fetched upstream source" "${host}" eval \
        'succeeded && in_host '"${host}"' "grep -qx edited ${src}/conserver-src/file"'
    in_host "${host}" "echo edited-before-version > ${src}/conserver-src/file"
    new_version "${host}" upstream
    play "${host}" conserver "${kept[@]}" -e conserver_version=v2
    check K4 "changed repository version stops before an old upstream build" "${host}" eval \
        'refused_with "fetched for another version" && in_host '"${host}"' "grep -qx edited-before-version ${src}/conserver-src/file"'
    play "${host}" conserver -e path_conserver_src=/tmp/src/conserver -e repo_conserver=file:///srv/upstream
    check K5 "path under a world-writable directory is refused" "${host}" eval \
        'refused_with "writable by everyone" && in_host '"${host}"' "test ! -e /tmp/src"'
    in_host "${host}" "mkdir -p /home/alice/other && echo data > /home/alice/other/file && chown -R alice /home/alice/other"
    play "${host}" conserver -e path_conserver_src=/home/alice/other -e repo_conserver=file:///srv/upstream
    check K6 "directory that is not a checkout is left untouched" "${host}" eval \
        'refused_with "not a Git checkout" && in_host '"${host}"' "grep -qx data /home/alice/other/file"'
    play "${host}" con "${kept_con[@]}"
    succeeded || die "kept con setup failed on ${host}"
    play "${host}" conserver -e "path_conserver_src=${con_src}" -e repo_conserver=file:///srv/upstream
    check K7 "checkout of another repository is refused" "${host}" refused_with "holds another repository"
    new_version "${host}" plain
    play "${host}" con "${kept_con[@]}" -e con_version=v2
    check K8 "requested version is checked out in a kept source" "${host}" eval \
        'succeeded && in_host '"${host}"' "grep -qx next ${con_src}/VERSION"'
}

# The number of builds the counted fixture has run.
function builds {
    in_host "$1" 'test -f /srv/builds && wc -l < /srv/builds || echo 0'
}

function record_cases {
    local host="$1" n
    local -a counted=(-e repo_con=file:///srv/counted)

    play "${host}" con "${counted[@]}"
    n="$(builds "${host}")"
    n="$(builds "${host}")"
    play "${host}" con "${counted[@]}"
    check U1 "same version builds nothing and reports ok" "${host}" eval \
        'succeeded && [[ ${PLAY_OUT} == *"changed=0"* && "$(builds '"${host}"')" == '"${n}"' ]]'
    new_version "${host}" counted
    n="$(builds "${host}")"
    play "${host}" con "${counted[@]}"
    check U4 "new commit on the default branch is built" "${host}" eval \
        'succeeded && [[ ${PLAY_OUT} == *"changed=1"* && "$(builds '"${host}"')" == '"$((n + 1))"' ]]'
    n="$(builds "${host}")"
    play "${host}" con "${counted[@]}" -e con_version=v1
    check U2 "another requested version is built" "${host}" eval \
        'succeeded && [[ ${PLAY_OUT} == *"changed=1"* && "$(builds '"${host}"')" == '"$((n + 1))"' ]]'
    in_host "${host}" 'echo damaged >> /usr/local/bin/con'
    n="$(builds "${host}")"
    play "${host}" con "${counted[@]}" -e con_version=v1
    check U3 "changed installed file is built again" "${host}" eval \
        'succeeded && [[ "$(builds '"${host}"')" == '"$((n + 1))"' ]]'
    n="$(builds "${host}")"
    play "${host}" con "${counted[@]}" -e path_con_src=/home/alice/gitsrc/counted
    play "${host}" con "${counted[@]}" -e path_con_src=/home/alice/gitsrc/counted
    check U5 "kept source is always built and leaves no record" "${host}" eval \
        'succeeded && [[ "$(builds '"${host}"')" == '"$((n + 2))"' ]] && in_host '"${host}"' "test ! -e /usr/local/share/source-build/con"'
}

function link_cases {
    local host="$1" stamp
    local -a start=(--start-at-task "Create user NFS simulation symlink")
    in_host "${host}" "rm -rf ${LINK}"
    play "${host}" nfs_sim "${start[@]}"
    check N1 "absent link is created" "${host}" in_host "${host}" "test \"\$(readlink ${LINK})\" = ${TARGET}"
    stamp="$(in_host "${host}" "stat -c %y ${LINK}" || true)"
    play "${host}" nfs_sim "${start[@]}"
    check N2 "correct link is left as it is" "${host}" in_host "${host}" \
        "test -n '${stamp}' && test \"\$(stat -c %y ${LINK})\" = '${stamp}'"
    in_host "${host}" "rm -f ${LINK} && mkdir -p /srv/other && touch /srv/other/keep && ln -s /srv/other ${LINK}"
    play "${host}" nfs_sim "${start[@]}"
    check N3 "wrong link is replaced and its old target kept" "${host}" in_host "${host}" \
        "test \"\$(readlink ${LINK})\" = ${TARGET} && test -f /srv/other/keep"
    in_host "${host}" "rm -f ${LINK} && mkdir ${LINK} && echo data > ${LINK}/file"
    play "${host}" nfs_sim "${start[@]}"
    check N4 "directory at the link path stops the task and keeps its content" "${host}" eval \
        'refused_with "not a symlink" && in_host '"${host}"' "test ! -L ${LINK} && grep -qx data ${LINK}/file"'
}

function engineers {
    printf '{"epics_ioc_engineers":["vmadmin","alice"],"epics_ioc_engineers_removed":[%s]}' "$1"
}

function members_are {
    [[ "$(in_host "$1" 'getent group ioc | cut -d: -f4')" == "$2" ]]
}

function group_cases {
    local host="$1"
    local -a start=(--start-at-task "Read the ioc group members")
    local all="vmadmin,alice,bob,carol"
    in_host "${host}" "gpasswd -M ${all} ioc >/dev/null"
    play "${host}" iocrunner -C -e "$(engineers '"bob"')"
    check G7 "check mode reports the removal and changes nothing" "${host}" eval \
        '[[ ${PLAY_OUT} == *"To remove: bob"* ]] && succeeded && members_are '"${host}"' '"${all}"
    play "${host}" iocrunner -e "$(engineers '"alice"')"
    check G4 "name in both lists stops the role" "${host}" eval \
        'refused_with "In both epics_ioc_engineers" && members_are '"${host}"' '"${all}"
    in_host "${host}" "gpasswd -M ${all} ioc >/dev/null"
    play "${host}" iocrunner "${start[@]}" -e "$(engineers '"bob"')"
    check G1 "listed name leaves the group" "${host}" eval 'succeeded && members_are '"${host}"' vmadmin,alice,carol'
    check G5 "member on neither list is reported and kept" "${host}" eval \
        '[[ ${PLAY_OUT} == *"Not listed, kept: carol"* ]] && in_host '"${host}"' "id -nG carol | grep -qw ioc"'
    play "${host}" iocrunner "${start[@]}" -e "$(engineers '"bob"')"
    check G2 "second run changes nothing" "${host}" eval 'succeeded && [[ ${PLAY_OUT} == *"changed=0"* ]]'
    play "${host}" iocrunner "${start[@]}" -e "$(engineers '"nosuchuser"')"
    check G3 "name that is not a member changes nothing" "${host}" eval 'succeeded && [[ ${PLAY_OUT} == *"changed=0"* ]]'
    play "${host}" iocrunner "${start[@]}" -e "$(engineers '"dora"')"
    check G6 "primary-group member stops the task" "${host}" refused_with "still in the ioc group: dora"
}

function run_checks {
    local host
    mkdir -p -- "${TOP}/work/tmp"
    WORKSPACE="$(mktemp -d "${TOP}/work/tmp/role-host-changes.XXXXXX")"
    INVENTORY="${WORKSPACE}/inventory.ini"
    RUN_LOG="${WORKSPACE}/run.log"
    printf '[vacua]\n' > "${INVENTORY}"
    printf '%s ansible_connection=community.docker.docker ansible_become=false\n' "${HOSTS[@]}" >> "${INVENTORY}"
    trap cleanup EXIT
    trap 'exit 130' INT
    trap 'exit 143' TERM

    prepare_host "${HOST_ROCKY}" rockylinux:8.10 \
        'dnf install -y git make gcc gcc-c++ autoconf automake libtool openssl-devel pam-devel util-linux shadow-utils sudo tree wget'
    prepare_host "${HOST_DEB}" debian:13-slim \
        'apt-get update && apt-get install -y git make gcc g++ autoconf automake libtool libssl-dev libpam0g-dev sudo tree wget ca-certificates'
    for host in "${HOSTS[@]}"; do
        build_cases "${host}"
        kept_cases "${host}"
        record_cases "${host}"
        link_cases "${host}"
        group_cases "${host}"
    done
    printf "Failed check ids: %s\n" "$(printf '%s\n' "${FAILED_IDS[@]}" | sort -u | tr '\n' ' ')"
    TEST_COMPLETE=1
}

# Each mutation runs the same checks on a mutated copy of the tree and counts
# only when the set of failing check ids equals the prediction.
function run_mutations {
    local row id file old new expected copy out actual retained bad=0
    local wanted known=" "
    for row in "${MUTATIONS[@]}"; do
        known+="${row%%|*} "
    done
    for wanted in "$@"; do
        [[ "${known}" == *" ${wanted} "* ]] || die "unknown mutation id: ${wanted}"
    done
    mkdir -p -- "${TOP}/work/tmp"
    for row in "${MUTATIONS[@]}"; do
        row="${row//\\|/$'\x01'}"
        IFS='|' read -r id file old new expected <<< "${row}"
        [[ "$#" -eq 0 || " $* " == *" ${id} "* ]] || continue
        copy="$(mktemp -d "${TOP}/work/tmp/role-mutant-${id}.XXXXXX")"
        cp -a "${TOP}/ansible.cfg" "${TOP}/playbooks" "${TOP}/roles" "${TOP}/inventory" "${copy}/"
        OLD="${old//$'\x01'/|}" NEW="${new//$'\x01'/|}" perl -0pi -e '
            BEGIN { $old = $ENV{OLD}; $new = $ENV{NEW}; s/\\n/\n/g for $old, $new; }
            $count += s/\Q$old\E/$new/g; END { exit($count == 1 ? 0 : 1) }' "${copy}/${file}" \
            || die "mutation ${id} did not apply exactly once"
        out="$(ROLE_TREE="${copy}" bash "${BASH_SOURCE[0]}" || true)"
        actual="$(sed -n 's/^Failed check ids: //p' <<< "${out}")"
        actual="${actual% }"
        if [[ "${actual}" == "${expected}" ]]; then
            printf "[ KILLED ] %s: %s\n" "${id}" "${actual}"
            rm -rf -- "${copy:?}"
            retained="$(sed -n 's/^Retained: //p' <<< "${out}")"
            [[ "${retained}" != "${TOP}/work/tmp/role-host-changes."* ]] || rm -rf -- "${retained}"
        else
            printf "[ MISMATCH ] %s: expected '%s', failed '%s' (%s)\n" "${id}" "${expected}" "${actual}" "${copy}"
            printf '%s\n' "${out}"
            bad=1
        fi
    done
    return "${bad}"
}

case "${1:-}" in
    "") run_checks ;;
    --mutations) run_mutations "${@:2}" ;;
    *) die "unknown argument: $1" ;;
esac
