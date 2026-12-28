# Builds one tool from its Git source and installs it as root.
#
# Inputs, from the environment:
#   APP            tool name (con, procserv, conserver)
#   REPO, REF      source repository and version; an empty REF takes the default branch
#   SRC_PATH       empty: build in a temporary directory that is removed afterwards
#                  set: keep the source there; the path owner clones and builds it
#   SRC_NAME       directory name of a temporary checkout
#   INIT_DIR       directory that make init creates inside the checkout, or empty
#   BUILD_TARGETS  make targets run in order; empty runs plain make
#   INSTALL_ARGS   arguments of the make run that installs
#   INSTALLED      installed files whose checksums the install record keeps
#
# The path owner is the owner of SRC_PATH, or of its nearest existing parent when
# it does not exist yet. A kept source is built by that owner and installed by
# root, so that owner is trusted with root. A kept source that already holds
# INIT_DIR is not fetched again, so edits in it are built as they are; after the
# repository version changes, the run stops until INIT_DIR is removed.
#
# A temporary build writes an install record. While the record names the same
# repository and requested commit and the files in INSTALLED are unchanged, the
# next run builds nothing and prints SOURCE_BUILD_UNCHANGED. Removing the record
# builds again. A kept source is always built, and it removes the record.

set -euo pipefail

function die {
    printf 'error: %s\n' "$*" >&2
    exit 1
}

function as_owner {
    if [[ "${owner}" == root ]]; then
        "$@"
    else
        sudo -H -u "${owner}" "$@"
    fi
}

