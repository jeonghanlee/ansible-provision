# EPICS Release Controller Checks

## Scope

The preparation check executes the shipped controller query and shared resolver
once for default distribution acquisition. It uses the repository inventory
followed by an isolated one-host inventory, with no guest connection.

The activated controller entries also exercise the two real parent operators,
the actual recorder and all current species syntax paths at their accepted
counts. Installation, source reuse, cloud consumer validation and native bake
acceptance remain separate live stages.

Out of scope: additional query cases, extra baselines, automatic retries,
additional mutations, guests and installation claims from controller results.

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

## Activated Controller Contract

G4 and the stage authorization must be verified before these entries run.
Each entry retains its own native evidence under the repository work tree.
Perl code targets the existing 5.16 syntax baseline and uses core JSON::PP;
the controller version is captured, without asserting guest module coverage.

| Entry / Check | Contract And Independent Input | Expected Comparison | Evidence |
| --- | --- | --- | --- |
| `--parents` | Q1/T2; each shipped parent has default, canonical inventory, canonical extra-vars over inventory, legacy-only, equal, conflict, empty and whitespace cases; default/inventory repeat with a complete custom inventory | Exactly 20 Ansible calls; accepted selectors equal literal case inputs, default 1.5.0; invalid inputs fail the named shared guard; only its two selection tasks may appear | Per-case inventory/extra-vars, actual argv, source hashes, verbose native streams/status, task and selector assertions |
| Recorder regression | Q3-Q4/T3; unchanged existing real Git and isolated `/etc` fixture path, including interruption/atomic coverage | Existing assertions remain; no application field changes outside the accepted EPICS extension | Full original suite plus the six scenarios below, real manifest snapshots, fixture Git identity and per-command native receipts |
| `--species-syntax` | T1; independently enumerate the shipped species files | Exactly 14 actual Ansible syntax invocations, native 0 for each | Species member list/hash, source manifest and one receipt per species |
| `--mutations` M001 | T3; uniquely replace only the common literal default 1.5.0 with 9.9.9 in a scratch source copy; reuse the successful distribution-default V005 baseline | The same real distribution-parent case reaches and fails `epics-default selected value`, expected 1.5.0, actual 9.9.9 | Existing baseline receipt, exact mutation/source hashes, actual Ansible output and failed assertion |
| `--mutations` M002 | T3; suppress only EPICS requested emission in a scratch recorder; reuse the successful clean-selected V006 baseline | The same real clean-selected scenario reaches and fails `selected EPICS record adds exactly one field`, expected seven fields, actual six | Existing baseline receipt, exact mutation/source hashes, real recorder output/manifest and failed assertion |

No baseline is rerun for mutations. The runner requires the successful existing
baseline record and matching source identities before either scratch exposure.
For `--mutations`, set `EPICS_PARENT_BASELINE` to the retained successful
`epics-default` case directory and `EPICS_RECORDER_BASELINE` to the successful
recorder suite's `epics-clean-selected` directory. Both paths are absolute;
their recorded native outcomes, fixture and source hashes are consumed directly.
A mutation that fails elsewhere is Incomplete, not an intended kill. Each row
runs once. Failures retain evidence and require diagnosis before another run.

### Six EPICS Recorder Scenarios

Every scenario begins with the shipped `write_header` fixture and an explicitly
set clean or dirty real Git checkout. The fixture is outer filesystem input,
not native bake provenance. Requested selectors are independent test inputs.

| Scenario | Input / State | Required Assertions |
| --- | --- | --- |
| Clean selected | Clean checkout at its actual fixture commit; distribution repo; requested 1.5.0 | Actual commit/state/tag, final requested=1.5.0 and exactly seven fields |
| Dirty selected | Explicit tracked-file modification; source repo; requested 1.3.0 | Actual commit with dirty state, tag=-, requested=1.3.0 and seven fields |
| Repeated selection update | Reset clean; record requested 1.5.0, then 1.3.0 against the same checkout | One EPICS row; actual commit unchanged; only the final requested selector remains |
| Empty selector | Reset clean and fresh fixture; literal empty fourth argument | Native refusal and unchanged manifest bytes |
| Whitespace selector | Reset clean and fresh fixture; literal `release 1.5.0` fourth argument | Native refusal and unchanged manifest bytes |
| Unknown extra | Reset clean and fresh fixture; six-field EPICS row plus literal unknown trailing field | Real manifest parser refuses before replacement; malformed input remains unchanged |

The suite exposes only `--epics-clean-selected` for M002 and
`--write-manifest-fixture <path>` for the approved outer filesystem setup.
The fixture-only dispatch invokes the same shipped generator without running
the suite. Source/manifest bytes and command receipts are retained before any
cleanup; current entries keep owned scratch on success and failure.

### Evidence And Limits

All comparisons are exact strings, field counts or bytes; no performance,
duration, tolerance or long-observation requirement is added. Native capture
uses the unchanged receipt tool and preserves raw bytes, UTC and monotonic
timing. Cases set their own inventory, variables and fixture state. A complete
custom inventory defines the parents' nonselector prerequisites explicitly and
loads no repository inventory/group_vars. Selection-only outputs establish no
package, checkout, source build or installed-state result.

Only the existing interruption/atomic scenario exposes a signal; no storage
fault or additional lifecycle rehearsal is introduced. Source/case membership
and hashes bind every invocation to its actual files. Missing capture is
Incomplete, observed mismatch is Failed, and expected guard/mutation failure
is counted only when its intended assertion is reached. The V005/V006 successful
baseline evidence is consumed directly by V007; it is not reconstructed.

Run the released entries individually from the repository root:

```bash
bash tests/check-epics-release-selector.bash --parents
bash tests/check-bake-provenance-recorder.bash
bash tests/check-epics-release-selector.bash --mutations
bash tests/check-epics-release-selector.bash --species-syntax
```

An unsuccessful prerequisite stops that path. No entry automatically repeats
the query, any case, the recorder suite or a syntax invocation.
