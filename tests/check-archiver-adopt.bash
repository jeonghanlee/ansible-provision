#!/usr/bin/env bash
#
# Regression check for archiver_adopt_installed in the archiver_build launch task.
#
# The launch task text is taken from roles/archiver_build/tasks/main.yml and
# rendered by ansible with the shipped role defaults, then executed. Three
# substitutions stand in for the host, so this is not a check on a real host:
#   - the stamp and sentinel paths move from /var/tmp into the workspace;
#   - pgrep and systemctl are stubs on PATH (the process table and systemd);
#   - the installed tree is a minimal directory with a version file.
# The branch under test is the installed-host branch of the shipped script.

set -euo pipefail

declare -g SCRIPT_DIR
declare -g TOP
declare -g WORKSPACE
declare -g PASSED=0
declare -g FAILED=0
declare -g LAST_OUT=""
declare -g LAST_STAMP=""

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TOP="$(cd "${SCRIPT_DIR}/.." && pwd)"
mkdir -p -- "${TOP}/work/tmp"
WORKSPACE="$(mktemp -d "${TOP}/work/tmp/archiver-adopt-test.XXXXXX")"

function cleanup {
    local rc=$?

    if [[ "${rc}" != "0" || "${FAILED}" != "0" ]]; then
        printf 'Retained workspace: %s\n' "${WORKSPACE}" >&2
        return "${rc}"
    fi
    rm -rf -- "${WORKSPACE}"
    return "${rc}"
}

trap cleanup EXIT

function pass {
    PASSED=$((PASSED + 1))
    printf '[ PASS ] %s\n' "$1"
}

function fail {
    FAILED=$((FAILED + 1))
    printf '[ FAIL ] %s\n' "$1"
    printf '         output: %s\n' "${LAST_OUT}"
}

function expect_in_output {
    local label="$1" needle="$2"

    if [[ "${LAST_OUT}" == *"${needle}"* ]]; then
        pass "${label}: output has ${needle}"
    else
        fail "${label}: output lacks ${needle}"
    fi
}

function expect_not_in_output {
    local label="$1" needle="$2"

    if [[ "${LAST_OUT}" == *"${needle}"* ]]; then
        fail "${label}: output has ${needle}"
    else
        pass "${label}: output lacks ${needle}"
    fi
}

# Extract the raw script of the launch task: the lines after its raw: | key up to
# the register: key, with the four-space task indent removed.
function extract_launch_script {
    awk '
        /^- name: Launch the detached archiver build unit$/ { task = 1; next }
        task && /^  ansible.builtin.raw: \|$/ { body = 1; next }
        task && /^  register:/ { exit }
        body { sub(/^    /, ""); print }
    ' "${TOP}/roles/archiver_build/tasks/main.yml" > "${WORKSPACE}/launch.sh.j2"
    if [[ ! -s "${WORKSPACE}/launch.sh.j2" ]]; then
        printf 'Error: launch task text not found in the role\n' >&2
        exit 1
    fi
}

function write_render_playbook {
    cat > "${WORKSPACE}/render.yml" <<EOF
- hosts: localhost
  gather_facts: false
  connection: local
  become: false
  vars_files:
    - ${TOP}/roles/archiver_build/defaults/main.yml
  tasks:
    - ansible.builtin.template:
        src: ${WORKSPACE}/launch.sh.j2
        dest: "{{ out }}"
EOF
}

function write_stubs {
    mkdir -p -- "${WORKSPACE}/stub"
    # pgrep fails for the instance named in STUB_DEAD, as a dead JVM would.
    cat > "${WORKSPACE}/stub/pgrep" <<'EOF'
#!/bin/sh
if [ -n "${STUB_DEAD:-}" ]; then
  case "$*" in
    *"/${STUB_DEAD}") exit 1 ;;
  esac
fi
exit 0
EOF
    cat > "${WORKSPACE}/stub/systemctl" <<'EOF'
#!/bin/sh
exit 0
EOF
    chmod 0755 "${WORKSPACE}/stub/pgrep" "${WORKSPACE}/stub/systemctl"
}

