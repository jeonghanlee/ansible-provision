#!/usr/bin/env bash
#
# Verifies the shipped bake recorder in an isolated root mount namespace.

set -euo pipefail

declare -g SCRIPT_DIR
declare -g TOP
declare -g RECORDER
declare -g WORKSPACE
declare -g CHECKOUT
declare -g TEST_TOTAL=0
declare -g TEST_PASSED=0
declare -g TEST_FAILED=0
declare -g TEST_COMPLETE=0
declare -g NATIVE_INDEX=0
declare -g MODE=suite
declare -g FIXTURE_PATH=""
declare -g EVIDENCE_DIR=""
declare -g FIXTURE_COMMIT=""
declare -ag FAILED_DETAILS=()

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TOP="$(cd "${SCRIPT_DIR}/.." && pwd)"
RECORDER="${EPICS_RECORDER:-${TOP}/roles/provenance/files/record-iocrunner-source.bash}"
readonly CAPTURE_TOOL="${TOP}/tests/archiver-install/capture-command.py"
readonly EVIDENCE_ROOT="${TOP}/work/m3-release-selector-r2"

function cleanup {
    local rc=$?
    printf 'Evidence retained: %s\nScratch retained: %s\n' "${EVIDENCE_DIR}" "${WORKSPACE:-not created}"
    if [[ "${TEST_COMPLETE}" != 1 && "${TEST_FAILED}" == 0 ]]; then
        printf '%s\n' '[VERDICT] Incomplete: required suite capture/evaluation did not finish' >&2
    elif [[ "${TEST_FAILED}" != 0 ]]; then
        printf '%s\n' '[VERDICT] Failed: observed assertion failure' >&2
    fi
    return "${rc}"
}

trap cleanup EXIT

function record_pass {
    local name="$1"
    TEST_TOTAL=$((TEST_TOTAL + 1))
    TEST_PASSED=$((TEST_PASSED + 1))
    printf "[ PASS ] %s\n" "${name}"
}

function record_fail {
    local name="$1"
    local detail="$2"
    TEST_TOTAL=$((TEST_TOTAL + 1))
    TEST_FAILED=$((TEST_FAILED + 1))
    FAILED_DETAILS+=("${name}: ${detail}")
    printf "[ FAIL ] %s\n" "${name}" >&2
    printf "  %s\n" "${detail}" >&2
}

function expect_success {
    local name="$1"
    shift
    if "$@"; then
        record_pass "${name}"
    else
        record_fail "${name}" "command returned nonzero"
        exit 1
    fi
}

function expect_failure {
    local name="$1"
    shift
    if "$@"; then
        record_fail "${name}" "command unexpectedly succeeded"
        exit 1
    else
        record_pass "${name}"
    fi
}

function run_isolated {
    local etc_dir="$1"
    local mode="$2"
    local receipt marker native_status=0
    shift 2

    NATIVE_INDEX=$((NATIVE_INDEX + 1))
    printf -v receipt '%s/native-%03d' "${EVIDENCE_DIR}" "${NATIVE_INDEX}"
    marker="${receipt}.entered"
    # shellcheck disable=SC2016
    python3 "${CAPTURE_TOOL}" "${receipt}" -- unshare -Ur -m /bin/bash -c '
        set -e
        mount --make-rprivate /
        mount --bind "$1" /etc
        recorder="$2"
        mode="$3"
        marker="$4"
        shift 4
        printf "%s\n" "namespace entered" > "${marker}"
        if [[ "${mode}" == "plain" ]]; then
            exec /bin/bash "${recorder}" "$@"
        fi
        exec env GIT_DIR=/nonexistent "${recorder}" "$@"
    ' _ "${etc_dir}" "${RECORDER}" "${mode}" "${marker}" "$@" || native_status=$?
    cat "${receipt}/stdout"
    cat "${receipt}/stderr" >&2
    [[ -s "${marker}" ]] || { printf '%s\n' 'Incomplete: recorder namespace was not entered' >&2; exit 2; }
    return "${native_status}"
}

