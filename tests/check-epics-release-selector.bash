#!/usr/bin/env bash
#
# Checks the shipped EPICS query, parent selection and controller contracts.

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
    printf "%s\n" "EPICS RELEASE CONTROLLER SUMMARY"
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

function expect_value {
    local name="$1" expected="$2" observed="$3"

    TEST_TOTAL=$((TEST_TOTAL + 1))
    if [[ "${expected}" == "${observed}" ]]; then
        TEST_PASSED=$((TEST_PASSED + 1))
        printf '[ PASS ] %s = %s\n' "${name}" "${observed}"
        return 0
    fi
    TEST_FAILED=$((TEST_FAILED + 1))
    FAILED_DETAILS+=("${name}: expected ${expected}, actual ${observed}")
    printf '[ FAIL ] %s\n  Expected : %s\n  Actual   : %s\n' "${name}" "${expected}" "${observed}" >&2
    return 1
}

function freeze_activation_sources {
    local source_top="$1" destination="$2"
    local member
    local -a members=()

    mapfile -t members < <(
        cd "${source_top}"
        rg --files roles playbooks inventory | LC_ALL=C sort
    )
    members+=(ansible.cfg tests/check-epics-release-selector.bash
        tests/check-bake-provenance-recorder.bash tests/epics-release/README.md
        tests/archiver-install/capture-command.py)
    printf '%s\n' "${members[@]}" > "${destination}/sources.list"
    : > "${destination}/sources.sha256"
    for member in "${members[@]}"; do
        sha256sum "${source_top}/${member}" >> "${destination}/sources.sha256"
    done
}

function run_parent_case {
    local source_top="$1" parent="$2" case_name="$3" custom="$4" destination="$5"
    local expected="" expected_native=0 native_status=0 selected tasks wanted_tasks baseline="${6:-}"
    local -a inventories=()

    mkdir "${destination}"
    case "${case_name}" in
        default) expected=1.5.0 ;;
        inventory) expected=2.3.4-inventory ;;
        extra) expected=3.4.5-extra ;;
        legacy) expected=legacy-only ;;
        equal) expected=4.5.6-equal ;;
        conflict|empty|whitespace) expected_native=2 ;;
        *) die "Unknown declared parent case: ${case_name}" ;;
    esac

    # Literal case inputs are independent of the resolver output being judged.
    if [[ -n "${baseline}" ]]; then
        cp "${baseline}/inventory.json" "${baseline}/extra-vars.json" "${destination}/"
    else
    perl -MJSON::PP - "${case_name}" "${custom}" "${destination}" <<'PARENT_INPUTS'