# run_case <name> <adopt> <src_tag> <installed_commit|-|none> <stamp: want|stale|absent> [dead_instance]
function run_case {
    local name="$1" adopt="$2" tag="$3" installed="$4" stamp_state="$5" dead="${6:-}"
    local script="${WORKSPACE}/${name}.sh"
    local vt="${WORKSPACE}/vt"
    local comm="${WORKSPACE}/fake/epicsarchiverap-maven/mgmt/webapps/mgmt/ui/comm"
    local want

    rm -rf -- "${WORKSPACE}/fake" "${vt}"
    mkdir -p -- "${comm}" "${vt}"
    if [[ "${installed}" != "none" ]]; then
        printf 'Archiver Appliance Version %s (built)\n' "${installed}" > "${comm}/version.txt"
    fi

    ansible-playbook -i localhost, "${WORKSPACE}/render.yml" \
        -e "out=${script}.raw" \
        -e "archiver_install_parent=${WORKSPACE}/fake" \
        -e "archiver_adopt_installed=${adopt}" \
        -e "archiver_maven_src_tag=${tag}" > "${WORKSPACE}/${name}.ansible.log" 2>&1
    sed -e "s#/var/tmp/archiver-build\\.#${vt}/archiver-build.#" "${script}.raw" > "${script}"
    if ! sh -n "${script}" || ! bash -n "${script}"; then
        printf 'Error: rendered script for %s does not parse\n' "${name}" >&2
        exit 1
    fi
    want="$(sed -n 's/^want_stamp="\(.*\)"$/\1/p' "${script}")"

    case "${stamp_state}" in
        want) printf '%s\n' "${want}" > "${vt}/archiver-build.config" ;;
        stale) printf '%s\n' 'heap=1G stale' > "${vt}/archiver-build.config" ;;
        absent) ;;
    esac

    LAST_OUT="$(env -u http_proxy PATH="${WORKSPACE}/stub:${PATH}" STUB_DEAD="${dead}" bash "${script}" 2>&1)"
    LAST_STAMP=""
    if [[ -f "${vt}/archiver-build.config" ]]; then
        LAST_STAMP="$(< "${vt}/archiver-build.config")"
    fi
    LAST_WANT="${want}"
}

declare -g LAST_WANT=""

function expect_stamp_rewritten {
    if [[ "${LAST_STAMP}" == "${LAST_WANT}" ]]; then
        pass "$1: stamp equals the wanted stamp"
    else
        fail "$1: stamp is [${LAST_STAMP}], wanted [${LAST_WANT}]"
    fi
}

function expect_stamp_kept {
    if [[ "${LAST_STAMP}" != "${LAST_WANT}" ]]; then
        pass "$1: stamp not rewritten"
    else
        fail "$1: stamp was rewritten"
    fi
}

extract_launch_script
write_render_playbook
write_stubs

# Adoption accepted.
run_case match true 2fc12f01 2fc12f01 stale
expect_in_output match ARCHIVER_BUILD_ADOPTED
expect_stamp_rewritten match

run_case long-tag true 2fc12f01abcdef0123456789 2fc12f01 stale
expect_in_output long-tag ARCHIVER_BUILD_ADOPTED

run_case upper-tag true 2FC12F01 2fc12f01 stale
expect_in_output upper-tag ARCHIVER_BUILD_ADOPTED

run_case no-stamp true 2fc12f01 2fc12f01 absent
expect_in_output no-stamp ARCHIVER_BUILD_ADOPTED
expect_stamp_rewritten no-stamp

run_case current-stamp true 2fc12f01 2fc12f01 want
expect_not_in_output current-stamp ARCHIVER_BUILD_ADOPTED
expect_not_in_output current-stamp ARCHIVER_BUILD_DRIFT

# Adoption refused, reported as drift, stamp left alone.
run_case short-tag true 2fc12f0 2fc12f01 stale
expect_in_output short-tag 'fewer than eight characters'
expect_in_output short-tag ARCHIVER_BUILD_DRIFT
expect_stamp_kept short-tag

run_case empty-tag true '' 2fc12f01 stale
expect_in_output empty-tag 'fewer than eight characters'

run_case non-hex-tag true zzzzzzzz 2fc12f01 stale
expect_in_output non-hex-tag 'differs from archiver_maven_src_tag'
expect_stamp_kept non-hex-tag

run_case mismatch true 2fc12f01 deadbeef stale
expect_in_output mismatch 'installed source commit deadbeef differs'
expect_stamp_kept mismatch

run_case no-version-file true 2fc12f01 none stale
expect_in_output no-version-file 'no installed source commit could be read'
expect_stamp_kept no-version-file

run_case instance-down true 2fc12f01 2fc12f01 stale etl
expect_in_output instance-down 'the four instances were not all live'
expect_in_output instance-down ARCHIVER_BUILD_REPAIRED
expect_stamp_kept instance-down

# Option off: the earlier behavior is unchanged.
run_case off-stale false 2fc12f01 2fc12f01 stale
expect_in_output off-stale ARCHIVER_BUILD_DRIFT
expect_not_in_output off-stale 'adoption refused'
expect_stamp_kept off-stale

run_case off-absent false 2fc12f01 2fc12f01 absent
expect_in_output off-absent ARCHIVER_BUILD_STAMP_UNKNOWN

printf 'Summary: %d passed / %d total\n' "${PASSED}" "$((PASSED + FAILED))"
if [[ "${FAILED}" != "0" ]]; then
    exit 1
fi
