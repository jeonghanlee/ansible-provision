# Work Register

## Scope

This document owns the remaining deliverables for ansible-provision on master.
All surviving work is assigned to the Milestone section. Each detail states the
result still needed, the available evidence and the condition for completion.
Completed and retired work is available through the prior-state commit in History.

Out of scope: new product acceptance and live GitHub changes. Runtime execution
is limited to accepted, explicitly authorized detail plans.

Release line: master
Milestone index: 6bf1b9d
Canonical path: `docs/milestone-6bf1b9d.md`
Canonical branch or ref: master
Git upstream: origin/master
Remote tracker: jeonghanlee/ansible-provision, GitHub milestone Backlog

Next session entry point: Check the remaining external prerequisites G1 and G2. M1 and M2 are Blocked, M3 remains Deferred under D2, and no milestone is Ready.

Remaining work: 3 of 7 milestones. Status tally: 4 Complete, 2 Blocked and 1 Deferred. Two external gates are Open. Backlog contains no unassigned work. M4–M7 have their required verification and repository landing evidence, and issue #54 is closed with its final body and state verified.

Accepted ETL scheduler, journal recording and buffer functionality remains
supported by its recorded evidence. The completed tooling work retains its
own completion criteria and evidence. Historical raw inputs that cannot be obtained retain
their recorded unknown or Incomplete outcomes.

## Milestone

### Work