function write_header {
    local manifest="$1"
    cat > "${manifest}" <<'EOF'
# iocrunner golden bake manifest
manifest_schema 1
bake_date 2026-07-29T00:00:00Z
os_type rocky8
cloud-provision 1111111111111111111111111111111111111111
ansible-provision 2222222222222222222222222222222222222222
epics_env_version 1.2.2
epics_base_version 7.0.10
base_image schema=1 name=base.qcow2 sha256=aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
EOF
    chmod 0644 "${manifest}"
}

function expect_record {
    local name="$1"
    local manifest="$2"
    local pattern="$3"

    if grep -Eq "${pattern}" "${manifest}"; then
        record_pass "${name}"
    else
        record_fail "${name}" "record did not match ${pattern}"
    fi
}

function expect_field_count {
    local name="$1"
    local app="$2"
    local expected="$3"
    local observed

    observed="$(awk -v app="${app}" '$1 == app {print NF - 1}' "${MANIFEST}")"
    if [[ "${observed}" == "${expected}" ]]; then
        record_pass "${name}"
    else
        record_fail "${name}" "expected ${expected} fields, observed ${observed}"
    fi
}

function test_interrupted_write {
    local etc_dir="$1"
    local manifest="${etc_dir}/iocrunner-bake.manifest"
    local before="${etc_dir}/manifest.before"
    local index
    local receipt

    for ((index = 0; index < 200000; index++)); do
        printf "pip3 package-%06d==1\n" "${index}" >> "${manifest}"
    done
    cp "${manifest}" "${before}"
    NATIVE_INDEX=$((NATIVE_INDEX + 1))
    printf -v receipt '%s/native-%03d' "${EVIDENCE_DIR}" "${NATIVE_INDEX}"

    # shellcheck disable=SC2016
    if ! python3 "${CAPTURE_TOOL}" "${receipt}" -- unshare -Ur -m /bin/bash -c '
        set -e
        mount --make-rprivate /
        mount --bind "$1" /etc
        recorder="$2"
        checkout="$3"
        before="$4"
        "${recorder}" app_con https://github.com/jeonghanlee/con "${checkout}" &
        pid=$!
        while ! compgen -G "/etc/.iocrunner-bake.manifest.tmp.*" >/dev/null; do
            kill -0 "${pid}" 2>/dev/null || exit 1
        done
        kill -STOP "${pid}"
        kill -TERM "${pid}"
        kill -CONT "${pid}"
        if wait "${pid}"; then
            exit 1
        fi
        if ! cmp -s /etc/iocrunner-bake.manifest "${before}"; then
            printf "%s\n" "interrupted recorder replaced the manifest" >&2
            exit 2
        fi
        if compgen -G "/etc/.iocrunner-bake.manifest.tmp.*" >/dev/null; then
            printf "%s\n" "interrupted recorder left a temporary file" >&2
            exit 3
        fi
    ' _ "${etc_dir}" "${RECORDER}" "${CHECKOUT}" "${before}"; then
        cat "${receipt}/stdout"
        cat "${receipt}/stderr" >&2
        record_fail "interrupted write remains atomic" "final file changed or temporary file remained"
        return
    fi
    cat "${receipt}/stdout"
    cat "${receipt}/stderr" >&2
    record_pass "interrupted write remains atomic"
}

function print_summary {
    printf "Summary: %s passed / %s total\n" "${TEST_PASSED}" "${TEST_TOTAL}"
    if [[ "${TEST_FAILED}" -gt "0" ]]; then
        printf "Failures:\n" >&2
        printf "  %s\n" "${FAILED_DETAILS[@]}" >&2
        return 1
    fi
}

while [[ "$#" -gt 0 ]]; do
    case "$1" in
        --write-manifest-fixture)
            [[ "$#" == 2 && "${MODE}" == suite ]] || exit 2
            MODE=fixture
            FIXTURE_PATH="$2"
            shift
            ;;
        --epics-clean-selected)
            [[ "${MODE}" == suite ]] || exit 2
            MODE=epics-clean-selected
            ;;
        *) printf '%s\n' 'usage: check-bake-provenance-recorder.bash [--epics-clean-selected|--write-manifest-fixture <path>]' >&2; exit 2 ;;
    esac
    shift
