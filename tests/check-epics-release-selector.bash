#!/usr/bin/env bash
#
# Retains one real controller query and checks its default distribution result.

set -euo pipefail

declare -g SCRIPT_DIR
declare -g TOP
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TOP="$(cd "${SCRIPT_DIR}/.." && pwd)"
readonly SCRIPT_DIR TOP
readonly EVIDENCE_ROOT="${TOP}/work/m3-release-selector-r2"
readonly CAPTURE_TOOL="${TOP}/tests/archiver-install/capture-command.py"
readonly -a SOURCE_FILES=(
    ansible.cfg
    inventory/lab.ini
    inventory/group_vars/all.yml
    inventory/group_vars/rocky8.yml
    roles/epics/defaults/main.yml
    roles/epics_build/defaults/main.yml
    roles/epics_release/defaults/main.yml
    roles/epics_release/tasks/main.yml
    playbooks/queries/epics_release.yml
    tests/check-epics-release-selector.bash
    tests/epics-release/README.md
    tests/archiver-install/capture-command.py
)

declare -g MODE=""
declare -g WORKSPACE=""
declare -g EVIDENCE_DIR=""
declare -g TEST_TOTAL=0
declare -g TEST_PASSED=0
declare -g TEST_FAILED=0
declare -g TEST_COMPLETE=0
declare -ag FAILED_DETAILS=()
declare -ag INCOMPLETE_DETAILS=()

function die {
    printf "error: %s\n" "$*" >&2
    exit 2
}

function expect_status {
    local name="$1"
    local actual="$2"

    TEST_TOTAL=$((TEST_TOTAL + 1))
    if [[ "${actual}" == "0" ]]; then
        TEST_PASSED=$((TEST_PASSED + 1))
        printf "[ PASS ] %-32s = 0\n" "${name}"
    else
        TEST_FAILED=$((TEST_FAILED + 1))
        FAILED_DETAILS+=("${name}: expected 0, actual ${actual}")
        printf "[ FAIL ] %s\n  Expected : 0\n  Actual   : %s\n" "${name}" "${actual}" >&2
    fi
}

function mark_incomplete {
    INCOMPLETE_DETAILS+=("$1")
}

function cleanup {
    local final_status="$1"

    printf "Driver status: %s\n" "${final_status}"
    printf "Evidence retained: %s\n" "${EVIDENCE_DIR:-not created}"
    printf "Scratch retained: %s\n" "${WORKSPACE:-not created}"
}

function print_summary {
    local detail

    printf "\n%s\n" "------------------------------------------------------------"
    printf "%s\n" "EPICS RELEASE QUERY SUMMARY"
    printf "  %-20s : %d\n" "Total Assertions" "${TEST_TOTAL}"
    printf "  %-20s : %d\n" "Passed" "${TEST_PASSED}"
    printf "  %-20s : %d\n" "Failed" "${TEST_FAILED}"
    printf "  %-20s : %d\n" "Incomplete Reasons" "${#INCOMPLETE_DETAILS[@]}"
    for detail in "${FAILED_DETAILS[@]}"; do
        printf "  [FAIL] %s\n" "${detail}"
    done
    for detail in "${INCOMPLETE_DETAILS[@]}"; do
        printf "  [INCOMPLETE] %s\n" "${detail}"
    done
    if [[ "${TEST_FAILED}" -gt 0 ]]; then
        printf "%s\n" "[VERDICT] Failed"
    elif [[ "${#INCOMPLETE_DETAILS[@]}" -gt 0 ]]; then
        printf "%s\n" "[VERDICT] Incomplete"
    else
        printf "%s\n" "[VERDICT] Passed"
    fi
    printf "%s\n" "------------------------------------------------------------"
}