# Refuses a path that anyone other than root and the owner can change.
function require_private_chain {
    local dir="$1" user group mode members
    while :; do
        read -r user group mode < <(stat -c '%U %G %a' -- "${dir}")
        [[ "${user}" == root || "${user}" == "${owner}" ]] \
            || die "source path crosses a directory of another user: ${dir}"
        (( (8#${mode} & 8#002) == 0 )) || die "source path is writable by everyone: ${dir}"
        if (( (8#${mode} & 8#020) != 0 )) && [[ "${group}" != root ]]; then
            members="$(getent group "${group}" | cut -d: -f4)"
            [[ "${group}" == "${owner}" && ( -z "${members}" || "${members}" == "${owner}" ) ]] \
                || die "source path is writable by a shared group: ${dir}"
        fi
        [[ "${dir}" != / ]] || break
        dir="$(dirname -- "${dir}")"
    done
}

function resolve_ref {
    local name
    for name in "refs/tags/${REF}" "refs/remotes/origin/${REF}" "${REF}"; do
        if as_owner git -C "${src}" rev-parse -q --verify "${name}^{commit}" >/dev/null; then
            printf '%s\n' "${name}"
            return 0
        fi
    done
    die "requested version not found: ${REF}"
}

function update_kept_source {
    local origin target
    origin="$(as_owner git -C "${src}" remote get-url origin)"
    [[ "${origin}" == "${REPO}" ]] || die "source path holds another repository: ${src}"
    [[ -n "${REF}" ]] || return 0
    as_owner git -C "${src}" fetch --tags origin
    target="$(resolve_ref)"
    as_owner git -C "${src}" checkout --detach "${target}"
}

function clone_source {
    as_owner git clone "${REPO}" "${src}"
    if [[ -n "${REF}" ]]; then
        as_owner git -C "${src}" checkout "${REF}"
    fi
}

# Prints the commit that REF names in the repository. A short hash that names no
# tag or branch is printed as it is and compared as a prefix.
function wanted_commit {
    local listing
    if [[ "${REF}" =~ ^[0-9a-f]{40}$ ]]; then
        printf '%s\n' "${REF}"
        return 0
    fi
    if [[ -z "${REF}" ]]; then
        listing="$(git ls-remote "${REPO}" HEAD)"
    else
        listing="$(git ls-remote "${REPO}" "refs/tags/${REF}^{}" "refs/tags/${REF}" "refs/heads/${REF}")"
    fi
    if [[ -n "${listing}" ]]; then
        awk -v peeled="refs/tags/${REF}^{}" -v tag="refs/tags/${REF}" \
            '$2 == peeled { p = $1 } $2 == tag { t = $1 } { any = $1 }
             END { if (p != "") print p; else if (t != "") print t; else print any }' <<< "${listing}"
    elif [[ "${REF}" =~ ^[0-9a-f]{7,39}$ ]]; then
        printf '%s\n' "${REF}"
    fi
}

function up_to_date {
    local repo commit wanted file
    local manifest=/etc/iocrunner-bake.manifest
    [[ -f "${install_record}" ]] || return 1
    if [[ -f "${manifest}" ]]; then
        grep -q "^app_${APP} " "${manifest}" || return 1
    fi
    repo="$(sed -n 's/^repo=//p' "${install_record}")"
    commit="$(sed -n 's/^commit=//p' "${install_record}")"
    [[ "${repo}" == "${REPO}" ]] || return 1
    wanted="$(wanted_commit)"
    [[ -n "${wanted}" && "${commit}" == "${wanted}"* ]] || return 1
    for file in ${INSTALLED}; do
        grep -qxF -- "file=$(sha256sum -- "${file}" 2>/dev/null)" "${install_record}" || return 1
    done
}

function write_install_record {
    local file tmp
    install -d -m 0755 "${install_record%/*}"
    tmp="$(mktemp "${install_record}.XXXXXX")"
    {
        printf 'repo=%s\n' "${REPO}"
        printf 'commit=%s\n' "$(git -C "${src}" rev-parse HEAD)"
        for file in ${INSTALLED}; do
            printf 'file=%s\n' "$(sha256sum -- "${file}")"
        done
    } > "${tmp}"
    chmod 0644 "${tmp}"
    mv -f -- "${tmp}" "${install_record}"
}

# bash reads this script from standard input, so the work runs inside a function
# with standard input closed: a recipe that prompts must not consume the script.
function main {
    owner=root
    record_env=()
    install_record="/usr/local/share/source-build/${APP}"
    if [[ -z "${SRC_PATH}" ]]; then
        if up_to_date; then
            printf 'SOURCE_BUILD_UNCHANGED\n'
            return 0
        fi
        workspace="$(mktemp -d "/tmp/${APP}-build.XXXXXX")"
        trap 'rm -rf -- "${workspace}"' EXIT
        trap 'exit 1' HUP INT TERM
        src="${workspace}/${SRC_NAME}"
        clone_source
    else
        [[ "${SRC_PATH}" == /* ]] || die "source path must be absolute: ${SRC_PATH}"
        src="$(realpath -m -- "${SRC_PATH}")"
        anchor="${src}"
        while [[ ! -e "${anchor}" ]]; do
            anchor="$(dirname -- "${anchor}")"
        done
        owner="$(stat -c %U -- "${anchor}")"
        require_private_chain "${anchor}"
        if [[ -d "${src}/.git" ]]; then
            update_kept_source
        elif [[ -e "${src}" && ( ! -d "${src}" || -n "$(ls -A -- "${src}")" ) ]]; then
            die "not a Git checkout, left untouched: ${src}"
        else
            clone_source
        fi
        # Git accepts a checkout of another user for root only when SUDO_UID names that user.
        if [[ "${owner}" != root ]]; then
            record_env=("SUDO_UID=$(id -u "${owner}")")
            # The recorder and the install step run as root inside the source; give
            # what they write back to the owner, also when a step fails.
            trap 'chown -R -h -- "${owner}:" "${src}"' EXIT
        fi
    fi

    env "${record_env[@]}" /usr/local/sbin/record-iocrunner-source "app_${APP}" "${REPO}" "${src}"

    read -r -a targets <<< "${BUILD_TARGETS}"
    init_mark=""
    if [[ -n "${SRC_PATH}" && -n "${INIT_DIR}" ]]; then
        init_mark="${src}/.git/source-build-init"
        head_commit="$(as_owner git -C "${src}" rev-parse HEAD)"
        if [[ -d "${src}/${INIT_DIR}" ]]; then
            [[ ! -f "${init_mark}" || "$(< "${init_mark}")" == "${head_commit}" ]] \
                || die "fetched for another version, remove it to fetch again: ${src}/${INIT_DIR}"
            printf '%s\n' "${head_commit}" > "${init_mark}"
            kept_targets=()
            for target in "${targets[@]}"; do
                [[ "${target}" == init ]] || kept_targets+=("${target}")
            done
            targets=("${kept_targets[@]}")
        fi
    fi

    # No record describes the installed files until this build has finished.
    rm -f -- "${install_record}"

    cd "${src}"
    if [[ "${#targets[@]}" -eq 0 ]]; then
        as_owner make
    else
        for target in "${targets[@]}"; do
            as_owner make "${target}"
            if [[ "${target}" == init && -n "${init_mark}" ]]; then
                printf '%s\n' "${head_commit}" > "${init_mark}"
            fi
        done
    fi
    read -r -a install_args <<< "${INSTALL_ARGS}"
    env "${record_env[@]}" make "${install_args[@]}"
    if [[ -z "${SRC_PATH}" ]]; then
        write_install_record
    fi
}

main </dev/null