done
if [[ "${MODE}" == fixture ]]; then
    write_header "${FIXTURE_PATH}"
    TEST_COMPLETE=1
    exit 0
fi

[[ -s "${RECORDER}" && -x "${RECORDER}" ]] || exit 2
mkdir -p "${TOP}/work/tmp" "${EVIDENCE_ROOT}"
EVIDENCE_DIR="$(mktemp -d "${EVIDENCE_ROOT}/recorder.XXXXXX")"
sha256sum "${RECORDER}" "${SCRIPT_DIR}/check-bake-provenance-recorder.bash" "${CAPTURE_TOOL}" > "${EVIDENCE_DIR}/sources.sha256"
git --version > "${EVIDENCE_DIR}/git-version.txt"
unshare --version > "${EVIDENCE_DIR}/unshare-version.txt"
bash --version > "${EVIDENCE_DIR}/bash-version.txt"
sha256sum "$(command -v git)" "$(command -v unshare)" "$(command -v bash)" > "${EVIDENCE_DIR}/tools.sha256"
WORKSPACE="$(mktemp -d "${TOP}/work/tmp/bake-provenance-recorder-test.XXXXXX")"
chmod 0755 "${WORKSPACE}"
CHECKOUT="${WORKSPACE}/checkout"
git init -q "${CHECKOUT}"
git -C "${CHECKOUT}" config user.name "Recorder Test"
git -C "${CHECKOUT}" config user.email "recorder@example.invalid"
printf "%s\n" "source" > "${CHECKOUT}/source.txt"
git -C "${CHECKOUT}" add source.txt
git -C "${CHECKOUT}" -c core.hooksPath=/dev/null commit -q -m "Create source fixture"
FIXTURE_COMMIT="$(git -C "${CHECKOUT}" rev-parse --verify HEAD)"
printf '%s\n' "${FIXTURE_COMMIT}" > "${EVIDENCE_DIR}/fixture-commit.txt"

declare -g ETC_DIR="${WORKSPACE}/etc"
declare -g MANIFEST="${ETC_DIR}/iocrunner-bake.manifest"
mkdir "${ETC_DIR}"
chmod 0755 "${ETC_DIR}"
cp -a /etc/alternatives "${ETC_DIR}/"
cp /etc/passwd /etc/group /etc/nsswitch.conf "${ETC_DIR}/"

if [[ "${MODE}" == suite ]]; then
expect_success "absent manifest is a no-op" \
    run_isolated "${ETC_DIR}" direct app_con https://github.com/jeonghanlee/con "${CHECKOUT}"
if [[ ! -e "${MANIFEST}" ]]; then
    record_pass "absent manifest remains absent"
else
    record_fail "absent manifest remains absent" "recorder created the manifest"
fi

expect_failure "unknown application is rejected" \
    run_isolated "${ETC_DIR}" direct app_unknown https://example.invalid/repo "${CHECKOUT}"
expect_failure "plain Bash execution is rejected" \
    run_isolated "${ETC_DIR}" plain app_con https://github.com/jeonghanlee/con "${CHECKOUT}"

write_header "${MANIFEST}"
expect_success "clean untagged checkout records" \
    run_isolated "${ETC_DIR}" direct app_con https://github.com/jeonghanlee/con "${CHECKOUT}"
expect_record "clean untagged state is exact" "${MANIFEST}" \
    '^app_con schema=1 repo=https://github.com/jeonghanlee/con commit=[0-9a-f]{40} state=clean-untagged tag=- recorded_at=.*Z$'
expect_field_count "unchanged application record keeps six fields" app_con 6

expect_success "IOC runner records without a requested ref" \
    run_isolated "${ETC_DIR}" direct app_ioc_runner https://github.com/jeonghanlee/epics-ioc-runner "${CHECKOUT}"
expect_record "unselected IOC runner record omits the requested field" "${MANIFEST}" \
    '^app_ioc_runner schema=1 repo=https://github.com/jeonghanlee/epics-ioc-runner commit=[0-9a-f]{40} state=clean-untagged tag=- recorded_at=[^ ]*Z$'
expect_field_count "unselected IOC runner record keeps six fields" app_ioc_runner 6

