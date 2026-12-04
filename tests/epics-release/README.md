# EPICS Release Query Checks

## Scope

The preparation check executes the shipped controller query and shared resolver
once for default distribution acquisition. It uses the repository inventory
followed by an isolated one-host inventory, with no guest connection.

Out of scope: parent-role selection acceptance, installation, provenance,
source reuse, cloud consumer validation and native bake acceptance. Their
approved later-stage checks are not available in this preparation driver.

## Check Design

| Check | Contract | Inputs And State | Expected Comparison | Evidence |
| --- | --- | --- | --- | --- |
| Query completion | M3-joint-r2 Q2 | Fresh private output path; actual shipped query; one isolated host; distribution acquisition; no selector override | Native status 0 from exactly one Ansible invocation | Native receipt, stdout and stderr |
| Result contract | Q1-Q2 | Result from that invocation; parent repository/path defaults read independently as literal data | Exactly five JSON keys; integer schema 1; string selector 1.5.0; acquisition distribution; actual default repository/path; mode 0600 | Original JSON, stat and evaluator output |
| Source identity | Q2 handoff | Named resolver, query, inventory, defaults, driver and capture-tool files before invocation | Same SHA-256 after the invocation | Source member list and native checksum records |

These checks use exact string, type and byte comparisons; they contain no
numeric tolerance or duration threshold. Each input belongs to this one case.
The inventory supplies an SSH target address from the documentation range;
the query must complete entirely through controller tasks. No SSH replacement
or fake query command is used.

## Execution

Run from the repository root:

```bash
bash tests/check-epics-release-selector.bash --query-preparation
```

The entry performs one real default-distribution query and never retries it.
It preserves the ordered inventory sources, extra-vars, source membership and
hashes, Ansible version, native receipt/streams/status, result bytes and mode.
Private evidence remains below `work/m3-release-selector-r2/`; Ansible scratch
remains below `work/tmp/`. Both are retained on success and failure.

The unchanged `tests/archiver-install/capture-command.py` records the real
query's UTC and monotonic timing, command arguments, streams and native status.
The Bash driver requires Ansible, Python 3 for that existing receipt tool,
Perl with core `JSON::PP`, and GNU coreutils. Its embedded Perl uses syntax
available in Perl 5.16; the preparation controller's measured version is
recorded in the private evidence, without implying other platform coverage.

## Outcomes

Passed requires all three preparation checks and retained evidence. Failed
records an observed comparison violation; Incomplete records missing required
capture or evaluation. Native execution errors remain visible. Missing
evidence does not erase a confirmed violation. This bounded result establishes
no parent installation or cloud acceptance.

The later approved budget remains 20 actual parent-selection cases, 14 species
syntax checks, the existing recorder suite plus six EPICS scenarios, two
controller mutations, 13 direct live applications and one shared native bake.
Those stages require their recorded gates and are not run by this entry.