use strict;
use warnings;
my ($case, $custom, $destination) = @ARGV;
my %variables;
if ($custom eq 'yes') {
    %variables = (
        epics_ioc_engineers => ['vmadmin'], path_epics_install => '/opt/epics',
        epics_env_build_flavor => 'internal', epics_os_dir => 'rocky-8.10',
        epics_os_packages => ['make', 'git'],
    );
}
if ($case eq 'inventory' || $case eq 'extra') {
    $variables{epics_env_version} = '2.3.4-inventory';
} elsif ($case eq 'legacy') {
    $variables{epics_env_tag} = 'legacy-only';
} elsif ($case eq 'equal') {
    @variables{qw(epics_env_version epics_env_tag)} = ('4.5.6-equal', '4.5.6-equal');
} elsif ($case eq 'conflict') {
    @variables{qw(epics_env_version epics_env_tag)} = ('4.5.6-canonical', '7.8.9-legacy');
} elsif ($case eq 'empty') {
    $variables{epics_env_version} = '';
} elsif ($case eq 'whitespace') {
    $variables{epics_env_version} = 'release 1.5.0';
}
my $inventory = { all => { children => {
    vacua => { hosts => { epics_release_parent => {
        ansible_host => '192.0.2.2', ansible_connection => 'ssh',
        ansible_ssh_common_args => '-o BatchMode=yes -o ConnectTimeout=1',
    } }, vars => \%variables },
    rocky8 => { hosts => { epics_release_parent => {} } },
} } };
my $extra = $case eq 'extra' ? {epics_env_version => '3.4.5-extra'} : {};
for my $entry (['inventory.json', $inventory], ['extra-vars.json', $extra]) {
    my ($name, $data) = @{$entry};
    open(my $out, '>:raw', "$destination/$name") or die "$destination/$name: $!\n";
    print {$out} JSON::PP->new->canonical->pretty->encode($data) or die "$name: $!\n";
    close($out) or die "$name: close: $!\n";
}
PARENT_INPUTS
    fi

    if [[ "${custom}" == no ]]; then
        inventories+=(-i "${source_top}/inventory/lab.ini")
    fi
    inventories+=(-i "${destination}/inventory.json")
    sha256sum "${destination}/inventory.json" "${destination}/extra-vars.json" > "${destination}/inputs.sha256"
    freeze_activation_sources "${source_top}" "${destination}"
    printf 'expected=%s\nexpected_native=%s\ncustom_inventory=%s\n' \
        "${expected}" "${expected_native}" "${custom}" > "${destination}/expected.txt"

    python3 "${CAPTURE_TOOL}" "${destination}/native" -- env \
        ANSIBLE_CONFIG="${source_top}/ansible.cfg" ANSIBLE_ROLES_PATH="${source_top}/roles" \
        ansible-playbook "${inventories[@]}" "${source_top}/playbooks/operators/${parent}.yml" \
        --limit epics_release_parent --tags epics_release \
        -e "@${destination}/extra-vars.json" -vvv || native_status=$?
    printf '%s\n' "${native_status}" > "${destination}/native.status"
    expect_value "${parent}-${case_name} native status" "${expected_native}" "${native_status}" || return 1

    tasks="$(sed -n 's/^TASK \[\([^]]*\)\].*/\1/p' "${destination}/native/stdout")"
    wanted_tasks="epics_release : Validate the effective EPICS release selector"
    if [[ "${expected_native}" == 0 ]]; then
        wanted_tasks+=$'\n'"epics_release : Show the effective EPICS release selector"
    fi
    printf '%s\n' "${tasks}" > "${destination}/tasks.txt"
    expect_value "${parent}-${case_name} selection-only tasks" "${wanted_tasks}" "${tasks}" || return 1
    if [[ "${expected_native}" == 0 ]]; then
        selected="$(sed -n 's/.*"msg": "EPICS_RELEASE_SELECTED=\([^"]*\)".*/\1/p' "${destination}/native/stdout")"
        expect_value "${parent}-${case_name} selected value" "${expected}" "${selected}" || return 1
    else
        if ! grep -Fq 'EPICS release selectors must be nonempty strings without whitespace' "${destination}/native/stdout"; then
            expect_value "${parent}-${case_name} named guard refusal" present absent
            return 1
        fi
        expect_value "${parent}-${case_name} named guard refusal" present present || return 1
    fi
    sha256sum --check "${destination}/sources.sha256" > "${destination}/source-check.stdout" || return 2
    printf '%s\n' 0 > "${destination}/status"
}

function run_parents {
    local parent case_name count=0

    for parent in epics epics_build; do
        for case_name in default inventory extra legacy equal conflict empty whitespace; do
            run_parent_case "${TOP}" "${parent}" "${case_name}" no "${EVIDENCE_DIR}/${parent}-${case_name}" || return $?
            count=$((count + 1))
        done
        for case_name in default inventory; do
            run_parent_case "${TOP}" "${parent}" "${case_name}" yes "${EVIDENCE_DIR}/${parent}-${case_name}-custom" || return $?
            count=$((count + 1))
        done
    done
    expect_value "actual parent invocation count" 20 "${count}"
}

function run_mutations {
    local parent_baseline="${EPICS_PARENT_BASELINE:-}" recorder_baseline="${EPICS_RECORDER_BASELINE:-}"
    local id tree source_file mutation_status expected_hash observed_hash recorder_evidence
    local -a required_baselines=()

    [[ -n "${parent_baseline}" && -n "${recorder_baseline}" ]] \
        || die "Set EPICS_PARENT_BASELINE and EPICS_RECORDER_BASELINE to successful existing cases"
    required_baselines=("${parent_baseline}" "${recorder_baseline}")
    for tree in "${required_baselines[@]}"; do
        [[ "${tree}" == /* && -s "${tree}/status" && "$(< "${tree}/status")" == 0 ]] \
            || die "Successful existing baseline is missing: ${tree}"
        sha256sum --check "${tree}/sources.sha256" > "${EVIDENCE_DIR}/$(basename "${tree}").baseline-source-check.stdout" \
            || die "Baseline sources changed: ${tree}"
    done
    [[ "$(< "${parent_baseline}/native.status")" == 0 ]] || die "Parent baseline native result is not successful"
    grep -Fq 'expected=1.5.0' "${parent_baseline}/expected.txt" || die "Parent baseline is not the default case"
    printf '%s\n%s\n' "${parent_baseline}" "${recorder_baseline}" > "${EVIDENCE_DIR}/baseline-references.txt"
    sha256sum "${parent_baseline}/native/receipt.json" "${recorder_baseline}/manifest" \
        > "${EVIDENCE_DIR}/baseline-proof.sha256"

    for id in M001 M002; do
        tree="${WORKSPACE}/${id}"
        mkdir -p "${tree}/tests/archiver-install" "${tree}/tests/epics-release"
        cp -a "${TOP}/roles" "${TOP}/playbooks" "${TOP}/inventory" "${TOP}/ansible.cfg" "${tree}/"
        cp "${TOP}/tests/check-epics-release-selector.bash" "${TOP}/tests/check-bake-provenance-recorder.bash" "${tree}/tests/"
        cp "${TOP}/tests/epics-release/README.md" "${tree}/tests/epics-release/"
        cp "${CAPTURE_TOOL}" "${tree}/tests/archiver-install/"
        perl -MJSON::PP -MDigest::SHA=sha256_hex - "${tree}" "${id}" "${EVIDENCE_DIR}" <<'MUTATION'
use strict;
use warnings;
my ($tree, $id, $evidence) = @ARGV;
my %rows = (
    M001 => {
        file => 'roles/epics_release/defaults/main.yml',
        old => '_epics_env_default_version: "1.5.0"',
        new => '_epics_env_default_version: "9.9.9"',
        intended => ['epics-default selected value'], also => [],
    },
    M002 => {
        file => 'roles/provenance/files/record-iocrunner-source.bash',
        old => 'if [[ -n "${REQUESTED_REF}" ]]; then',
        new => 'if [[ -n "${REQUESTED_REF}" && "${APP_NAME}" != app_epics ]]; then',
        intended => ['selected EPICS record adds exactly one field'], also => [],
    },
);
my $row = $rows{$id} or die "unknown mutation $id\n";
my $path = "$tree/$row->{file}";
open(my $in, '<:raw', $path) or die "$path: $!\n";
my $original = do {local $/; <$in>};
close($in) or die "$path: close: $!\n";
my $changed = $original;
my $count = ($changed =~ s/\Q$row->{old}\E/$row->{new}/g);
$count == 1 && $changed ne $original or die "$id must change exactly one occurrence\n";
open(my $out, '>:raw', $path) or die "$path: $!\n";
print {$out} $changed or die "$path: write: $!\n";
close($out) or die "$path: close: $!\n";
open(my $record, '>:raw', "$evidence/$id.json") or die "$id.json: $!\n";
print {$record} JSON::PP->new->canonical->pretty->encode({
    %{$row}, id => $id, original_sha256 => sha256_hex($original),
    mutated_sha256 => sha256_hex($changed),
}) or die "$id.json: write: $!\n";
close($record) or die "$id.json: close: $!\n";
MUTATION
        if [[ "${id}" == M001 ]]; then
            source_file="${tree}/roles/epics_release/defaults/main.yml"
        else
            source_file="${tree}/roles/provenance/files/record-iocrunner-source.bash"
        fi
        # shellcheck disable=SC2016
        expected_hash="$(perl -MJSON::PP -e 'use strict; use warnings; local $/; my $r=decode_json(<>); print $r->{mutated_sha256} or die "hash output: $!\n";' "${EVIDENCE_DIR}/${id}.json")"
        observed_hash="$(sha256sum "${source_file}")"
        [[ "${observed_hash%% *}" == "${expected_hash}" ]] || die "Mutation source identity differs before launch"

        mutation_status=0
        if [[ "${id}" == M001 ]]; then
            (run_parent_case "${tree}" epics default no "${EVIDENCE_DIR}/M001-case" "${parent_baseline}") \
                > "${EVIDENCE_DIR}/M001.stdout" 2> "${EVIDENCE_DIR}/M001.stderr" || mutation_status=$?
            cat "${EVIDENCE_DIR}/M001.stdout"
            cat "${EVIDENCE_DIR}/M001.stderr" >&2
            printf '%s\n' "${mutation_status}" > "${EVIDENCE_DIR}/M001.status"
            [[ "${mutation_status}" == 1 && "$(< "${EVIDENCE_DIR}/M001-case/native.status")" == 0 ]] \
                || die "Incomplete M001: mutation did not reach the selected-value assertion"
            if ! { grep -Fq '[ FAIL ] epics-default selected value' "${EVIDENCE_DIR}/M001.stderr" \
                && grep -Fq 'Expected : 1.5.0' "${EVIDENCE_DIR}/M001.stderr" \
                && grep -Fq 'Actual   : 9.9.9' "${EVIDENCE_DIR}/M001.stderr"; }; then
                die "Incomplete M001: unexpected assertion failure"
            fi
            grep -Fq "${expected_hash}  ${source_file}" "${EVIDENCE_DIR}/M001-case/sources.sha256" \
                || die "M001 did not bind the actual mutated guard source"
        else
            python3 "${CAPTURE_TOOL}" "${EVIDENCE_DIR}/M002-native" -- \
                env EPICS_RECORDER="${source_file}" bash "${TOP}/tests/check-bake-provenance-recorder.bash" \
                --epics-clean-selected || mutation_status=$?
            cat "${EVIDENCE_DIR}/M002-native/stdout"
            cat "${EVIDENCE_DIR}/M002-native/stderr" >&2
            printf '%s\n' "${mutation_status}" > "${EVIDENCE_DIR}/M002.status"
            [[ "${mutation_status}" == 1 ]] || die "Incomplete M002: targeted scenario did not fail as intended"
            if ! { grep -Fq '[ FAIL ] selected EPICS record adds exactly one field' "${EVIDENCE_DIR}/M002-native/stderr" \
                && grep -Fq 'expected 7 fields, observed 6' "${EVIDENCE_DIR}/M002-native/stderr"; }; then
                die "Incomplete M002: unexpected assertion failure"
            fi
            recorder_evidence="$(sed -n 's/^Evidence retained: //p' "${EVIDENCE_DIR}/M002-native/stdout")"
            [[ -s "${recorder_evidence}/sources.sha256" ]] || die "M002 recorder source evidence is missing"
            grep -Fq "${expected_hash}  ${source_file}" "${recorder_evidence}/sources.sha256" \
                || die "M002 did not consume the actual mutated recorder"
        fi
        observed_hash="$(sha256sum "${source_file}")"
        expect_value "${id} actual mutated source hash" "${expected_hash}" "${observed_hash%% *}" || return 2
        expect_value "${id} intended assertion failure" reached reached || return 1
    done
    sha256sum --check "${EVIDENCE_DIR}/baseline-proof.sha256" > "${EVIDENCE_DIR}/baseline-proof-check.stdout"
}

function run_species_syntax {
    local species name native_status count=0
    local -a species_files=()

    mapfile -t species_files < <(cd "${TOP}" && rg --files playbooks/species -g '*.yml' | LC_ALL=C sort)
    expect_value "shipped species count" 14 "${#species_files[@]}" || return 2
    printf '%s\n' "${species_files[@]}" > "${EVIDENCE_DIR}/species.list"
    sha256sum "${species_files[@]}" > "${EVIDENCE_DIR}/species.sha256"
    freeze_activation_sources "${TOP}" "${EVIDENCE_DIR}"
    for species in "${species_files[@]}"; do
        name="${species##*/}"
        native_status=0
        python3 "${CAPTURE_TOOL}" "${EVIDENCE_DIR}/${name}" -- \
            ansible-playbook -i "${TOP}/inventory/lab.ini" "${TOP}/${species}" --syntax-check || native_status=$?
        expect_value "${name} syntax status" 0 "${native_status}" || return 1
        count=$((count + 1))
    done
    expect_value "species syntax invocation count" 14 "${count}" || return 1
    sha256sum --check "${EVIDENCE_DIR}/sources.sha256" > "${EVIDENCE_DIR}/source-check.stdout"
}

while [[ "$#" -gt 0 ]]; do
    case "$1" in
        --query-preparation)
            [[ -z "${MODE}" ]] || die "Select one check mode"
            MODE=query-preparation
            ;;
        --parents|--mutations|--species-syntax)
            [[ -z "${MODE}" ]] || die "Select one check mode"
            MODE="${1#--}"
            ;;
        *)
            die "usage: check-epics-release-selector.bash --query-preparation|--parents|--mutations|--species-syntax"
            ;;
    esac
    shift