expect_success "IOC runner records a requested ref" \
    run_isolated "${ETC_DIR}" direct app_ioc_runner https://github.com/jeonghanlee/epics-ioc-runner "${CHECKOUT}" release-1.2.0
expect_record "selected IOC runner record carries the requested field" "${MANIFEST}" \
    '^app_ioc_runner schema=1 repo=https://github.com/jeonghanlee/epics-ioc-runner commit=[0-9a-f]{40} state=clean-untagged tag=- recorded_at=[^ ]*Z requested=release-1.2.0$'
expect_field_count "selected IOC runner record adds exactly one field" app_ioc_runner 7

expect_failure "requested ref on another application is rejected" \
    run_isolated "${ETC_DIR}" direct app_con https://github.com/jeonghanlee/con "${CHECKOUT}" release-1.2.0
expect_failure "empty requested ref is rejected" \
    run_isolated "${ETC_DIR}" direct app_ioc_runner https://github.com/jeonghanlee/epics-ioc-runner "${CHECKOUT}" ""
expect_failure "whitespace requested ref is rejected" \
    run_isolated "${ETC_DIR}" direct app_ioc_runner https://github.com/jeonghanlee/epics-ioc-runner "${CHECKOUT}" "release 1.2.0"

git -C "${CHECKOUT}" tag zeta
git -C "${CHECKOUT}" tag alpha
expect_success "clean tagged checkout records" \
    run_isolated "${ETC_DIR}" direct app_procserv https://github.com/jeonghanlee/procServ-env "${CHECKOUT}"
expect_record "tag selection is deterministic" "${MANIFEST}" \
    '^app_procserv .* state=clean-tagged tag=alpha recorded_at=.*Z$'
expect_field_count "tagged application record keeps six fields" app_procserv 6

printf "%s\n" "dirty" >> "${CHECKOUT}/source.txt"
expect_success "dirty checkout records" \
    run_isolated "${ETC_DIR}" direct app_conserver https://github.com/jeonghanlee/conserver-env "${CHECKOUT}"
expect_record "dirty state takes precedence" "${MANIFEST}" \
    '^app_conserver .* state=dirty tag=- recorded_at=.*Z$'
expect_field_count "dirty application record keeps six fields" app_conserver 6

expect_success "EPICS application records" \
    run_isolated "${ETC_DIR}" direct app_epics https://github.com/jeonghanlee/EPICS-env-distribution "${CHECKOUT}"
expect_field_count "EPICS application record keeps six fields" app_epics 6

expect_success "repeated recording succeeds" \
    run_isolated "${ETC_DIR}" direct app_con https://github.com/jeonghanlee/con "${CHECKOUT}"
if [[ "$(grep -c '^app_con ' "${MANIFEST}")" == "1" ]]; then
    record_pass "repeated recording keeps one record"
else
    record_fail "repeated recording keeps one record" "duplicate app_con record found"
fi

cp "${MANIFEST}" "${WORKSPACE}/valid.manifest"

sed -i 's|^app_con .*$|& requested=release-1.2.0|' "${MANIFEST}"
expect_failure "requested field on another application record is rejected" \
    run_isolated "${ETC_DIR}" direct app_con https://github.com/jeonghanlee/con "${CHECKOUT}"
cp "${WORKSPACE}/valid.manifest" "${MANIFEST}"

sed -i 's|^app_ioc_runner .*$|& unexpected=value|' "${MANIFEST}"
expect_failure "unknown extra field on the IOC runner record is rejected" \
    run_isolated "${ETC_DIR}" direct app_ioc_runner https://github.com/jeonghanlee/epics-ioc-runner "${CHECKOUT}"
cp "${WORKSPACE}/valid.manifest" "${MANIFEST}"

sed -i 's|^app_con .*$|& recorded_at=2026-07-29T00:00:00Z|' "${MANIFEST}"
expect_failure "repeated timestamp field cannot hide extra fields" \
    run_isolated "${ETC_DIR}" direct app_con https://github.com/jeonghanlee/con "${CHECKOUT}"
cp "${WORKSPACE}/valid.manifest" "${MANIFEST}"