| Group | ID | Work unit | Type | Status | Ready | Deps | Done when / Evidence |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Provisioning | M1 | Finish Archiver distribution and source-build acceptance | Milestone | Blocked | No | G1, D1 | Both acquisition paths meet the retained installation and idempotency contract against the delivered baseline; [detail](#m1---finish-archiver-distribution-and-source-build-acceptance) |
| Provisioning | M2 | Complete SQLite installation on the existing server | Milestone | Blocked | No | G2, D1 | Actual server installation, SQLite, IOC retrieval, restart and reapply checks pass; [detail](#m2---complete-sqlite-installation-on-the-existing-server) |
| EPICS | M3 | Unify the EPICS-env release selector | Milestone | Deferred | No | D2 | Both roles and provenance use the effective selected release, including overrides; [detail](#m3---unify-the-epics-env-release-selector) |
| Tools | M4 | Resolve final-record coverage after normal shutdown | Milestone | Complete | No | D1, D4, D6 | The declared final-record and identity checks have retained evidence and the shared issue closure is verified; [detail](#m4---resolve-final-record-coverage-after-normal-shutdown) |
| Tools | M5 | Verify collection during source-store deletion | Milestone | Complete | No | D4, D7 | Actual deletion overlaps collection, native sizes and status are preserved, and retained-output evaluation agrees; [detail](#m5---verify-collection-during-source-store-deletion) |
| Tools | M6 | Verify accumulation, restart and live measurement overlap | Milestone | Complete | No | D1, D4 | Remaining real measurement regressions have process-bound inputs, observed request intervals and native outcomes; [detail](#m6---verify-accumulation-restart-and-live-measurement-overlap) |
| Tools | M7 | Reconcile ETL tooling evidence and close the consolidated issue | Milestone | Complete | No | M4, M5, M6, D1, D4, D5, D6 | Every surviving #54 criterion has evidence or a dated disposition, published content agrees, and closure is verified; [detail](#m7---reconcile-etl-tooling-evidence-and-close-the-consolidated-issue) |
| Gate | G1 | Deliver the Archiver middleware baseline | External gate | Open | No | | cloud-provision delivers its middleware baseline and provisionable verification environment; [detail](#g1---deliver-the-archiver-middleware-baseline) |
| Gate | G2 | Prepare and approve the existing server | External gate | Open | No | | Server owner confirms the proxy settings and installation approval; [detail](#g2---prepare-and-approve-the-existing-server) |

### Decisions

| ID | Decision | Decision Date |
| --- | --- | --- |
| D1 | Reset the canonical document from the committed prior state and assign all surviving work to Milestone. Consolidate the collection, evaluation and issue-tracking summaries into one issue-finalization deliverable. Determine remaining work from completion criteria and actual evidence. | 2026-11-26 |
| D2 | Defer release-selector unification after changing both existing role selectors to EPICS-env 1.5.0. A later accepted implementation plan selects the variable and provenance changes. | 2026-11-09 |
| D3 | Defer live source-store deletion-overlap verification for later selection of a bounded real case. | 2026-11-11 |
| D4 | Use retained actual evidence first and bounded real execution for missing claims. Preserve original tools, outcomes and accepted functionality. Record missing coverage and native Failed or Incomplete outcomes explicitly. | 2026-10-24 |
| D5 | Retire requirements that depend on unavailable historical journals or complete original full-day inputs. Preserve unknown historical coverage and the original outcomes. Available measurement reconciliation and the remaining live regressions retain their completion criteria. | 2026-11-26 |
| D6 | Define source #46 final-record refusal as detecting loss of receipt-backed application-file bytes or refusing an incomplete trailing record. Keep the changed-invocation and wrong-PID refusals in scope. Establishing whether an entire event disappeared before an independent capture is outside this criterion. Use M4's retained checks for the agreed scope. | 2026-11-26 |
| D7 | Supersede D3 for M5 and resume its bounded T1 and T2 verification on a dedicated fixture VM. Preserve the selected fixture file and verify restoration after the controlled deletion case. | 2026-12-02 |

### Milestone Details

#### M1 - Finish Archiver distribution and source-build acceptance

Origin: 6bf1b9d / M1
Identity History: none
GitHub Issue: none
Status: Blocked

##### Summary

Finish the original whole-assembly acceptance for both Archiver acquisition
paths. The `archiver` distribution-install operator and species still need to
be implemented. The source-build and standalone operator results are already
recorded. Whole-assembly acceptance remains outstanding for both paths.

##### Scope

OpenJDK 21 with the distribution JAVA_HOME, shared Tomcat 9.0.121, MariaDB,
Archiver WARs, group `mid`, user `mid-srv`, site overrides and idempotent reapply.
The `archiver` and `archiver-dev` species layer on `common` + `epics`. The
source-build path uses the Maven Wrapper's Maven 3.9.9 without a separately
installed Maven package. Existing component results are reused at their
recorded versions.

Out of scope: Phoebus, the combined middleware species and site-specific values.

##### Completion Criteria

- [ ] The distribution-install species installs the complete declared stack.
- [ ] The source-build species meets the same stack and service contract.
- [ ] Both species resolve through the normal Make and inventory entry points.
- [ ] Version values use override keys with neutral public defaults; internal endpoints remain in site configuration.
- [ ] Reapply with identical inputs is idempotent and required baseline delivery is complete.

##### Dependencies And Decisions

- G1 is Open. Resume as In progress after its external baseline is complete.
- The accepted scope was narrowed to Archiver Appliance on 2026-10-21.
- The resolved database-schema prerequisite and completed operator work are retained evidence.

##### Implementation Plan

Plan Status: accepted
Plan Acceptance: 2026-10-21 for both Archiver acquisition paths, preserving the earlier accepted operator increments.
Implementation Authorization: earlier operator increments are recorded in History; final whole-assembly execution awaits G1 and its concrete target.
Superseded Plan Artifacts: historical Phoebus and combined-middleware requirements.

1. Confirm the delivered baseline and existing implementation against the two acquisition paths.
2. Implement the `archiver` distribution WAR installation operator and species. Register them in `configure/RELEASE` and add the species group in `inventory/lab.ini`. Retain the `common` + `epics` base and the accepted Rocky 8.10 and Debian 13 scope.
3. Reuse the recorded Java, Tomcat, MariaDB and source-build checks. Run the outstanding structure and integrated installation/reapply checks after the distribution path is available.

##### Test Plan

| Label | Layer | Method | Environment | Expected Result |
| --- | --- | --- | --- | --- |
| T1 | Structure | After implementation, resolve and syntax-check both species and confirm their inventory and Make entries. | Control host | Required operators and both acquisition paths resolve. |
| T2 | Integration | Apply each species, inspect the declared stack, then reapply identical inputs. | Baseline-matching appliance environment | Full installation and idempotency contract passes. |

##### Verification Results

| Label | Observed At | Environment | Result | Evidence |
| --- | --- | --- | --- | --- |
| T1 | Prior-state checkpoint | Control host | Pending | Original whole-assembly structure criterion remains unrun in the retained record. |
| T2 | Prior-state checkpoint | Both acquisition paths | Pending | Standalone and source-build results exist. Whole-assembly acceptance for both paths remains outstanding. |

##### Closure Evidence

Await G1, implementation of the distribution path, and the two outstanding
checks. The prior-state document retains the operator increments, their actual
results and source commits.

#### M2 - Complete SQLite installation on the existing server

Origin: 6bf1b9d / M2
Identity History: none
GitHub Issue: none
Status: Blocked

##### Summary

Apply `archiver_server_sqlite` to the existing general Rocky Linux 8.10 server
and complete the server-specific acceptance checks. The assembly and its local
and disposable-environment checks already have recorded results.

##### Scope

Use the existing server's sudo policy and owner-managed proxy settings. Verify
the installed SQLite appliance through the actual assembly, IOC and retrieval
paths, restart and same-input reapply.

Out of scope: proxy configuration ownership, account access changes and MariaDB removal.

##### Completion Criteria

- [x] Local assembly contract and the optional proxy-check role have recorded passing checks.
- [ ] The assembly installs on the existing server after G2 completes.
- [ ] SQLite contains `PVTypeInfo`, `PVAliases`, `ArchivePVRequests` and `ExternalDataServers`, and the service account can access them.
- [ ] Four JVMs run, the appliance becomes ready, and a health run triggered by its timer succeeds.
- [ ] Three changing numeric IOC PVs are collected and retrieved, with new data after restart.
- [ ] Same-pin reapply succeeds without installation drift.

##### Dependencies And Decisions

- G2 is Open. Resume as In progress after server preparation and installation approval.
- The 2026-10-11 accepted assembly removes the proxy readiness gate and keeps the optional role available.
- The separate completed three-PV installation VM result is available as prior evidence.

##### Implementation Plan

Plan Status: accepted
Plan Acceptance: 2026-10-10, amended on 2026-10-11 to remove proxy-check wiring from the assembly.
Implementation Authorization: local implementation and disposable checks were authorized and executed; existing-server installation awaits G2.
Superseded Plan Artifacts: the earlier proxy-gated assembly design.

1. Confirm the original server and owner-approved inputs when G2 completes.
2. Apply the unchanged server assembly through its normal entry point.
3. Run installation, retrieval, restart and reapply acceptance on that server.

##### Test Plan

| Label | Layer | Method | Environment | Expected Result |
| --- | --- | --- | --- | --- |
| T1 | Existing prerequisite evidence | Reuse the recorded assembly and optional proxy-check results. | Retained real records | Existing implementation coverage is identified. |
| T2 | Installation | Apply the server assembly with the owner's proxy settings. | Existing server | Installation succeeds at the selected pins. |
| T3 | Functional acceptance | Inspect tables, processes and readiness, verify a successful timer-triggered health run, query three real IOC PVs, restart and reapply. | Existing server | Every declared server acceptance condition passes. |

##### Verification Results

| Label | Observed At | Environment | Result | Evidence |
| --- | --- | --- | --- | --- |
| T1 | 2026-10-11 | Controller and dedicated Rocky/Debian guests | Passed within the recorded scope | Assembly checks 10/10, optional role cases 21/21 on Rocky and 7/7 on Debian. Complete original records are in History. |
| T2 | Not run | Existing server | Pending | Requires G2. |
| T3 | Not run | Existing server | Pending | Requires G2 and the actual installation. |

##### Closure Evidence

The existing-server installation and functional checks remain outstanding.

#### M3 - Unify the EPICS-env release selector

Origin: 6bf1b9d / M3
Identity History: none
GitHub Issue: none
Status: Deferred

##### Summary

The `epics` and `epics_build` roles currently select the release through
`epics_env_version` and `epics_env_tag`. Unify selection and verify that provenance
records the effective value, including an inventory or extra-vars override.

##### Scope

Select one variable and its location, update both role readers and provenance,
and update their documentation. Retain tag selection for `epics`, tag-first and
branch-fallback selection for `epics_build`, and standalone role usability.

Out of scope: site modules, the EPICS Base selector and another repository's bake implementation.

##### Completion Criteria

- [ ] One override changes the release used by both roles.
- [ ] Provenance records the effective release with and without an override.
- [ ] Every species playbook passes its syntax check.

##### Dependencies And Decisions

- D2 defers this implementation. A new accepted plan selects the variable and readers.

##### Implementation Plan

Plan Status: draft
Plan Acceptance: none
Implementation Authorization: none
Superseded Plan Artifacts: none

1. Inventory both selectors, role readers, provenance and documentation.
2. Select the common variable and preserve supported source-ref behavior.
3. Apply the selected change and verify its actual consumers.

##### Test Plan

| Label | Layer | Method | Environment | Expected Result |
| --- | --- | --- | --- | --- |
| T1 | Static | Syntax-check every species playbook. | Control host | All selected playbooks pass. |
| T2 | Integration | Apply both roles with defaults and an override and read actual provenance. | Dedicated suitable environment | Effective release and recorded release agree. |

##### Verification Results

| Label | Observed At | Environment | Result | Evidence |
| --- | --- | --- | --- | --- |
| T1 | Not run | Control host | Pending | Unification is deferred. |
| T2 | Not run | Dedicated environment | Pending | Unification is deferred. |

##### Closure Evidence

Deferred under D2.

#### M4 - Resolve final-record coverage after normal shutdown

Origin: 6bf1b9d / M4
Identity History: none
GitHub Issue: #54, https://github.com/jeonghanlee/ansible-provision/issues/54
Status: Complete

##### Summary

The 7200-second shortened observation and five stopped-collector calls supply
the technical evidence for D6, including exact application-log restoration.
M7 verified the shared issue's final published body and closed state.

##### Scope

Final application-file capture, invocation/PID/file identity, refusal of
receipt-backed byte loss and incomplete trailing records, repeated terminal
refusal and replay.

Out of scope: events lost before any independent capture, another full-day
producer and changes to accepted ETL functionality.

##### Completion Criteria

- [x] Actual final/post-stop capture retains all required application-file bytes with the original invocation, PID, inode and prefix identity.
- [x] A changed invocation, wrong PID, loss of receipt-backed bytes or an incomplete trailing record refuses complete evidence. The four altered cases in M4 / T2 returned status 1 and retained the intended diagnostics.
- [x] Repeated terminal invocation dispatches no second stop and leaves original evidence unchanged; real replay reproduces the result.

##### Dependencies And Decisions

- D6 sets the final-record boundary for source #46 and resolves the open scope condition on 2026-11-26.
- M7 owns reconciliation and closure of the shared #54. The retained M4 evidence can be used in its issue body before the final closed state is observed.

##### Implementation Plan

Plan Status: accepted
Plan Acceptance: 2026-11-26 for one real 7200-second observation and five stopped-collector calls. D6 accepts the evidence boundary for source #46.
Implementation Authorization: the bounded execution is complete. D6 authorizes recording the result at the agreed scope. M7 owns the separate GitHub operation.
Superseded Plan Artifacts: the historical draft's already executed identity and partial-record cases.

1. Use M4 / T1 and T2 to confirm capture, each refusal and restoration. Use M4 / T3 for repeated refusal and replay.
2. Associate the source #34 capture/restoration criterion and source #46 refusal criterion with those results. Carry D6's exact refusal wording into the M7 issue body.
3. Record the shared issue readback in Closure Evidence when M7 verifies publication and closure.

##### Test Plan

| Label | Layer | Method | Environment | Expected Result |
| --- | --- | --- | --- | --- |
| T1 | Normal finish | Actual shortened observation, final capture and normal stop. | Dedicated Rocky 8.10/systemd 239 appliance | Native Passed and successful same-boot stop. |
| T2 | Stopped collector | One intact call and four isolated changed-input calls through installed collect.py. | Same stopped appliance and genuine pre-stop receipts | Intact status 0, four intended refusals with status 1, exact restoration. |
| T3 | Repeated request and replay | Reuse actual repeated-finish refusal and independent frozen replay. | Retained actual terminal inputs | No second stop, original bytes preserved and seven artifacts reproduced. |

##### Verification Results

| Label | Observed At | Environment | Result | Evidence |
| --- | --- | --- | --- | --- |
| T1 | 2026-11-27T02:23:33.698127+00:00 | Dedicated actual appliance | Passed | Observation elapsed 7200.000315512001 monotonic seconds. Native terminal Passed, stop status 0 in 11.2835461020004 seconds, no terminal errors. |
| T2 | 2026-11-27T02:23:53.275417+00:00 | Same stopped appliance | Five declared outcomes verified | Intact status 0. Changed invocation, wrong PID, receipt-backed truncation and incomplete final record each return 1 with the intended journal diagnostic. Each case verifies restored bytes and inode. |
| T3 | 2026-11-19T22:21:46.335638+00:00 | Isolated retained-input run and independent recipient | Passed within the declared replay scope | Repeated finish status 1, no child stop, seven byte-identical replay artifacts, preservation of 63900 copied input and 448 JDK members. |

The private archive is
`work/etl-shared-vm-preparation-20261126/receipts/100-preserve-native-evidence/stdout`.
Its complete 572-member record is
`work/etl-shared-vm-preparation-20261126/native-evidence-members.json`.
The archive contains the genuine checkpoint, original logs, all five case
inputs, native streams, errors and restoration records. Repeated-request
replay is in `work/m41-repeated-replay-20261119/result.json`.
The provider recorded the dedicated VM shut off at 2026-11-27T02:26:18.304443+00:00,
with its disk and evidence retained.

##### Closure Evidence

D6 resolves source #46's final-record criterion. M4 / T1–T3 establish the
agreed technical scope. The verification record landed in
`d700aafc7080ec4400af6f60c26152cc60832118`. M7 / T2–T3 verified the final
published body and closed/completed state of #54 at 2026-12-03T02:00:30Z.
M7 Closure Evidence records the shared final body hash and native readback.

#### M5 - Verify collection during source-store deletion

Origin: 6bf1b9d / M5
Identity History: none
GitHub Issue: #54, https://github.com/jeonghanlee/ansible-provision/issues/54
Status: Complete

##### Summary

Observe real file removal while the shipped collector measures store size,
then verify the saved native result through its real reader. Existing retained
parser checks supply narrower evidence.

##### Scope

Actual collector measurement, independently observed removal overlap, surviving
size, native status, unrelated command failures and frozen-result evaluation.

Out of scope: storage-failure product tests and accepted observation data.

##### Completion Criteria

- [x] Real source-file removal overlaps native collection and independent records establish the overlap.
- [x] Actual surviving sizes and command status are preserved, including unrelated command failures.
- [x] Actual collected output and frozen retained-input evaluation agree.

##### Dependencies And Decisions

- D7 supersedes the D3 deferral for M5 as of 2026-12-02. M7 uses M5's results for source #47 and the linked source #34/#35 conditions.
- D4 requires real native commands and actual inputs for the selected claim.

##### Implementation Plan

Plan Status: accepted
Plan Acceptance: 2026-12-02 for the selected bounded M5 live case and retained-result check.
Implementation Authorization: 2026-12-02 for the dedicated fixture VM, one selected disposable file, its restoration, and the actual permission-denied control.
Superseded Plan Artifacts: none

1. Use a dedicated shortened-chain appliance with the shipped 903-PV fixture. Select one fixture-generated disposable `.pb` file under its MTS `ArchiverStore` and an interval between regular MTS updates. Record the resolved store, guest/boot, native `du` path and version, candidate path/inode/hash, pre-run inventory and free space. Retain an exact copy of the candidate outside the store for restoration.
2. Run the installed `etl-pass/collect.py` with a fresh output directory and `fixtures/pvs-all.csv`. Launch the actual `du -sb` from a recording wrapper at the command boundary and relay its original stdout, stderr and exit status to the collector. Scope the trigger to the `du` child walking the selected MTS root. First trace an intact walk with Linux `ptrace` and record the metadata syscall that follows discovery of the selected basename. Resolve relative syscall paths against the tracee's directory or directory descriptor. Require the intact walk to find the selected inode and record its native size and status.
3. On the deletion walk, use `PTRACE_SYSCALL` to stop that real child at entry to the same metadata call after its directory scan has returned the candidate. Verify the resolved path and inode against the intact receipt. Signal a separate process to perform one real `unlink` on that file and record its completion against the guest monotonic clock. Resume the original syscall immediately after a successful unlink and record its actual `ENOENT` return. With a two-second hold limit, release the child on timeout or guard failure, record the incomplete attempt and restore the file if it was removed. Retain child start/end, directory entry, syscall entry/exit and unlink times with the native diagnostic for the same path. The [Linux `ptrace` manual](https://man7.org/linux/man-pages/man2/ptrace.2.html) defines the syscall stops.
4. Use at most five collector attempts, including the intact walk, within 20 minutes after readiness, with the collector's 60-second `du` limit and a 2 GiB reserve. Compare `stores.mts.bytes` with the native result and a quiescent `du -sb` of the surviving inventory before restoration. Keep the collector's earlier file and PV counts as pre-walk measurements. Restore the file after every changed trial and verify bytes and expected inventory. Stop after obtaining the required overlap and native outcome, or on failed restoration, unrelated store drift, low space or lost evidence. Preserve the native outcome and mark the attempt Incomplete if the trigger or overlap proof is missing.
5. Freeze each genuine child result as `returncode`, `stdout` and `stderr` with its direct collector `sample.json` and independent size records. Reuse the shipped `StoreSizeTests.test_actual_du_result_from_a_racing_removal_is_accepted` in `etl-pass/test_retest.py` with `ETL_SOAK_DU_RACE_EVIDENCE` naming the frozen real result. For the negative control, run actual GNU `du` under an unprivileged account on a separate disposable path with a deliberately unreadable directory, and submit its original return code and streams to `collect.tolerated_du`. Record the reader's refusal alongside the unchanged command evidence.

##### Test Plan

| Label | Layer | Method | Environment | Expected Result |
| --- | --- | --- | --- | --- |
| T1 | Real collection | Run the installed collector against `fixtures/pvs-all.csv`. Trigger a real unlink after the native `du` walk discovers the selected MTS file and stops at entry to its metadata syscall. Retain syscall/unlink timing, native streams/status, surviving inventory and `sample.json`. | Dedicated disposable shortened-chain appliance | Syscall entry, successful unlink and native `ENOENT` are observed in that order for the same file. `du` returns 1 with a missing-file diagnostic and byte total. The byte total matches the surviving inventory and `stores.mts.bytes`. Restoration verifies bytes and expected inventory. |
| T2 | Retained result | Read T1's actual result through the shipped retained-evidence test. Use `collect.tolerated_du` on the actual permission-denied control. | Isolated copies of native outputs from the disposable guest | Reader size equals the numeric `du` result and the T1 collector size. The unrelated permission error is refused and its native status and diagnostic remain available. |

##### Verification Results

| Label | Observed At | Environment | Result | Evidence |
| --- | --- | --- | --- | --- |
| T1 | 2026-12-02T21:10:44Z | Dedicated Rocky 8.10 / systemd 239 shortened-chain appliance, GNU coreutils 8.30, all 903 shipped fixture PVs connected and archiving | Passed | Two actual full collectors returned 0 with no errors. The intact native walk returned 0. After the same inode was discovered, a separate worker unlinked it between entry and exit of the same native metadata syscall. The syscall returned ENOENT and native du returned 1 with its original diagnostic. Native, collector and independent surviving totals were all 8,844,592 bytes. The metadata hold was 87,464 ns. Restoration verified the original inode, metadata, SHA-256, single link and complete inventory, returning MTS to 8,846,640 bytes. |
| T2 | 2026-12-02 UTC | Verified isolated copies of T1's actual output and the guest's actual unprivileged permission-denied output | Passed | The shipped `test_retest.py` case `StoreSizeTests.test_actual_du_result_from_a_racing_removal_is_accepted` ran once with `ETL_SOAK_DU_RACE_EVIDENCE` naming T1's frozen genuine result and returned 0. The real reader accepted 8,844,592 bytes from the race output, matching T1. An actual nobody-account du returned 1 with Permission denied and a numeric total. The reader refused that original result. All 344 frozen evidence members remained unchanged through replay. The three shipped source manifests passed coverage and checksum verification on the replay copy. |

Private evidence is retained under
`work/m5-store-deletion-20261202T183452Z/`. The guest archive is
`m5-evidence.tar.gz`, with SHA-256
`03504fa0964c098c9d1cf155314f7ca9612da0907e73a8d0536edd7c3c98cf30`.
`evidence-members.json` records its complete extracted membership and hashes.
The original command streams, syscall timeline, collector samples, independent
walks and restoration proof are under `frozen/`. The real retained-evidence
test, source checks and reader results are under `replay/`.

The collector's 903-file and 903-PV MTS counts precede its native walk. The
independent surviving inventory contained 902 files during the deletion case.
Both full samples retained all 903 PVs connected and archiving. The test used
two of the five permitted collector attempts in the stable interval following
the actual 21:10 UTC ETL completion. The earlier historical parser checkpoint
remains narrower evidence than these actual-command results.

##### Closure Evidence

All three M5 technical criteria passed. The verification record landed in
`d700aafc7080ec4400af6f60c26152cc60832118`. M7 / T2–T3 verified the final
published body and closed/completed state of #54 at 2026-12-03T02:00:30Z.
M7 Closure Evidence records the shared final body hash and native readback.
The dedicated guest was normally shut down after evidence transfer. Its disk,
definition, reservation and evidence were retained. The provider's completed
notice and an independent read-only hypervisor query confirmed shutdown.
The private evidence directory contains the verification locator and native
state output in `vm-closure.json`.

#### M6 - Verify accumulation, restart and live measurement overlap

Origin: 6bf1b9d / M6
Identity History: none
GitHub Issue: #54, https://github.com/jeonghanlee/ansible-provision/issues/54
Status: Complete

##### Summary

The real measurement regressions establish accumulation, process restart and
live request/pass-completion overlap alongside the retained-report and
query-bound evidence.

##### Scope

Accumulation, process restart and any required live request/pass-completion
overlap. Each measurement binds its process lifetime, time bounds, units,
actual workload and original input identity.

Out of scope: recovery of unavailable historical raw populations and repeated product acceptance.

##### Completion Criteria

- [x] Bounded real accumulation has independently identified input, interval and native output.
- [x] A real process restart is reflected in process/lifetime-bound measurements and saved evidence.
- [x] Required live request/pass overlap has actual request and pass-completion boundaries.
- [x] Retained-input and bounded real measurement regressions agree on their declared claims, preserving unresolved coverage.

##### Dependencies And Decisions

- D1 carries this unstarted live scope into the current Milestone.
- D4 selects retained evidence before another bounded live case.
- D5 leaves unavailable historical totals, populations, query bounds and complete OOM coverage explicitly unknown.

##### Implementation Plan

Plan Status: accepted
Plan Acceptance: 2026-12-01 for the T3 Final Execution continuation below.
Implementation Authorization: 2026-12-01 continuation for a fresh dedicated guest, progress-gated native full-sampler rehearsals with cause and coverage reviewed after each set of three slots, and one 7200-second observation conditional on a verified rehearsal overlap.
Superseded Plan Artifacts: completed retained-report and query-bound preparation steps and the fixed-phase T3 retest below. The original M6 execution plan remains below as the basis of its retained results.

The original M6 / T1–T4 plan was accepted on 2026-11-27 and authorized on
2026-11-30 for a dedicated guest with allocation through its finished notice.
This retest covers the remaining T3 criterion. The T1, T2 and T4 results and
the original T3 observation, capture, native verdicts and hash remain evidence.

###### Superseded T3 Fixed-Phase Retest

This historical plan limited the fixed-phase retest to three slots. T3 Final
Execution below replaces its rehearsal procedure and supplies the current
continuation authorization.

The original 26 wire exchanges lasted 6.776 to 33.719 ms. All 24 regular
transition-0 pass ends followed their nearest completed exchange. The closest
gap was 1.014 s. Median transition-0 completion was 3.136 s after its scheduled
time, and median collector lead to the request was 0.898 s. Start the rehearsal
at a proposed dispatch phase of 2.24 s after the scheduled transition-0 time.
The previous 0.882 s span of pass completion times makes overlap at any single
phase uncertain.

1. Propose one fresh dedicated Rocky Linux 8.10/systemd 239 guest with the
   original M6 resource profile, 2 vCPU, 8 GiB RAM and 64 GiB disk, allocated
   through the finished notice. Use the same pinned `archiver_dev_uds`
   deployment, `common.yml`, `shortened.yml`, 903-PV fixture and approved
   deadband adjustment as the retained observation. The retained guest and
   original evidence stay preserved. Its observed source pins differ from the
   guards in `prepare-retest.py`. Follow the shipped
   [fixture installation and registration procedure](../tests/archiver-soak/README.md#fixture-installation-and-registration)
   and [fresh instrumentation procedure](../tests/archiver-soak/README.md#fresh-deployment-initialization)
   with the shipped collector bundle. Save the boot, tool and fixture hashes,
   configuration, PV readiness and available disk space.
2. Run `initialize-fresh.py prepare --duration-seconds 7200 --chain shortened`
   in the guest using the execution environment verified for the native
   `timedatectl` query. Require zero preparation findings. After the
   `health_journal_since` boundary recorded in `state.json`, wait for a
   successful instrumented health completion in the current boot. Require an
   actual error-free full collector sample on `/var/lib/etl-soak` with that
   health record, the exact 903 connected and archiving PVs, four JVMs, and
   synchronized time before starting the rehearsal. Recheck those conditions
   before launch. Keep a disk reserve of 2 GiB or more. The readiness sample
   is a setup check outside the rehearsal count.
3. Rehearse on at most three consecutive regular transition-0 firings before
   opening any observation. For each slot, schedule the installed
   `etl-soak-sample.timer` to call its unchanged service once at the expected
   transition-0 firing time plus the candidate phase. Use an absolute UTC
   `OnCalendar` in a VM-local runtime drop-in, reset the inherited calendar,
   and disable timer persistence during the rehearsal. Verify the guest's
   calendar parser and effective next trigger before arming the timer. Retain
   the actual dispatch time and use the normal collector lock. For each slot,
   start a separate loopback timing capture before dispatch. Wait for the
   full sampler service to complete successfully and release the collector
   lock. Once the response's upper timing margin has elapsed, run
   `collect.py --journal-only` against the same observation root and fixture.
   Require an application-file receipt from the same ETL invocation with a
   capture start after that upper boundary. Close the capture and check its
   final drop count and response framing before using that slot's timing.
   Rehearsal records precede the observation window.
4. Use the timing rule below for the rehearsal. A valid overlap has an
   actual same-invocation transition-0 `endedAt` strictly inside the completed
   wire interval, clear of the timing margin at both ends. For a valid
   non-overlap, set the next candidate phase to the preceding phase plus the
   signed difference between `endedAt` and the wire interval midpoint. Record
   the input times and resulting phase. Keep the candidate inside the next
   five-minute period. A missed or unusable slot consumes one of the three.
   Stop on readiness or identity drift, missing required
   evidence, disk reserve breach, or a sample that exceeds 300 s. If the three
   slots yield no verified overlap, record T3 as Incomplete and leave the
   7200-second observation unopened.
5. After the first valid overlap, use its programmed phase on the same
   sampler timer at a five-minute cadence. Install the recurring calendar in
   the VM-local runtime drop-in, keep the guest's sampler service unchanged,
   and use the same timer accuracy as the rehearsal. Verify its first two
   future trigger times, lock availability, and that the launch and first
   full sample can finish before the next periodic slot. Use an actual recent,
   clean full sample and `verify-chain.py` evidence for the same boot,
   duration, fixture and configuration. Capture the metrics exchanges through
   the final sample. Open at most one 7200-second window with the shipped
   `launch-retest.py` and `observe.py` path. Record the launch return time
   in UTC before the next periodic sampler fires. Read `started_at` and
   `initial_sample_record` from `observation.json`, then require `rc = 0` in
   that command receipt. Select exactly one `raw/*/sample.json` with
   `sample_kind = full` whose `observed_at` is at or after `started_at` and
   whose `completed_at` is at or before the recorded launch return. Require
   that sample to meet the readiness conditions from step 2. If the
   observation opened and the sample is missing, ambiguous, or fails
   readiness, use the shipped abort path and retain the outcome. If launch
   leaves no manifest, preserve the launch result and stop. Allow at most
   900 s after the window for final collection and normal shutdown.
6. Preserve the original observation and the new run separately. Freeze the
   rehearsal timing receipts, runtime drop-in, collection streams, pass-end
   evidence, command exit codes, finished observation and hashes under a new
   private `work/m6-t3-retest-<UTC timestamp>/` directory. Apply the timing
   rule below to every full sample in the timed window, including the
   qualifying final sample. Run the shipped `aggregate.py` on a verified
   copy. Require at least one qualifying live overlap in this 7200-second
   run and agreement between the independent and native ambiguity totals
   and permissible counter readings. Preserve all native findings and
   verdicts. A completed observation without verified overlap remains
   Incomplete. There is one observation attempt in this plan.

###### T3 Final Execution

Continuation authorization: 2026-12-01. The final execution uses a fresh
guest and replaces the exhausted fixed-phase rehearsal procedure above.

1. Deploy the same pinned appliance and 903-PV fixture to a fresh dedicated
   Rocky Linux 8.10 guest. Run native instrument installation and preparation
   in the current boot. Use the native observation root so its kernel journal
   boundary and JVM checkpoint directory come from preparation. Verify the
   current fixture, health completion, tool hashes, chain, clock and disk
   reserve. Preserve evidence on the prior guests and in their archives.
2. Use a process-local timing hook at entry to the byte-identical native
   collector's metrics request. A VM-local runtime sampler service override
   supplies the hook. It reads real progress and waits for the selected
   time before the native request. The first three attempts used the
   management endpoint for progress. They observed 4 to 220 ms of lead
   at the same progress threshold. Subsequent attempts read progress
   from the same ETL process's direct endpoint and retain a separate
   wire receipt for each read. The native sampler metrics request uses
   the management endpoint.
   Arm the sampler early enough to reach that point while the regular pass
   is still ahead. Base its start on a passive same-boot pass. Around each
   selected transition-0 firing, use at most three seconds of serial
   progress queries. Use the latest observed progress and its change
   over time to choose the release. Each auxiliary request has its own
   receipt. The native request and sample retain their existing receipts.
3. Rehearse first on a regular transition-0 firing. Use the full sampler,
   post-response journal-only collection, the wire timing rule below,
   and the normal collector lock. A clean full sample and a same-invocation
   pass end within the native wire interval are both required. Retain each
   result. When a valid measurement misses the interval, use its measured
   lead to correct the next release. Review the cause and coverage after
   each set of three slots before deciding whether a corrected attempt can
   recover missing evidence. Stop for an unsafe or unverifiable target,
   identity drift, or loss of required readiness.
4. Keep the qualifying runtime sampler configuration and verified
   five-minute cadence for one 7200-second observation. Use the native
   launch, initial full sample, terminal actions, and collector. Keep the
   wire capture through the final sample. Bind the auxiliary requests
   separately from each native sample, preserve the observation's native
   verdicts, and apply the existing replay, counter reconciliation, and
   overlap criteria. Accept T3 only with a qualifying native full-sample
   overlap in the timed observation and agreement with the shipped
   evaluator. Keep the prior results and the final execution evidence
   in separate private archives.

The native observation started at 2026-12-01T22:05:35.420639+00:00. The
initial full sampler returned status 0 and recorded no collection errors.
Native collection finished at 2026-12-02T00:05:56.696695+00:00. The
retained evidence and the final judgment are in Verification Results.

###### Original M6 Execution

These steps describe the authorized 2026-11-30 execution and its retained
verification path.

1. Use the retained measurement and query-bound records below, plus the prior-state `Retained Pass-Overlap Regression`, as baselines. Identify which measures the live check will compare and keep each baseline's original verdict. Proposed target is one dedicated Rocky Linux 8.10/systemd 239 appliance using `etl-pass/common.yml`, `shortened.yml`, the shipped `fixtures/pvs-all.csv` and its three IOC databases. Record the guest allocation, boot, tool and fixture hashes, approved fixture adjustment, usable disk, connected archiving population and readiness evidence before execution.
2. For T1, run the installed full `etl-pass/collect.py` with the shipped fixture in a fresh output directory while observation timers are idle. Select a before and an after metrics request from the loopback trace below. The full sample reads the application log before it requests metrics, so attest the pass coverage with a subsequent capture.

   After the second HTTP response ends and its timing margin elapses, run the installed `collect.py` with `--journal-only` against the same T1/T2 output directory and fixture, before any service restart. Record the unchanged boot, systemd invocation and ETL PID. Confirm the active `IndependentEtlEvidence` file appender in the ETL JVM's `LOG4J_CONFIGURATION_FILE` uses `bufferedIo=false` and `immediateFlush=true`. In the new `etl-application.jsonl.receipt.json`, require `started.utc` after the upper timing boundary, the earlier `device` and `inode`, and `trailing_bytes` equal to zero. Verify the captured file against the receipt hash and compare its earlier prefix with the preceding capture. Keep the receipt, `etl-application.jsonl`, appended `passes.jsonl`, collector status and named errors. Require successful ETL log capture and use those complete records to account for pass endings across both request intervals and the interval between them.

   Require both complete request intervals, including their timing margins, to be free of transition-0 pass endings for that invocation. Retain rejected pairs and select another within the existing limit. Independently count distinct successful regular transition-0 completions strictly between the first response end and second request start. Require at least two and account for every pass in the interval. Compare that count to the `Passes so far in ETL(0&raquo;1)` counter delta from raw `metrics.json`. Bind the selected requests and later log receipt to `sample.json`, `processes.csv` and `jstat.csv`. Retain the 903-PV registration and actual source timestamps for `AASOAK:S1:CH01` as workload evidence. Record rates with the units in `etl-pass/rate-semantics.json` and their sampling times.
3. For T2, preserve the pre-restart evidence and perform one actual `systemctl restart epicsarchiverap-maven.service` in the disposable guest outside a timed observation. Record systemd invocation, boot, all four JVM PIDs and `/proc` start ticks before and after. Capture the first recovered full sample in the same T1/T2 output directory so the collector exercises its previous-process identity check, followed by another sample on the new identities. Compare the process rows and jstat to the independent process records. Verify that the first new-process CPU row leaves its cross-lifetime delta empty and that the subsequent same-lifetime row derives its value from the new process. Propose a 30-minute cap for T1/T2 after readiness, 300 seconds per full sample, 180 seconds per service restart and recovery, and a 2 GiB disk reserve.
4. For T3, use the prepared `/var/lib/etl-soak` root with the unchanged shortened configuration once the appliance is stable after T2. Use the supported 7200-second path through `launch-retest.py`, `observe.py` and the installed collector. Start the loopback trace before launch and keep it through final collection. Use observed collector lead time and the normal ETL schedule to place up to three additional full samples through the installed collector on that same observation root. Start an additional sample only when the scheduled sampler is idle and the measured sample time fits before the next scheduled sample or finish; retain the normal sampler and collector lock. Allow one 7200-second window and at most 900 seconds beyond it for final collection and shutdown.
5. Stop on readiness or identity drift, unexpected service failure, low disk space, a missing required receipt or a time limit. Freeze inputs, output streams, exit codes, independent receipts and evidence hashes before analysis. Re-derive T1/T2 from copied native CSV and JSON, with the post-response log receipt for T1. Run `etl-pass/aggregate.py --input <copied finalized observation> --output <new result>` for T3. Compare its native evaluator's counters and ambiguity total using the method below and retain any independent native Failed or Incomplete result. Judge T1 and T3 against their respective limits. Missing valid reference requests or missing post-response log coverage leaves T1 Incomplete. A missing proved live overlap leaves T3 Incomplete.

###### Metrics Request Timing

Use TShark on the dedicated guest's `lo` interface, restricted to TCP port
17665. Confirm on the guest that the installed TShark can decode HTTP on that
port and can identify a completed reply from an actual readiness sample.
Enable both TCP and HTTP reassembly. Emit metadata fields `frame.number`,
`frame.time_epoch`, `tcp.stream`, `tcp.len`, `tcp.segment`,
`tcp.reassembled.length`, `http.request.uri`, `http.request_in`,
`http.response.code`, `http.content_length` and `http.chunk_size`. Retain
capture drop counters and tool version. Keep only the receipts needed for
`/mgmt/bpl/getApplianceMetricsForAppliance?appliance=appliance0`.
Match the single-segment request to its response by TCP stream and
`http.request_in`. Use the request frame and the completed response frame as
the independent interval. Require proof of complete Content-Length framing or
the terminating chunk, including the reassembly fields for multi-segment
replies. Mark a request or response with unresolved frame boundaries as
incomplete. [TShark manual](https://www.wireshark.org/docs/man-pages/tshark.html)
and [packet reassembly](https://www.wireshark.org/docs/wsug_html_chunked/ChAdvReassemblySection.html).

For each successful full-sample `metrics.json`, pair exactly one such exchange
to the sample's raw directory using the endpoint and the interval from
`observed_at` through `metrics_observed_at`. Retain both the wire interval and
the collector interval ending at `metrics_observed_at` with duration
`metrics_ms`. Reject a missing or ambiguous pairing. Record the boot, clock
synchronization and timestamp precision. Use a boundary margin of at least
1 ms, widened for observed clock movement and capture timestamp precision.
If a drop, clock step or uncertain response framing invalidates a boundary,
record the affected timing evidence as incomplete.

For T3, first prove that a raw application-file `endedAt` for the same
invocation and transition lies strictly inside at least one wire interval,
clear of the timing margin at both ends. Evaluate the full native ambiguity
count independently from the copied input. Use every metrics-bearing full
sample whose `observed_at` falls from observation start through terminal
`finished_at`, including a qualifying final sample. Use the invocation in
`observation.json` and pass records from `passes.jsonl`. For each sample and
each transition, add one if any of those passes ended from
`metrics_observed_at` minus the `metrics_ms` duration in milliseconds through `metrics_observed_at`, with
both endpoints included. Compare that sum to `evaluation.metric_window_ambiguities`
and compare the native metric fields with the permissible pre/post-pass
readings. The wire interval proves the live overlap. The full sum uses the
stored collector intervals that the evaluator actually reads.

##### Test Plan

| Label | Layer | Method | Environment | Expected Result |
| --- | --- | --- | --- | --- |
| T1 | Accumulation | Pair both collector snapshots to actual HTTP request intervals. After the second response and its timing margin, collect the same invocation's application log with the installed `collect.py --journal-only`. Count regular transition-0 passes using the saved captured records. | Dedicated shortened-chain guest before a timed observation or restart | The later receipt proves log coverage across both reference requests and the intervening interval. Both reference requests are clear of pass endings within their timing margins. The positive counter delta equals the independently observed completion count between them. |
| T2 | Restart | Run the actual appliance restart and three identity-bound collector checkpoints spanning it. | Same guest and collector state as T1, outside a timed observation | Systemd invocation and JVM process identities show the restart. Process measurements remain attached to the appropriate lifetime. The first new-process CPU delta is empty and the next matches independent same-lifetime calculation. |
| T3 | Live request overlap | Follow T3 Final Execution. Use a process-local timing hook and actual ETL progress to release the unchanged native full sampler's metrics request. Review cause and coverage after each set of three rehearsal slots. A clean full sample with a qualifying wire overlap admits one 7200-second run. Pair the completed HTTP exchanges with native samples and independently reconcile the finalized copied inputs through the shipped aggregate/evaluator. | Fresh dedicated shortened-chain guest with the same pinned deployment and 903-PV fixture, then isolated retained copies | At least one wire interval in the 7200-second window brackets a same-invocation pass end beyond the timing margin. The native total equals the independently counted sample/transition pairs. Counters agree with the permitted readings. A missing qualifying overlap remains Incomplete, and native outcomes are preserved. |
| T4 | Retained comparison | Re-derive T1 from its frozen metrics, timing and post-response log records. Re-derive T2 from its frozen process records and compare T3's metrics checks with the retained positive and negative regressions. | Isolated copies of actual results and the retained prior-state evidence | T1/T2 reconcile with their independent receipts. T3 agrees with its independent timeline and the previously verified metric rule. All native statuses and any coverage gaps remain explicit. |

##### Verification Results

The earlier retained report and its verification are
`work/m43-measurements-20261110/report.json` and
`work/m43-measurements-20261110/verification.json`. They cover eight JVM groups,
the available freshness query bounds and visibility request/response times.
Historical visibility query bounds remain unknown.

The later default/absent run retains query start/end and request/response times
for 260967 freshness queries and 1734 visibility attempts within its observation
window. Read the native files under
`work/m38-default-20261116/absent/recipient-input/state/raw/` and the window in
`work/m38-default-20261116/absent/recipient-input/state/observation.json`.

The query-bound correction and five retained-input overlap cases are recorded
in the prior-state document. Those results cover their measured inputs.

| Label | Observed At | Environment | Result | Evidence |
| --- | --- | --- | --- | --- |
| T1 | 2026-11-30T17:35:40.632429+00:00 | Dedicated Rocky Linux 8.10, shortened chain, original 903-PV population with the approved deadband adjustment | Passed | Two distinct regular transition-0 completions occurred between the completed reference exchanges. The native counter increased by two. The same-invocation post-response application-file receipt covered both request boundaries with a 1 ms margin and zero trailing bytes. Both native samples retained the representative PV's source timestamp and the sampled rates. |
| T2 | 2026-11-30T17:36:55.150958+00:00 | Same guest and collector state, outside the timed observation | Passed | One actual service restart changed the systemd invocation and all four JVM process identities in the same boot. The native process and jstat rows matched the direct receipts. The first recovered CPU deltas were empty and all four subsequent deltas agreed with the independent same-lifetime calculations. |
| T3 | 2026-11-30T19:40:26.751520+00:00 | Same shortened chain after T2, actual normal finish and copied native inputs | Incomplete | The observation ran 7200.694358 monotonic seconds and stopped the appliance with status 0. All 26 metrics-bearing samples paired to exactly one completed wire exchange. TShark recorded 10941 packets and zero drops. At a 1 ms margin there were zero qualifying live overlaps. Native and independent collector-window ambiguity totals were both zero. The native scheduler verdict was Passed. The native observation and aggregate verdicts were Failed on `health_completion` and `health_coverage` from the initial sample. |
| T4 | 2026-11-30T19:42:34.870952+00:00 | Separate verified copies of the actual T1–T3 inputs and retained regression results | Passed | T1 and T2 reproduced their result records. The independent ambiguity total matched the shipped aggregate evaluator. The retained positive, counter-negative, busy-time-negative and overlap-source mutation results agreed with the measured rules. T3's absent live overlap and native Failed outcomes remain recorded. |
| T3 | 2026-12-01T19:50:10.176843+00:00 | Fresh dedicated Rocky Linux 8.10, systemd 239, shortened chain, 903-PV fixture with the approved deadband adjustment | Incomplete | All three one-shot sampler runs and post-response receipts completed successfully. The programmed sampler offsets from the planned pass times were 2.240000, 2.485465 and 3.098999 s. In slots 1 and 2, passes ended 228.096 and 601.906 ms after the HTTP response, respectively. In slot 3, the pass ended 553.205 ms before the request. The three captures received 224 packets with zero drops. No pass ended inside a complete HTTP exchange at the 1 ms margin. The 7200-second observation remained unopened. |
| T3 | 2026-12-02T00:05:56.696695+00:00 | Fresh dedicated Rocky Linux 8.10, systemd 239, shortened chain and the approved 903-PV fixture | Passed | Native observation ran 7200.000316 monotonic seconds and the appliance stopped with status 0. All 26 full samples paired with complete HTTP replies. Capture recorded 68080 packets with 0 drops and 11 live overlaps at the 1 ms margin. The 26 scheduled passes were all recorded. Native terminal, scheduler and copied-input aggregate passed. Both native and independent counts were 14 collector-window ambiguities, and the independent metric comparison found no discrepancies. |

The final T3 evidence is `work/m6-t3-final-20261201T212244Z/`. The fourth
rehearsal qualified the runtime sampler. Its pass ended
13.134 ms after the native request and
10.767 ms before the response. The verified
archive preserves the rehearsal receipts, runtime configuration, native
terminal files and HTTP metadata. `archive.sha256` identifies that archive.
`result.json` lists the qualifying overlaps and the independent outcome.
`replay/native-aggregate.json`, `replay/aggregate-command.json` and
`replay/frozen-members.json` preserve the aggregate outcome, its actual
command receipt and the verified replay membership.

The private evidence root is `work/m6-fresh-20261127/results-20261130/`.
`archive.sha256` identifies the verified VM archive. `replay/` contains
the frozen member hashes, the real aggregate command receipt and the four
result files. The first preparation attempt's `timedatectl` refusal is
retained in the archive. It occurred before the observation opened.

The separate retest evidence is `work/m6-t3-retest-20261201T192021Z/`.
`archive.sha256` identifies the verified VM archive.
`frozen/m6-t3-retest/rehearsal-1/` through `rehearsal-3/` contain the
timer configuration, completed request intervals, pass timestamps and
post-response collector receipts. `rehearsal-terminal-state.txt` records
the absent observation manifest and inactive sampler and capture.

###### Progress Signal Rehearsal

At 2026-12-01T20:15:09.218366+00:00, a separate diagnostic on the retained
Rocky Linux 8.10 guest measured one regular transition-0 pass with the
same 903-PV fixture. The pass ran for 122.026 ms. The probe issued
50 sequential management metrics requests and received a complete
response for each. All responses reported no current transition-0 pass.
The configured initial interval was 160 ms. Observed gaps between request
frames ranged from 156.118 to 164.436 ms. The interval never switched to
the faster rate for an active pass.

One standalone request started 7.475 ms before the recorded `endedAt` and
the response ended 10.235 ms after it. The capture reported zero drops,
and the post-response application-file receipt confirmed the same ETL
invocation. The lead time of any progress response remains unmeasured.
This diagnostic used standalone metrics requests. The T3 criterion
requires a paired full-sampler request within the timed observation.

The private evidence is `work/m6-t3-progress-20261201T201138Z/`.
`result.json` records the request and pass boundaries and `archive.sha256`
identifies the verified archive.

###### Serial Metrics Rehearsal

At 2026-12-01T20:30:01.895618+00:00, the retained guest ran a short serial
metrics probe after confirming 903 connected and archiving PVs. A passive
regular pass in the same boot and ETL invocation ran for
93.798 ms. Its start time defined the polling window at the next
regular firing. The measured pass ran for 413.159 ms.

All 30 requests paired with complete HTTP responses. Observed request
spacing was 9.455 to 77.263 ms, and the capture recorded zero drops.
17 progress responses arrived before the same invocation's
recorded `endedAt`, with 16.116 to 378.719 ms remaining. The first
reported 75 of 903 jobs. The latest usable response reported
736 of 903. One standalone exchange bracketed the pass end.

The earlier three rehearsals took 968.519 to 1276.955 ms from sampler
service start to its actual HTTP request. The progress response arrived
too late to trigger a sampler start at those measured delays. Timing a
request from a sampler that is already running remained to be verified at
that checkpoint.
The lead measurements cover one instrumented pass. The passive and
instrumented durations alone do not establish the effect of polling.

The private evidence is `work/m6-t3-progress-cadence-20261201T201927Z/`.
`result.json` records the baseline, wire boundaries, and measured progress
lead. `archive.sha256` identifies the verified archive.

###### Full Collector Timing Rehearsal

At 2026-12-01T21:15:10.922285+00:00, the retained guest ran one full sample
with 903 connected and archiving PVs. A process-local timing hook paused
entry to the native metrics request in a byte-identical copy of the
installed collector bundle. The full sample used the real collector
entry point and produced its native raw metrics and sample records.

The request resumed when progress reached 712 of 903 jobs on probe
22. This response arrived 0.945 ms after `endedAt`. The native
request left 0.298 ms after release and 1.435 ms after the pass
ended. Its HTTP exchange lasted 12.722 ms and had no qualifying overlap.
The preceding progress response reported 674 jobs with
22.654 ms remaining. The capture recorded zero drops, and the
post-response application-file receipt bound the pass to the same ETL
invocation.

The full and journal-only collectors both returned status 1. The
isolated output root lacked a current-boot kernel journal boundary,
leaving the default midnight query without retained current-boot
records. The full collector also reported a missing management JVM JFR
checkpoint. The isolated root had no JVM checkpoint directory. At that
checkpoint, a clean full-sampler rehearsal and the timed T3 observation
remained open. The later T3 Final Execution result is recorded above.

The private evidence is `work/m6-t3-full-sample-gate-20261201T210607Z/`.
`result.json` records the request boundaries and collector findings.
`archive.sha256` identifies the verified archive.

##### Closure Evidence

All four M6 verification labels have Passed evidence. The timed T3
observation established the required full-sample live overlap and
independent reconciliation. The verification record landed in
`d700aafc7080ec4400af6f60c26152cc60832118`. M7 / T2–T3 verified the final
published body and closed/completed state of #54 at 2026-12-03T02:00:30Z.
M7 Closure Evidence records the shared final body hash and native readback.

#### M7 - Reconcile ETL tooling evidence and close the consolidated issue

Origin: 6bf1b9d / M7
Identity History: none
GitHub Issue: #54, https://github.com/jeonghanlee/ansible-provision/issues/54
Status: Complete

##### Summary

Maintain one completion account for the consolidated ETL tooling issue.
Collection, evaluation and group coordination use the same child evidence.
This deliverable reconciles each issue requirement with that evidence and
verifies publication and final closure.

##### Scope

The existing #54 criterion set, its verification/retirement decisions, remaining
M4/M5/M6 results and final issue state. This includes resolving residual
interruption, timeout and worker-failure prose against the accepted completed
independence criteria before any additional execution is selected.
Final disposition of the bounded lifecycle and six-case independence results
also belongs here. Their retained technical results do not establish closure
of an unselected full draft; the reset itself supplies no such closure.

Out of scope: duplicate execution of child checks and unavailable historical input reconstruction.

##### Completion Criteria

- [x] Every #54 condition has identified actual evidence, an explicit remaining claim or a dated retirement.
- [x] Completed independence, fault, lifecycle, reporting and preservation results are accounted for at their actual scope.
- [x] M4, M5 and M6 completion/disposition agrees with their evidence and the corresponding issue criteria.
- [x] Source identity, unsuccessful original outcomes and accepted product results remain traceable.
- [x] Published issue content matches the canonical results and its final closed state is read back.

##### Dependencies And Decisions

- The planning order is M4, M6, M5, then M7 finalization. M4 already has its technical evidence. M6 and M5 each require their own live evidence or an explicit disposition. The shared issue readback is the final closure evidence for all four rows.
- Evidence accounting and preparation of the issue body can proceed as each technical result is available. Final publication and closure depend on resolving the remaining technical conditions and confirming any required repository changes on upstream.
- D1 consolidates the repeated collection/evaluation/group tracking under this deliverable.
- D4 governs bounded completion. D5 records retirement of unavailable-original requirements. D6 resolves the source #46 wording and evidence boundary.
- Git and GitHub mutations use their separately delegated operations.

##### Implementation Plan

Plan Status: accepted
Plan Acceptance: 2026-12-02 for evidence accounting and preparation of the complete issue body under the plan below.
Implementation Authorization: 2026-12-02 for local evidence reconciliation and issue-body preparation; 2026-12-03 UTC for the reviewed #54 body publication, closure and final readback. Repository operations retain their separate authority.
Superseded Plan Artifacts: repeated collection-parent, evaluation-parent and group accounting lists.

The 2026-10-24 evidence-first acceptance and 2026-11-26 authorization for
evidence accounting cover the comparisons already recorded below.

1. Start from the latest live #54 body, the hashed reporting draft below and the 81-criterion account. Record each original condition once with its evidence, explicit remaining claim or dated disposition. Use D6 and M4 / T1–T3 for source #46. Publishable scope also includes the source #34 capture/restoration criterion and the three reporting criteria. Retain exact original failed outcomes and the nine D5 retirements.
2. Use the five checked source #43 independence criteria and six-case result for the stale default-case statements. Reconcile any interruption, worker-failure or timeout prose against the exact bounded source #40 and journal lifecycle results. Preserve the unselected scope of the historical full lifecycle draft and bring any separately accepted requirement to the owner for disposition before authorizing further runtime work.
3. Account for M6 / T1–T4 under source #48 and the overlapping source #34/#35 conditions. Resolve M5's deferral and apply the T1/T2 results or the dated disposition to source #47 and the dependencies under #34/#35. Use the child evidence once and reference it from each corresponding condition. Verify the consolidated preservation and technical conditions independently of GitHub state.
4. Prepare the full issue body under the GitHub issue procedure. Compare all 81 criterion identities and checkbox/retirement states, the original body and the new evidence. Apply the D6 wording change to source #46, retain the original text in prior evidence, and update every summary that still describes a verified case as unexecuted. Check that the title, labels, assignee and GitHub milestone match the live record. Keep raw logs and local evidence paths in their retained local records.
5. Confirm repository landing and the actual evidence or dated disposition for every technical condition. The prepared body retains 71 verified conditions, nine retirements and one pending consolidated close-precondition check until these conditions are confirmed. Prepare `work/issue-54-close-ready-body.md` separately, checking the last consolidated condition, updating the totals to 72 verified, nine retired and zero pending, and recording the actual landing evidence in Closure Evidence. The checked condition establishes eligibility to close. The issue state is established by native readback. Under separate issue authority, publish this close-ready body and compare its exact bytes/hash and metadata with the saved version.
6. After the close-ready body matches, close #54 under the separately authorized operation and read its actual state, state reason and closure time. In the same closing operation, update the body Closure Evidence with that observed closure and the verification commit. Preserve the close-ready body and save the final body separately as `work/issue-54-closed-body.md`. Publish the final body, read it back again, and require exact final bytes/hash, 72 verified conditions, nine unchanged retirements, zero pending conditions and the observed closed state. Record this final body identity for T2 and the final state readback for T3.
7. Record the final body hash, actual closure metadata and repository landing evidence in M4–M7 Closure Evidence. Update the applicable milestone statuses and tally when those completion conditions are met, then publish that canonical closure record through the separately authorized repository operations.

##### Test Plan

| Label | Layer | Method | Environment | Expected Result |
| --- | --- | --- | --- | --- |
| T1 | Evidence accounting | Compare the latest live body and retained draft with M4–M6 evidence and dated decisions. Reconcile each original condition and the repeated parent conditions. | Current and historical records, original runtime receipts and GitHub read-only data | Every criterion has one explained state and an evidence locator. Original findings, source identities and the approved wording change remain traceable. |
| T2 | Publication | Verify the published close-ready body against its saved bytes/hash and metadata. After closure facts are recorded in the final body, publish and read that body back again, comparing its final bytes/hash, all criterion states and metadata. | GitHub readback | The final published body matches its saved identity, contains 72 verified conditions and nine unchanged retirements, and has zero pending conditions. |
| T3 | Closure | Read the actual issue state, state reason and closure time after closing and again after the final body update. Record the final body identity and shared state readback in the linked details. | GitHub readback | The final body records the observed closure and verification commit. Issue state is closed and its published conditions match the approved disposition, with each applicable milestone's landing and closure evidence available. |

##### Verification Results

| Label | Observed At | Environment | Result | Evidence |
| --- | --- | --- | --- | --- |
| T1 | 2026-11-27T07:02:34Z | GitHub body, retained draft, canonical History and native receipts | Partial | The draft changes exactly three checklist states and preserves all 81 criterion texts. The retained M4 results also satisfy the source #34 capture and restoration criterion. The evidence accounts for 61 verified, nine retired and 11 still open conditions, including parent criteria. Final scope and closure checks are pending. |
| T1 | 2026-12-02T21:45:14.822515+00:00 | Current GitHub body, the checksum-verified earlier reporting draft, canonical decisions and original M4–M6 evidence | Passed for evidence accounting | All 81 identities are accounted for. The prepared body has 71 verified, nine unchanged D5 retirements and one publication/closure condition pending. Fourteen checkbox states change. D6 changes source #46 criterion 2 wording; the other 80 criterion texts remain identical. Fresh hash checks verified all 572 M4 archive members, 344 M5 frozen members and 1,644 M6 observation plus 43 tool members. The report SHA-256 matches its recorded verification. The five original stopped-collector results retain intact status 0 and four expected status-1 refusals. Original Failed/Incomplete measurement and rehearsal results remain recorded. |
| T2 | 2026-11-27T07:03:24Z | GitHub REST issue readback | Prior publication confirmed | #54 is open with `enhancement`, milestone `Backlog`, assignee `jeonghanlee` and update time 2026-11-26T23:29:05Z. The body has 57 verified, nine retired and 15 unchecked conditions. SHA256 `2ce80e0156f154ee92c2e42497c2429f4177b2bfe35a491cbd608f4082198d8c` matches the prior readback. Recheck `repos/jeonghanlee/ansible-provision/issues/54` via `gh api`. |
| T2 | 2026-12-02T21:41:20.163453058+00:00 | GitHub REST issue readback | Pending publication; live state rechecked | The current body and metadata match the prior publication. The new prepared body awaits publication and exact body/metadata readback. |
| T2 | 2026-12-03T02:00:30Z | Authenticated GitHub CLI and native REST readback | Passed | The close-ready body matched its saved bytes before closure. The final published body matched `work/issue-54-closed-body.md` exactly, SHA-256 `1d706b3a08f9eb797fe9fe28170071be734a10eb65b99534a3431c8a551b7454`. All 81 condition identities, 72 verified conditions, nine unchanged retirements, zero pending conditions and unchanged metadata were confirmed. |
| T3 | 2026-12-03T02:00:30Z | Native GitHub REST readback after closure and final body update | Passed | #54 is closed with state reason completed and closure time 2026-12-03T01:59:03Z. Final update time is 2026-12-03T02:00:11Z. The final body records the observed closure and verification commit `d700aafc7080ec4400af6f60c26152cc60832118`. The final native response is `work/issue-54-final-readback.json`. |

The earlier reporting draft is `work/issue-54-reporting-body.md` (SHA256
`8038c6af56e4d819dbdb6c9f990ab8fb94759e03bb05f25b6860bf93f35794cd`). It
accounts for 60 verified criteria. The three verified criteria awaiting
publication at that checkpoint were the numerical reporting criterion from source issue #35 and
criteria 1 and 2 from source issue #48. The prior-state document in History
records the available measurements and the D5 exclusions under `Reconcile
retained ETL measurements and process identities`. The older report and
later recorded retrieval bounds are identified in M6.

Source #34's final/post-stop capture, identity, repeat refusal and restoration
criterion is included in the final publication. M4 / T1 and T2 cover the capture and
five stopped-collector calls. The five retained case input, result and
restoration records match the manifest hashes. The original log SHA256,
device and inode match the restoration record in each case. M4 / T3 supplies
the repeat refusal and replay. D6 resolves source #46's combined refusal
criterion using the recorded refusal outcomes from M4 / T2. These results
accounted for five verified conditions awaiting publication before M5 and M6
completed their remaining live checks.

Source #43 already has all five independence criteria checked in both the live
body and the draft. The six normal-finish cases and seven exact replay artifacts
per case are recorded in `61115ff` and the committed prior-state record. Actual
default-case results are in
`work/m38-default-20261116/absent/verification-case.json`,
`work/m38-t56-fresh-20261119/failing/recipient/result.json` and
`work/m38-t6-20261123/changed/recipient/result.json`.
Normal-finish and independent-recipient results retain the original native
Incomplete outcome for the default/failing case. The earlier prose about default
normal-finish cases was stale. Interruption, worker failure and timeout appeared
in the prior summary prose. Source #40's verified terminal
cases cover the recorded evaluator interruption, exception and concurrent
requests. Any broader lifecycle claim needs an explicit scope disposition
before it can justify another runtime check.

The journal normal-stop, later direct read, repeated request and command-error
criteria have recorded passing bounded results in commits `b8d70e8` and
`9277cb0`, with issue accounting in
`work/m47-retirement-20261110/publication.json`.
Completed scope and optional/unexecuted coverage are retained in History.

The 2026-12-02 account supported 71 verified conditions and the nine unchanged
D5 retirements, with one consolidated close-precondition check pending.
At that checkpoint, the live issue had 57 verified, nine retired and 15 open
states. The following fourteen state changes supported the prepared
body; criterion numbers include every original condition in its source section.

| Original Condition | Evidence And Accepted Boundary |
| --- | --- |
| Source #34, criterion 9 | M4 / T1–T3 establish final/post-stop capture, identity, refusal and exact restoration. |
| Source #34, criterion 10 | M5 / T1–T2 supply actual deletion collection; M6 / T3 supplies actual full-sample request/pass overlap and independent reconciliation. |
| Source #35, criterion 8 | The retained report reconciles eight component/lifetime groups. D5 preserves unavailable historical populations, bounds and complete OOM coverage as unknown. Later actual query bounds are retained. |
| Source #35, criterion 9 | M5 / T1–T2 and M6 / T1–T4 supply the required real shrink, accumulation, restart and overlap regressions. |
| Source #35, criterion 13 | Applicable evaluator/reporting checks are accounted for, with original full-day recipient requirements retained under the dated D5 retirement. |
| Source #46, criterion 2 | D6 and M4 / T2 establish changed invocation, wrong PID, loss of receipt-backed bytes and an incomplete trailing record, with four intended native refusals. |
| Source #47, criteria 1–3 | M5 establishes actual unlink overlap, surviving-byte and status agreement, exact restoration, actual permission-error refusal and frozen-result reader agreement. |
| Source #48, criteria 1–2 | Available component and retrieval evidence reconciles at its recorded scope. D5 keeps unavailable historical totals, bounds and complete OOM coverage unknown; later measurements retain actual bounds. |
| Source #48, criterion 5 | M6 / T1–T4 include accumulation, actual process restart, live full-sample overlap and retained-input reconciliation. |
| Consolidated criteria 1–2 | All source conditions have actual evidence or one of the nine existing dated retirements. Recorded preservation checks, accepted product results and unsuccessful native outcomes remain traceable. |

The complete per-condition comparison is
`work/m7-reconcile-20261202-u2Fy0B/criteria-account.json`.
`evidence-integrity.json` records the fresh membership/hash checks and all five
native stopped-collector results. That checkpoint's issue response, read time,
metadata and body identity are retained in that private directory.
The original reporting draft still matches its recorded SHA-256 and changes
exactly three original checkbox states, for source #35 criterion 8 and source
#48 criteria 1 and 2.

The earlier prepared public body is `work/issue-54-final-body-20261202.md`, SHA-256
`1f327d71b82897d8b1827e3b58c428562cbdfc902a42a9206f2182fe6e3d51ff`.
It contains the complete original condition set and the scoped D6 wording
change. Stale default-case and measurement statements are updated to their
actual completed results. The historical broader lifecycle matrix remains
unselected; completed source #40 terminal checks retain their bounded scope.
Title, label, GitHub milestone and assignee are retained from the live issue.
Steps 5 and 6 produced the separate close-ready and final body versions.
The final publication contains 72 verified conditions, the nine unchanged
D5 retirements and zero pending conditions. T2 and T3 record exact final
body comparison and the observed closed state.

##### Closure Evidence

The verification record landed on `origin/master` in
`d700aafc7080ec4400af6f60c26152cc60832118`. The successful fetch and changed-path
comparison at 2026-12-03T01:21:43Z found identical HEAD/upstream commit IDs and
the same Git blob `40d219815f932f9a6635b119671b942b13783c19` for this record.

The close-ready body was published and matched its saved bytes at
2026-12-03T01:58:50Z, SHA-256
`19f17a30b9d4185693f26943d59d0d3f33e2b5faf5aac4c1d069542026707391`.
Native GitHub readback confirmed #54 closed/completed at
2026-12-03T01:59:03Z. The final body then recorded that closure and the
verification commit. At 2026-12-03T02:00:30Z, the native response confirmed
the same closed state, unchanged title, label, milestone and assignee, and an
exact match to `work/issue-54-closed-body.md`, SHA-256
`1d706b3a08f9eb797fe9fe28170071be734a10eb65b99534a3431c8a551b7454`.
All 81 original condition identities remain accounted for, with 72 verified
conditions, nine unchanged D5 retirements and zero pending conditions.

The native responses and verification account are
`work/issue-54-close-ready-readback.json`,
`work/issue-54-initial-closure-readback.json`,
`work/issue-54-final-readback.json` and
`work/issue-54-closure-verification.json`. Recheck
`repos/jeonghanlee/ansible-provision/issues/54` through `gh api`.
M4–M7 are Complete on their recorded technical, repository landing and shared
issue evidence.

#### G1 - Deliver the Archiver middleware baseline

Origin: 6bf1b9d / G1
GitHub Issue: none
Status: Open

##### Summary

The cloud-provision owner supplies the operator/species definition, middleware
package baseline and provisionable verification environment used by M1.

Responsible party: cloud-provision owner.
Affected work: M1.

##### Completion Criteria

- The provider merges the declared system OpenJDK 21, shared Tomcat 9.0.121 and MariaDB baseline and makes its verification environment provisionable.
- Its integration/publication status is confirmed against M1's actual accepted contract.

##### Verification Results

Completed baseline delivery is not recorded in the retained evidence. Confirm
the provider's merge and verification-environment provisionability before
clearing G1. M1's original whole-assembly acceptance remains unverified in the
retained source record.

##### Closure Evidence

External baseline delivery remains Open.

#### G2 - Prepare and approve the existing server

Origin: 6bf1b9d / G2
GitHub Issue: none
Status: Open

##### Summary

The existing server's owner prepares the proxy environment, DNF and Maven
settings and approves appliance installation on that server.

Responsible party: existing-server configuration owner.
Affected work: M2.

##### Completion Criteria

- Required proxy configuration and Maven settings are present on the server.
- Installation approval is recorded with its date.

##### Verification Results

The retained record contains no completed server-preparation/approval condition.

##### Closure Evidence

Existing-server preparation and installation approval remain Open.

## Backlog

### Work

| Group | ID | Work unit | Type | Status | Ready | Deps | Done when / Evidence |
| --- | --- | --- | --- | --- | --- | --- | --- |

### Backlog Details

No unassigned work.

## History

| Reset Date | Prior State Commit |
| --- | --- |
| 2026-11-26 | 6bf1b9d11ed404dc6307f5a83acd4b4f263239c2 |