done
[[ -n "${MODE}" ]] || die "Select one check mode"

for binary in ansible-playbook python3 perl sha256sum stat mktemp rg sed grep cp; do
    require_command "${binary}"
done

trap handle_exit EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

umask 077
mkdir -p "${EVIDENCE_ROOT}" "${TOP}/work/tmp"
EVIDENCE_DIR="$(mktemp -d "${EVIDENCE_ROOT}/${MODE}.XXXXXX")"
WORKSPACE="$(mktemp -d "${TOP}/work/tmp/epics-release-${MODE}.XXXXXX")"
mkdir "${WORKSPACE}/ansible-local" "${WORKSPACE}/ansible-remote" "${WORKSPACE}/tmp"
cd "${TOP}"

if [[ "${MODE}" == query-preparation ]]; then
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
fi

printf "%s\n" "${SOURCE_FILES[@]}" > "${EVIDENCE_DIR}/sources.list"
sha256sum -- "${SOURCE_FILES[@]}" > "${EVIDENCE_DIR}/sources.sha256"
if [[ "${MODE}" == query-preparation ]]; then
    sha256sum -- "${EVIDENCE_DIR}/inventory.ini" "${EVIDENCE_DIR}/extra-vars.json" > "${EVIDENCE_DIR}/inputs.sha256"