sed -i 's| requested=|  requested=|' "${MANIFEST}"
expect_failure "misaligned requested field separator is rejected" \
    run_isolated "${ETC_DIR}" direct app_ioc_runner https://github.com/jeonghanlee/epics-ioc-runner "${CHECKOUT}"
cp "${WORKSPACE}/valid.manifest" "${MANIFEST}"

printf "%s\n" "bad header" > "${MANIFEST}"
expect_failure "malformed header is rejected" \
    run_isolated "${ETC_DIR}" direct app_con https://github.com/jeonghanlee/con "${CHECKOUT}"
cp "${WORKSPACE}/valid.manifest" "${MANIFEST}"

rm -f "${MANIFEST}"
ln -s "${WORKSPACE}/valid.manifest" "${MANIFEST}"
expect_failure "symbolic-link manifest is rejected" \
    run_isolated "${ETC_DIR}" direct app_con https://github.com/jeonghanlee/con "${CHECKOUT}"
rm "${MANIFEST}"
mkdir "${MANIFEST}"
expect_failure "non-regular manifest is rejected" \
    run_isolated "${ETC_DIR}" direct app_con https://github.com/jeonghanlee/con "${CHECKOUT}"
rmdir "${MANIFEST}"

cp "${WORKSPACE}/valid.manifest" "${MANIFEST}"
chmod 0777 "${ETC_DIR}"
expect_failure "unsafe parent is rejected" \
    run_isolated "${ETC_DIR}" direct app_con https://github.com/jeonghanlee/con "${CHECKOUT}"
chmod 0755 "${ETC_DIR}"

test_interrupted_write "${ETC_DIR}"
[[ "${TEST_FAILED}" == 0 ]] || exit 1
fi

function test_epics_clean_selected {
    git -C "${CHECKOUT}" checkout -- source.txt
    write_header "${MANIFEST}"
    expect_success "clean selected EPICS checkout records" \
        run_isolated "${ETC_DIR}" direct app_epics https://github.com/jeonghanlee/EPICS-env-distribution "${CHECKOUT}" 1.5.0
    expect_field_count "selected EPICS record adds exactly one field" app_epics 7
    [[ "${TEST_FAILED}" == 0 ]] || return 1
    expect_record "clean selected EPICS identity and intent are exact" "${MANIFEST}" \
        "^app_epics schema=1 repo=https://github.com/jeonghanlee/EPICS-env-distribution commit=${FIXTURE_COMMIT} state=clean-(un)?tagged tag=[^ ]+ recorded_at=[^ ]+Z requested=1.5.0$"
    [[ "${TEST_FAILED}" == 0 ]] || return 1
    mkdir "${EVIDENCE_DIR}/epics-clean-selected"
    cp "${MANIFEST}" "${EVIDENCE_DIR}/epics-clean-selected/manifest"
    cp "${EVIDENCE_DIR}/sources.sha256" "${EVIDENCE_DIR}/epics-clean-selected/sources.sha256"
    printf '%s\n' 0 > "${EVIDENCE_DIR}/epics-clean-selected/status"
    printf '%s\n' "${EVIDENCE_DIR}/native-$(printf '%03d' "${NATIVE_INDEX}")/receipt.json" \
        > "${EVIDENCE_DIR}/epics-clean-selected/receipt.path"
}