function handle_exit {
    local native_status=$?
    local final_status

    final_status="${native_status}"
    if [[ "${TEST_COMPLETE}" != "1" ]]; then
        mark_incomplete "Required capture or evaluation did not complete"
    fi
    if [[ "${final_status}" == "0" ]]; then
        if [[ "${TEST_FAILED}" -gt 0 ]]; then
            final_status=1
        elif [[ "${#INCOMPLETE_DETAILS[@]}" -gt 0 ]]; then
            final_status=2
        fi
    fi
    cleanup "${final_status}"
    print_summary
    exit "${final_status}"
}

function require_command {
    local name="$1"
    local path

    path="$(command -v "${name}")" || die "Required command not found: ${name}"
    [[ -x "${path}" ]] || die "Required command is not executable: ${name}"
}

while [[ "$#" -gt 0 ]]; do
    case "$1" in
        --query-preparation)
            [[ -z "${MODE}" ]] || die "Select one check mode"
            MODE=query-preparation
            ;;
        *)
            die "usage: check-epics-release-selector.bash --query-preparation"
            ;;
    esac
    shift
done
[[ "${MODE}" == "query-preparation" ]] || die "Select --query-preparation"

for binary in ansible-playbook python3 perl sha256sum stat mktemp; do
    require_command "${binary}"
done

trap handle_exit EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

umask 077
mkdir -p "${EVIDENCE_ROOT}" "${TOP}/work/tmp"
EVIDENCE_DIR="$(mktemp -d "${EVIDENCE_ROOT}/query-preparation.XXXXXX")"
WORKSPACE="$(mktemp -d "${TOP}/work/tmp/epics-release-query.XXXXXX")"
mkdir "${WORKSPACE}/ansible-local" "${WORKSPACE}/ansible-remote" "${WORKSPACE}/tmp"
cd "${TOP}"

printf "%s\n" "[rocky8]" \
    "epics_release_query ansible_host=192.0.2.1 ansible_connection=ssh" \
    > "${EVIDENCE_DIR}/inventory.ini"
# shellcheck disable=SC2016
perl -MJSON::PP -e '
    use strict;
    use warnings;
    print JSON::PP->new->canonical->encode({
        epics_release_acquisition => "distribution",
        epics_release_output_path => $ARGV[0],
    }), "\n" or die "extra-vars output: $!\n";
' "${EVIDENCE_DIR}/result.json" > "${EVIDENCE_DIR}/extra-vars.json"

printf "%s\n" "${SOURCE_FILES[@]}" > "${EVIDENCE_DIR}/sources.list"
sha256sum -- "${SOURCE_FILES[@]}" > "${EVIDENCE_DIR}/sources.sha256"
sha256sum -- "${EVIDENCE_DIR}/inventory.ini" "${EVIDENCE_DIR}/extra-vars.json" \
    > "${EVIDENCE_DIR}/inputs.sha256"
# shellcheck disable=SC2016
perl -MJSON::PP -e 'print "Perl $^V JSON::PP $JSON::PP::VERSION\n"' \
    > "${EVIDENCE_DIR}/perl-version.txt"

export ANSIBLE_CONFIG="${TOP}/ansible.cfg"
export ANSIBLE_LOCAL_TEMP="${WORKSPACE}/ansible-local"
export ANSIBLE_REMOTE_TEMP="${WORKSPACE}/ansible-remote"
export TMPDIR="${WORKSPACE}/tmp"
printf "ANSIBLE_CONFIG=%s\nANSIBLE_LOCAL_TEMP=%s\nANSIBLE_REMOTE_TEMP=%s\nTMPDIR=%s\n" \
    "${ANSIBLE_CONFIG}" "${ANSIBLE_LOCAL_TEMP}" "${ANSIBLE_REMOTE_TEMP}" "${TMPDIR}" \
    > "${EVIDENCE_DIR}/environment.txt"
ansible-playbook --version > "${EVIDENCE_DIR}/ansible-version.txt" 2>&1