fi
# shellcheck disable=SC2016
perl -MJSON::PP -e 'print "Perl $^V JSON::PP $JSON::PP::VERSION\n"' \
    > "${EVIDENCE_DIR}/perl-version.txt"

export ANSIBLE_CONFIG="${TOP}/ansible.cfg"
export ANSIBLE_LOCAL_TEMP="${WORKSPACE}/ansible-local"
export ANSIBLE_REMOTE_TEMP="${WORKSPACE}/ansible-remote"
export ANSIBLE_STDOUT_CALLBACK=default
export ANSIBLE_NOCOLOR=1
export TMPDIR="${WORKSPACE}/tmp"
printf "ANSIBLE_CONFIG=%s\nANSIBLE_LOCAL_TEMP=%s\nANSIBLE_REMOTE_TEMP=%s\nANSIBLE_STDOUT_CALLBACK=%s\nANSIBLE_NOCOLOR=%s\nTMPDIR=%s\n" \
    "${ANSIBLE_CONFIG}" "${ANSIBLE_LOCAL_TEMP}" "${ANSIBLE_REMOTE_TEMP}" "${ANSIBLE_STDOUT_CALLBACK}" "${ANSIBLE_NOCOLOR}" "${TMPDIR}" \
    > "${EVIDENCE_DIR}/environment.txt"
ansible-playbook --version > "${EVIDENCE_DIR}/ansible-version.txt" 2>&1
sha256sum "$(command -v ansible-playbook)" "$(command -v python3)" "$(command -v perl)" \
    > "${EVIDENCE_DIR}/tools.sha256"

if [[ "${MODE}" != query-preparation ]]; then
    case "${MODE}" in
        parents) run_parents ;;
        species-syntax) run_species_syntax ;;
        mutations) run_mutations ;;
    esac
    TEST_COMPLETE=1
    exit 0
fi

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