test_epics_clean_selected
if [[ "${MODE}" == suite ]]; then
    # Each scenario owns its fixture state, independent of the previous one.
    git -C "${CHECKOUT}" checkout -- source.txt
    write_header "${MANIFEST}"
    printf '%s\n' dirty >> "${CHECKOUT}/source.txt"
    expect_success "dirty selected EPICS checkout records" \
        run_isolated "${ETC_DIR}" direct app_epics https://github.com/jeonghanlee/EPICS-env "${CHECKOUT}" 1.3.0
    expect_record "dirty selected EPICS identity and intent are exact" "${MANIFEST}" \
        "^app_epics schema=1 repo=https://github.com/jeonghanlee/EPICS-env commit=${FIXTURE_COMMIT} state=dirty tag=- recorded_at=[^ ]+Z requested=1.3.0$"
    expect_field_count "dirty selected EPICS keeps seven fields" app_epics 7
    cp "${MANIFEST}" "${EVIDENCE_DIR}/epics-dirty-selected.manifest"

    git -C "${CHECKOUT}" checkout -- source.txt
    write_header "${MANIFEST}"
    expect_success "EPICS selection update starts from a selected record" \
        run_isolated "${ETC_DIR}" direct app_epics https://github.com/jeonghanlee/EPICS-env "${CHECKOUT}" 1.5.0
    cp "${MANIFEST}" "${EVIDENCE_DIR}/epics-update-before.manifest"
    expect_success "repeated EPICS selection updates" \
        run_isolated "${ETC_DIR}" direct app_epics https://github.com/jeonghanlee/EPICS-env "${CHECKOUT}" 1.3.0
    expect_record "repeated EPICS selection keeps actual identity and new intent" "${MANIFEST}" \
        "^app_epics schema=1 repo=https://github.com/jeonghanlee/EPICS-env commit=${FIXTURE_COMMIT} state=clean-(un)?tagged tag=[^ ]+ recorded_at=[^ ]+Z requested=1.3.0$"
    if [[ "$(grep -c '^app_epics ' "${MANIFEST}")" == 1 ]]; then
        record_pass "repeated EPICS selection keeps one record"
    else
        record_fail "repeated EPICS selection keeps one record" "duplicate record"
    fi
    cp "${MANIFEST}" "${EVIDENCE_DIR}/epics-update-after.manifest"

    git -C "${CHECKOUT}" checkout -- source.txt
    write_header "${MANIFEST}"
    cp "${MANIFEST}" "${WORKSPACE}/epics-before"
    expect_failure "empty EPICS selector is rejected" \
        run_isolated "${ETC_DIR}" direct app_epics https://github.com/jeonghanlee/EPICS-env "${CHECKOUT}" ""
    expect_success "empty EPICS selector leaves the manifest unchanged" cmp "${MANIFEST}" "${WORKSPACE}/epics-before"
    cp "${MANIFEST}" "${EVIDENCE_DIR}/epics-empty-refused.manifest"

    git -C "${CHECKOUT}" checkout -- source.txt
    write_header "${MANIFEST}"
    cp "${MANIFEST}" "${WORKSPACE}/epics-before"
    expect_failure "whitespace EPICS selector is rejected" \
        run_isolated "${ETC_DIR}" direct app_epics https://github.com/jeonghanlee/EPICS-env "${CHECKOUT}" "release 1.5.0"
    expect_success "whitespace EPICS selector leaves the manifest unchanged" cmp "${MANIFEST}" "${WORKSPACE}/epics-before"
    cp "${MANIFEST}" "${EVIDENCE_DIR}/epics-whitespace-refused.manifest"

    git -C "${CHECKOUT}" checkout -- source.txt
    write_header "${MANIFEST}"
    expect_success "EPICS extra-field scenario starts from a real record" \
        run_isolated "${ETC_DIR}" direct app_epics https://github.com/jeonghanlee/EPICS-env "${CHECKOUT}"
    sed -i 's|^app_epics .*$|& unknown=value|' "${MANIFEST}"
    cp "${MANIFEST}" "${WORKSPACE}/epics-before"
    expect_failure "unknown EPICS extra field is rejected" \
        run_isolated "${ETC_DIR}" direct app_epics https://github.com/jeonghanlee/EPICS-env "${CHECKOUT}" 1.5.0
    expect_success "unknown EPICS extra field preserves the refused input" cmp "${MANIFEST}" "${WORKSPACE}/epics-before"
    cp "${MANIFEST}" "${EVIDENCE_DIR}/epics-unknown-refused.manifest"
fi
sha256sum --check "${EVIDENCE_DIR}/sources.sha256" > "${EVIDENCE_DIR}/source-check.stdout"
cp "${MANIFEST}" "${EVIDENCE_DIR}/final.manifest"
printf '%s\n' "${TEST_TOTAL}" "${TEST_PASSED}" "${TEST_FAILED}" > "${EVIDENCE_DIR}/assertion-counts.txt"
TEST_COMPLETE=1
print_summary