query_status=0
printf "%s\n" "Why: the prepared query must resolve one inventory host entirely on the controller."
python3 "${CAPTURE_TOOL}" "${EVIDENCE_DIR}/query" -- \
    ansible-playbook -i inventory/lab.ini -i "${EVIDENCE_DIR}/inventory.ini" \
    playbooks/queries/epics_release.yml --limit epics_release_query \
    -e "@${EVIDENCE_DIR}/extra-vars.json" -vvv || query_status=$?
printf "%s\n" "${query_status}" > "${EVIDENCE_DIR}/query.status"
expect_status "query completion" "${query_status}"

evaluation_status=0
if [[ -s "${EVIDENCE_DIR}/result.json" ]]; then
    stat --printf='%a %s %n\n' "${EVIDENCE_DIR}/result.json" > "${EVIDENCE_DIR}/result.stat"
    perl -MJSON::PP - "${EVIDENCE_DIR}/result.json" roles/epics/defaults/main.yml \
        > "${EVIDENCE_DIR}/evaluation.stdout" 2> "${EVIDENCE_DIR}/evaluation.stderr" <<'PERL' || evaluation_status=$?
use strict;
use warnings;

sub read_bytes {
    my ($path) = @_;
    open(my $stream, '<:raw', $path) or die "$path: $!\n";
    my $data = do { local $/; <$stream> };
    close($stream) or die "$path: close: $!\n";
    defined($data) or die "$path: no data\n";
    return $data;
}

my ($result_path, $defaults_path) = @ARGV;
my $result;
eval { $result = JSON::PP->new->utf8->decode(read_bytes($result_path)); 1 }
    or die "result JSON: $@";
ref($result) eq 'HASH' or die "result must be a JSON object\n";
my @expected_keys = sort qw(schema epics_env_version acquisition repository checkout_path);
join(',', sort keys %{$result}) eq join(',', @expected_keys)
    or die "result keys differ from the five-key schema\n";
my $encoder = JSON::PP->new->utf8;
$encoder->encode($result->{schema}) eq '1' or die "schema must be integer 1\n";
for my $key (qw(epics_env_version acquisition repository checkout_path)) {
    defined($result->{$key}) && !ref($result->{$key})
        && $encoder->encode($result->{$key}) =~ /\A"/
        && length($result->{$key})
        or die "$key must be a nonempty JSON string\n";
}
$result->{epics_env_version} eq '1.5.0' or die "default selector differs from 1.5.0\n";
$result->{acquisition} eq 'distribution' or die "acquisition differs from distribution\n";
my $defaults = read_bytes($defaults_path);
for my $mapping (
    ['repository', 'repo_epics'],
    ['checkout_path', 'path_epics_local'],
) {
    my ($field, $key) = @{$mapping};
    my ($expected) = $defaults =~ /^\Q$key\E:\s*"([^"\n]+)"\s*$/m;
    defined($expected) or die "$key must be an independently readable literal default\n";
    $result->{$field} eq $expected or die "$field differs from $key\n";
}
my @metadata = stat($result_path);
@metadata or die "$result_path: stat: $!\n";
($metadata[2] & 07777) == 0600 or die "result mode must be 0600\n";
print "Validated five-key default distribution JSON and mode 0600\n"
    or die "evaluation output: $!\n";
PERL
    expect_status "result contract" "${evaluation_status}"
else
    mark_incomplete "The query did not produce a nonempty result JSON"
fi
printf "%s\n" "${evaluation_status}" > "${EVIDENCE_DIR}/evaluation.status"

identity_status=0
sha256sum --check "${EVIDENCE_DIR}/sources.sha256" \
    > "${EVIDENCE_DIR}/source-check.stdout" 2> "${EVIDENCE_DIR}/source-check.stderr" || identity_status=$?
expect_status "source identity" "${identity_status}"
printf "%s\n" "${identity_status}" > "${EVIDENCE_DIR}/source-check.status"
if [[ -s "${EVIDENCE_DIR}/result.json" ]]; then
    sha256sum -- "${EVIDENCE_DIR}/result.json" > "${EVIDENCE_DIR}/result.sha256"
fi
TEST_COMPLETE=1
