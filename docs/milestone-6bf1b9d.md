# Work Register

## Scope

This document owns the remaining deliverables for ansible-provision on master.
Assigned work is in the Milestone section and unassigned work in the Backlog. Each detail states the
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

Next session entry point: draft the M8 plan in `docs/milestone-6bf1b9d.md`, starting with the component that sets the IOC save path. M1-M7 are Complete. M3's accepted release-selection/provenance scope has T1-T6, compatible-consumer G4 and implementation landings recorded below; original failures and the stated Python/source-activation/standalone-fixture limits remain preserved. Read the applicable completed detail before proposing further work. New implementation, verification or reopening requires the owner's direction. Formal review-session administration and any separately authorized Git publication follow their own closure records; they do not create another product task here.

Remaining work: 1 of 8 milestones. Status tally: 7 Complete, 1 Not started. All four external gates are Complete; G2 is retired under D9. Backlog holds M9 and M10, both Open, and M8 is Ready. M1, M2 and M4–M7 retain their completed evidence. M3's four completion criteria are satisfied by the recorded original T1-T6 results, G4 and immutable implementation landings. Original failed/incomplete observations, consumed exceptions, retained resources and explicit limitations remain part of the completed evidence; no additional functional execution is implied.

Accepted ETL scheduler, journal recording and buffer functionality remains
supported by its recorded evidence. The completed tooling work retains its
own completion criteria and evidence. Historical raw inputs that cannot be obtained retain
their recorded unknown or Incomplete outcomes.

## Milestone

### Work

| Group | ID | Work unit | Type | Status | Ready | Deps | Done when / Evidence |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Provisioning | M1 | Finish Archiver distribution and source-build acceptance | Milestone | Complete | No | G1, G3, D1, D8 | T1-T3, the corrected second-person pass and origin/master landing at 44c1272 are verified for both acquisition paths; [detail](#m1---finish-archiver-distribution-and-source-build-acceptance) |
| Provisioning | M2 | Complete SQLite installation on a dedicated VM | Milestone | Complete | No | D1, D9 | T1-T3, retained normal shutdown, the second-person pass and origin/master landing at 98af87b are verified; [detail](#m2---complete-sqlite-installation-on-a-dedicated-vm) |
| EPICS | M3 | Unify the EPICS-env release selector | Milestone | Complete | No | G4, D10, D11, D12, D13 | All four criteria satisfied: shared selector/provenance, T1-T6 Passed, G4/consumer and producer landings verified; r1 Failed1/then-Incomplete and limitations preserved; direct13+native1, two native attempts/six retained shut-off guests; [detail](#m3---unify-the-epics-env-release-selector) |
| Tools | M4 | Resolve final-record coverage after normal shutdown | Milestone | Complete | No | D1, D4, D6 | The declared final-record and identity checks have retained evidence and the shared issue closure is verified; [detail](#m4---resolve-final-record-coverage-after-normal-shutdown) |
| Tools | M5 | Verify collection during source-store deletion | Milestone | Complete | No | D4, D7 | Actual deletion overlaps collection, native sizes and status are preserved, and retained-output evaluation agrees; [detail](#m5---verify-collection-during-source-store-deletion) |
| Tools | M6 | Verify accumulation, restart and live measurement overlap | Milestone | Complete | No | D1, D4 | Remaining real measurement regressions have process-bound inputs, observed request intervals and native outcomes; [detail](#m6---verify-accumulation-restart-and-live-measurement-overlap) |
| Tools | M7 | Reconcile ETL tooling evidence and close the consolidated issue | Milestone | Complete | No | M4, M5, M6, D1, D4, D5, D6 | Every surviving #54 criterion has evidence or a dated disposition, published content agrees, and closure is verified; [detail](#m7---reconcile-etl-tooling-evidence-and-close-the-consolidated-issue) |
| Provisioning | M8 | Provide the default IOC autosave directory | Milestone | Not started | Yes | | An IOC server has /opt/epics-autosave as the default autosave location, and entries created by an IOC keep its group and permissions; [detail](#m8---provide-the-default-ioc-autosave-directory) |
| Gate | G1 | Confirm the delivered middleware baseline and fresh verification environment | External gate | Complete | No | | Merged baseline identities and fresh Rocky 8.10/Debian 13 guest provisionability, private inventories and actual requester preflight are verified; [detail](#g1---confirm-the-delivered-middleware-baseline-and-fresh-verification-environment) |
| Gate | G2 | Prepare and approve the existing server | External gate | Complete | No | D9 | Retired on 2026-12-03: the dedicated VM replaces the existing-server target; neither former condition is claimed verified; [detail](#g2---prepare-and-approve-the-existing-server) |
| Gate | G3 | Provide immutable Archiver distribution install inputs | External gate | Complete | No | D8 | The selected private native package has a verified archive identity, all four WAR hashes, source provenance and matching runtime installation contract; [detail](#g3---provide-immutable-archiver-distribution-install-inputs) |
| Gate | G4 | Provide compatible EPICS provenance consumers | External gate | Complete | No | D12 | Compatible consumer cd9da3fa945d24da1d9aa779956f8794bb64204c, matching five immutable blobs and actual local compatibility evidence independently checked before expanded producer activation; [detail](#g4---provide-compatible-epics-provenance-consumers) |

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
| D8 | Use the actual native Maven package from the accepted Debian source-build cell as private distribution input for M1. Pin its archive and four WAR hashes and the matching env/Maven commits. Public producer publication is not required for this private acceptance matrix and remains outside scope. | 2026-12-03 |
| D9 | Replace M2's existing-server target with one fresh dedicated Rocky Linux 8.10 VM and authorize its creation and real SQLite installation tests. Keep the source pins and functional acceptance criteria. Retire G2's existing-server proxy preparation and installation approval requirements; physical-server deployment is outside M2. Keep the VM running until testing and evidence handoff finish, then shut it down normally and retain all resources and evidence. | 2026-12-03 |
| D10 | Supersede D2's deferral of M3 and return it to Not started for detailed plan preparation. Keep the existing milestone identity, scope and completion criteria. Design selection, plan acceptance, test-budget acceptance and implementation authorization remain separate; no implementation or VM creation is authorized by this decision. | 2026-12-04 |
| D11 | Use epics_env_version as M3's canonical release input for both roles, retaining default 1.5.0. Keep epics_env_tag as a compatibility fallback when the canonical input is not explicitly supplied. Accept equal explicit values and reject conflicting values before provisioning. This selects the input policy only; the provenance format, shared-default mechanism, source reuse policy, test budget, full plan acceptance and implementation authorization remain unsettled. | 2026-12-04 |
| D12 | Select the coordinated scope for M3: develop the provenance and shared-selector changes together with cloud-provision rather than add an independent current-installation provenance format. The ansible-provision session owns this canonical contract and its producer changes; the cloud-provision session owns its consumer plan and files. Authorize joint planning and information exchange. Exact contract agreement, plan acceptance, test-budget acceptance and implementation authority remain separate; neither session may edit the other's files or grant the other's permissions. | 2026-12-04 |
| D13 | Approve the exact M3-joint-r2 contract agreed by both repositories, including Q4's standalone/reuse policy and Q5's revised verification budget, and direct both sides to proceed together. Required pre-implementation review and staged compatibility handoffs still apply. This does not nominate formal review roles, waive its session-entry procedure, authorize a superseding plan or grant Git/history/remote-write authority. Each repository's owner remains responsible for its own execution. | 2026-12-04 |

### Milestone Details

#### M1 - Finish Archiver distribution and source-build acceptance

Origin: 6bf1b9d / M1
Identity History: none
GitHub Issue: none
Status: Complete

##### Summary

Finish whole-assembly acceptance for the source-build and distribution-install
paths on Rocky Linux 8.10 and Debian 13. The shipped source-build entry is
`archiver_dev_uds`; `archiver_dev` is its deprecated alias. The `archiver`
distribution operator and species are implemented for the selected native
package; both paths passed installation and identical-input reapply on both
OS families. The corrected second-person pass has no outstanding findings,
and implementation and documentation landed in commit `44c1272` on
origin/master. The middleware
branches have landed on both master branches. G1 has delivered fresh
source-build verification guests. Both source cells passed. D8 selects their
real native Maven assembly as private input; G3 records its verified identity
and native installation contract.

##### Scope

System OpenJDK 21 with the distribution `JAVA_HOME`, shared Tomcat 9.0.121,
MariaDB over its Unix socket, four Archiver WARs, group `mid`, user `mid-srv`,
site overrides and idempotent reapply. The source-build and distribution
species retain the existing common, provenance, Python, EPICS, Java, Tomcat
and MariaDB operators in their declared order. The final operator is
`archiver_build` or `archiver`, respectively; they are alternatives on separate
clean guests.

The shipped source defaults are epicsarchiverap-env
`d09dca7a604840bc3f8dcd9edd7a7434fdf6992e` and epicsarchiverap-maven
`2fc12f01acc1d1d1d8604878a2004a0773d2b46a`. The latter's
`.mvn/wrapper/maven-wrapper.properties` selects Maven 3.9.16. Use the repository
`mvnw` and the producer's `clean package -DskipTests` path without installing
a separate Maven package. This is installation verification, not an application
unit-test result. Existing component and provider results retain their original
source identities and measured scope.

Out of scope: Phoebus, the combined middleware species, changes to the existing
server under M2, the TCP/SQLite variant matrix, new ETL observations, producer
artifact publication and site-specific values.

##### Completion Criteria

- [x] The distribution-install species installs the complete declared stack.
- [x] The source-build species meets the same stack and service contract.
- [x] Both species resolve through the normal Make and inventory entry points.
- [x] Version values use override keys with neutral public defaults; internal endpoints remain in site configuration.
- [x] Reapply with identical inputs is idempotent and required baseline delivery is complete.

##### Dependencies And Decisions

- G1 is Complete with observed master landing, fresh-guest provisionability and the source-build environment handoff below. G3 is Complete with D8's verified private native input. The current plan and private-input revision were accepted and explicitly authorized; the final verification and landing evidence below establish completion.
- The 2026-10-21 scope acceptance retained both acquisition paths and the two OS families. This revision updates the execution plan; its acceptance and implementation authorization are not inherited from that earlier plan.
- Source-build input preparation and verification do not require G3. Distribution implementation against an identified payload and its live acceptance do require G3. The whole milestone requires both paths.
- The resolved database-schema prerequisite and completed operator work remain retained evidence. Provider M11 T2/T3 at ansible-provision `b8823c1` are historical installation, reapply and bounded PV results; they are not new results for this revision.

Planning premises observed at 2026-12-03T02:47:01Z:

- The GitHub comparison `jeonghanlee/cloud-provision` `master...m11-middleware-operators` reports zero ahead and three behind. Master is `0a2e070e3695be7899fa851dd8cacd3157ea91dc`; the comparison merge base is `cbca6542f621c7075e41d5b05d9684e8e3ca5ada`.
- The comparison `jeonghanlee/ansible-provision` `master...m14-middleware-reconcile` reports zero ahead and 42 behind. Master is `80f5719e4d9caae37b04ee494177fb585b6b1942`; the comparison merge base is `230307e7e5fd73dd4efd1c9aaf2825e0afc123e7`.
- `roles/archiver_build/defaults/main.yml` selects the two source commits above. The actual wrapper properties at the Maven commit select the 3.9.16 distribution. `roles/java/defaults/main.yml` and `roles/tomcat/defaults/main.yml` retain system OpenJDK 21 and Tomcat 9.0.121.
- The provider's `docs/OPERATOR_MODEL.md` defines the `archiver` distribution species with MariaDB over a Unix socket and the separate `archiver-dev-uds` source-build species. Its produced-artifact contract assigns publication of the built WARs to aa-env. No exact Archiver distribution release or payload has been identified for this plan; G3 remains Open.

##### Implementation Plan

Plan Status: accepted
Plan Acceptance: 2026-12-03; the owner accepted the reviewed plan at 07:39:22Z and subsequently selected D8, explicitly requesting the private native-package revision and continuation.
Implementation Authorization: 2026-12-03; explicit implementation authority at 07:39:22Z was followed by the owner's instruction to change the plan to the private native package and proceed. G1 and G3 remain prerequisites for their respective live checks; git and GitHub mutations retain their separate authority.
Superseded Plan Artifacts: the earlier execution sequence, its Maven 3.9.9 statement, the unconfirmed master-landing assumption and the requirement for public producer publication before this private matrix. Historical Phoebus and combined-middleware requirements remain excluded.

1. Review this revision against the current provider model and the retained 2026-10-21 dual-path contract. Record acceptance separately from implementation authority. Freeze the selected full source commits and each path's private extra-vars before its execution. The current source-build defaults above supply its proposed baseline; any different source pair requires its own compatibility evidence and acceptance.
2. Complete G1 through the provider's normal fresh-guest creation, readiness and inventory flow. Identify image/version, source revision, guest UUID, resources, free disk and the one-host runtime inventory for every selected cell. The historical provider trial used 2 vCPU, 4 GiB RAM and 20 GiB disk per guest; confirm capacity and usable space before allocation. Keep allocation through completion and evidence handoff. Preserve existing guests and their evidence.
3. Use `playbooks/species/archiver_dev_uds.yml` for the source-build path, through `archiver_dev_uds.rocky8` and `archiver_dev_uds.debian13` with the actual runtime inventory and one-host `ANSIBLE_LIMIT`. Run the applicable T1 checks and T2 on fresh guests after plan acceptance, execution authority and G1. Reuse unchanged standalone component evidence at its recorded scope. G3 does not delay these independent source-build cells.
4. Complete G3 with D8's actual native Maven assembly, `aa-20261203-2fc12f01.tar.gz`, SHA-256 `18db4631564d0582b0d73e90f0a21101b076a2bd6b8dfe5bd23563a852b58502`. Preserve the private archive, its four WAR hashes and the source refs in Scope. Use the pinned env's native configuration, storage, schema, install and service Make targets, overriding its WAR directory and original SQL path to the extracted package. Its `src_version` target requires the pinned Maven checkout for Git metadata; obtaining that checkout does not compile the application. Never run `build.mvn`, `mvnw` or another application build in the distribution consumer. Keep artifact transport locators, credentials and deployment identifiers private. Public producer publication remains outside scope.
5. Implement the distribution path in `roles/archiver/defaults/main.yml`, `roles/archiver/tasks/main.yml`, its native `files/archiver-install.bash` consumer, `playbooks/operators/archiver.yml` and `playbooks/species/archiver.yml`. Register `archiver` in `configure/RELEASE` and its group in `inventory/lab.ini`, and update the README operator/species contract. Reuse common, provenance, Python, EPICS, Java, Tomcat and `mariadb_uds`; consume the identified producer payload through its declared installation contract. Public defaults and override names must match that accepted contract. Define missing or inconsistent artifact refusal and same-input reapply behavior before the live trial.
6. Run T1 for the new distribution files, then T3 through `archiver.rocky8` and `archiver.debian13` on separate clean guests after G1/G3. The intended live matrix is two OS families times two acquisition paths, with one initial apply and one identical-input reapply per cell. Run the cells sequentially unless provider capacity explicitly supports overlap. Preserve unsuccessful and incomplete attempts.
7. Capture the real Make/Ansible commands and native outputs using the shipped `tests/archiver-install/capture-command.py` where applicable. The adjacent `target-check.py` has a SQLite/general-server contract and does not establish this MariaDB matrix. For each cell retain source/artifact identities, package and runtime versions, database/service observations and before/after installation inventories. Compare actual installed state and service lifetimes, not only Ansible changed counts. Report any missing claim before selecting another run.
8. Record T1–T3 results and closure evidence in this detail. Confirm all five completion criteria and the actual G1/G3 dispositions before completion. Repository commits, pushes and any external tracker updates retain their separate authority.

##### Test Plan

| Label | Layer | Method | Environment | Expected Result |
| --- | --- | --- | --- | --- |
| T1 | Structure and inputs | For each available path, inspect its actual operator imports, RELEASE registration and inventory group; run Ansible syntax checks and resolve its normal Make entries without applying them. Verify the selected source refs and wrapper properties or the actual distribution manifest and WAR identities. Add distribution-file checks when that path exists. | Control host, shipped files and real producer inputs | The path selects exactly one acquisition operator and `mariadb_uds`, all required imports and targets resolve, and every input has its actual identity. Source-build selection remains `archiver_dev_uds`; missing distribution inputs remain unverified. |
| T2 | Source-build installation and reapply | Apply `archiver_dev_uds` through the actual Make/Ansible path on each fresh OS guest, inspect the full stack and reapply the identical frozen inputs. Capture before/after native installation and service state. | One fresh Rocky 8.10 guest and one fresh Debian 13 guest after G1 and execution authorization | Repository `mvnw` reports Maven 3.9.16 at the frozen default source pair and builds the four WARs. OpenJDK 21, shared Tomcat 9.0.121, all four JVMs under `mid-srv`, a ready management API and the four required MariaDB tables over the Unix socket are present. Reapply returns 0 with `ARCHIVER_BUILD_SKIPPED`, unchanged WAR/deployed-file hashes, sentinel/config stamp and JVM/service lifetimes, with readiness preserved. |
| T3 | Distribution installation and reapply | Apply `archiver` through its actual Make/Ansible path on each fresh OS guest using the real private native package selected under D8 and identified by G3, inspect the same stack and reapply identical inputs. | Separate fresh Rocky 8.10 and Debian 13 guests after G1/G3 and execution authorization | All four consumed WARs match the selected package identities and their deployed regular files agree with the native expansion; the path consumes the distribution without compiling the application. The same Java, Tomcat, account, MariaDB and readiness contract as T2 holds. Reapply returns 0 without artifact replacement, configuration drift, password regeneration or an appliance restart. Complete native receipts and before/after identities establish the result; credentials and credential-derived hashes remain inside each guest. |

T3 retains one completed initial installation and one identical-input reapply
per OS, preserving unsuccessful attempts and the changed-source identity for
each correction. Native
inspection covers runtime versions and source/artifact identities, four JVMs
and systemd lifetimes, the management response, the socket-only database and
four named tables, and all selected installation files. A separate native
expansion of the actual package supplies the expected webapp bytes. Preserve
the selected `webapps`, `conf`, `bin`, `log4j` and five root configuration/launcher
files on each guest and compare their complete member lists, bytes and
inode/time/ownership metadata before and after reapply. Compare the password
and credential-bearing configuration only inside the guest and retain the
native comparison verdict; export neither their bytes nor hashes. Password
bytes, inode, size, mtime, mode and ownership must be unchanged. Retain its
ctime observation separately: the existing MariaDB role enforces chmod/chown
on each apply, so that field does not establish password regeneration. Keep live
receipts and replayable non-secret observations separately from those private
guest snapshots. Logging/storage performance and application unit tests are
outside this installation contract.

##### Verification Results

| Label | Observed At | Environment | Result | Evidence |
| --- | --- | --- | --- | --- |
| T1 | 2026-12-03T09:07:33.274233Z | Controller and actual one-host source/distribution inventories for both OS families | Passed | Both paths' imports, normal Make entries and actual one-host inventory guards resolve. The source path's pinned wrapper selects Maven 3.9.16. Ansible syntax, Bash syntax and plain ShellCheck returned 0 for the corrected distribution files; their current hashes are in `controller/distribution-make-context-validation/`. Earlier source snapshots remain retained. Archive and all four internal WAR identities were measured from the native package. Both distribution Make guards and actual `--list-hosts` preflights returned 0 and selected exactly one assigned guest for each of the eight operators. Native records are under `work/m1-install-20261203/`; input paths and deployment identifiers remain private. |
| T2 | 2026-12-03T08:27:55.216290Z | Separate fresh Rocky 8.10 and Debian 13.7 source-build guests | Passed | Both actual Make/Ansible initial applies and identical-input reapplies returned 0. Each reapply reported changed=0 and the actual ARCHIVER_BUILD_SKIPPED marker. Native inspection and frozen-copy comparisons confirmed the stack, readiness, MariaDB socket/schema, four WARs, 3,600 selected deployed files per guest, sentinel/config stamp and JVM/service lifetimes. Comparisons are within each guest; no cross-OS byte identity is claimed. Native receipts and streams are under `work/m1-install-20261203/{rocky8,debian13}/`. Historical provider M11 results retain their original refs. |
| T3 | 2026-12-03T08:57:12.509341Z | First actual Rocky distribution apply from the clean guest | Failed | Native Make status 2, `ok=33 changed=14 failed=1 unreachable=0`. The worker exited 203/EXEC because the atomically moved executable retained `var_lib_t`; the actual SELinux AVC denied execution under Enforcing. The application was not installed. Original receipt/streams, `exec-diagnostic/` and `context-fixture/` are retained under `distribution-rocky8/`. The role now restores native contexts after both executable and configuration moves. |
| T3 | 2026-12-03T08:59:43.230807Z | Corrected-context Rocky completion apply, same frozen inputs | Failed | Native Make status 2, `ok=32 changed=1 failed=1 unreachable=0`. Native inspection verified `bin_t`/`etc_t`, SELinux Enforcing, Java 21 and shared Tomcat 9.0.121. The worker's precondition incorrectly required a nonexistent Tomcat `skel` directory, so it stopped before application installation. `completion-apply/` and `prerequisite-diagnostic/` retain the actual result. The precondition now checks the real Tomcat role's executable and library files. |
| T3 | 2026-12-03T09:05:23.382423Z | Rocky completion apply after the executable/prerequisite corrections | Failed | Native Make status 2, `ok=32 changed=1 failed=1 unreachable=0`. Package verification and both pinned checkouts completed. The consumer's `make -C` propagated directory banners into the producer SQL helper's path query, so the schema load failed. `completion-apply-prerequisite/` retains the real outcome. The consumer now invokes native Make from the checkout directory, matching the shipped source-build path. |
| T3 | 2026-12-03T09:13:58.553889Z | Rocky original before/after filesystem comparison | Incomplete | The original comparison returned native status 2 because it required an unchanged password-file ctime. Actual metadata diff shows that sole difference; the MariaDB role's unconditional chmod/chown accounts for it. All preceding native file-byte comparisons completed, and a separate VM-local password cmp returned 0. Original metadata, failed comparison and diagnostic receipts remain unchanged. The corrected judgment uses verified copies of the original metadata and preserves every other field. No production apply was repeated for this tool correction. |
| T3 | 2026-12-03T09:19:50.750747Z | Rocky 8.10 distribution cell, same frozen native input | Passed | Corrected complete Make apply returned 0 at 09:08:38.561798Z (`ok=33 changed=1 failed=0 unreachable=0`); identical-command reapply returned 0 at 09:13:03.329969Z (`ok=32 changed=0 failed=0 unreachable=0`) with ARCHIVER_INSTALL_SKIPPED. Actual archive/WAR hashes, source refs, Java/Tomcat, four JVMs, API, socket/schema and file-byte/identity checks passed. Fresh comparison of frozen copies returned 0. Worker journal and credential-bearing snapshots remain root-only on the retained guest. Three original unsuccessful installation attempts remain Failed. |
| T3 | 2026-12-03T09:40:32.678108Z | Separate fresh Debian 13.7 distribution guest, same frozen native input | Passed | Initial `archiver.debian13` Make apply returned 0 at 09:32:37.624425Z (`ok=32 changed=11 failed=0 unreachable=0`); identical-command reapply returned 0 at 09:39:24.525444Z (`ok=30 changed=0 failed=0 unreachable=0`) with ARCHIVER_INSTALL_SKIPPED. Actual archive/WAR hashes, source refs, Java/Tomcat, four JVMs, API, socket/schema and file-byte/identity checks passed. Fresh comparison of verified frozen copies returned 0. Worker journal and credential-bearing snapshots remain root-only on the retained guest; its verified normal shutdown is recorded below. |

Rocky T2 evidence, completed at 2026-12-03T08:10:45.184135Z:

- Initial apply completed at 2026-12-03T08:02:24.218485Z with native status 0, `ok=33 changed=14 failed=0 unreachable=0`. Reapply completed at 2026-12-03T08:07:07.659270Z with native status 0, `ok=31 changed=0 failed=0 unreachable=0` and the actual `ARCHIVER_BUILD_SKIPPED` marker. The same Make target, runtime inventory and deployment variables were used; only output verbosity increased to retain the marker.
- The deployed env/Maven source refs match Scope. Native build output records the repository `mvnw`, Maven 3.9.16, `clean package -DskipTests`, skipped tests and `BUILD SUCCESS`. Runtime inspection confirms OpenJDK 21.0.13.1, Tomcat 9.0.121 and four JVMs under `mid-srv`.
- Actual management responses before/after reapply identify `appliance0` and provide the application version. Application-account queries use the MariaDB Unix socket, report `skip_networking=1` and return all four required tables. Native listener observations show no TCP 3306 listener.
- All four built WAR identities and all 3,600 selected deployed-file hashes are unchanged. The selected files include every regular file under each component's `webapps`, `conf`, `bin` and `log4j` directories plus the five root launcher/configuration files. Sentinel/config-stamp content and inode/size/time/ownership metadata are unchanged, as are boot ID, four JVM PIDs/start times and main-service identity/start times.
- Original receipts, streams and frozen file/hash manifests are retained under `work/m1-install-20261203/rocky8/`. Native comparison returned 0. A fresh comparison using separate copies whose membership and bytes were verified against the frozen originals also returned 0; original records remained unchanged. The provider's native shutdown verification at 2026-12-03T08:13:16.422692Z confirms `shut off` with definition, disk, seed, reservation, creation record and evidence retained. This BIOS guest has no NVRAM. The verified requester record and shutdown receipt are preserved under the private `inputs/rocky8-shutdown-*` paths.

Debian T2 evidence, completed at 2026-12-03T08:27:55.216290Z:

- Initial apply completed at 2026-12-03T08:23:59.950749Z with native status 0, `ok=31 changed=11 failed=0 unreachable=0`. Identical-input reapply completed at 2026-12-03T08:26:10.940147Z with native status 0, `ok=29 changed=0 failed=0 unreachable=0` and `ARCHIVER_BUILD_SKIPPED`.
- Native evidence confirms the frozen source pair, Maven 3.9.16, skipped application tests, successful native build, OpenJDK 21.0.13.1, Tomcat 9.0.121 and four `mid-srv` JVMs. The management response identifies `appliance0`; the application account uses `/run/mysqld/mysqld.sock`, `skip_networking=1` and all four required tables, with no TCP 3306 listener.
- The frozen-copy comparison returned 0 after verifying complete member lists and hashes. Four WARs, 3,600 selected deployed regular files, sentinel/stamp content and metadata, boot ID and JVM/service identities are unchanged. Original receipts and copied inputs remained identical after comparison. This was one completed evaluation, not a second installation trial.
- The native assembly package was transferred to the controller's private inputs without rebuilding. Its archive SHA-256 and four internal WAR hashes agree with the original build outputs. The provider's native shutdown verification at 2026-12-03T08:36:58.294470Z confirms shut off and retained definition, disk, seed, reservation, creation record and evidence. The NVRAM definition path is retained; filesystem access prevented independent NVRAM-file metadata verification. The actual verification and requester record are preserved under private `inputs/debian13-shutdown-*` paths.

Rocky T3's native observations and original unsuccessful attempts are retained
under `work/m1-install-20261203/distribution-rocky8/`. Its separate frozen
copies, complete member/hash checks, comparison command and native status 0
are under `work/m1-install-20261203/distribution-rocky8-evaluation/`.
Full credential-bearing file snapshots and the worker journal remain under
`/var/lib/ansible-provision/archiver/m1-acceptance` on its retained disk; they
were not exported. The provider's actual shutdown verification at
2026-12-03T09:22:12.179700Z confirms shut off, matching UUID and retained
definition, disk identity, seed, reservation, creation record and evidence.
This BIOS guest has no NVRAM. Disk retention was checked without rereading or
rehashing its root-only snapshots. The native closure and requester records
are preserved in the private `inputs/distribution-rocky8-shutdown-*` files.

Debian T3 evidence, completed at 2026-12-03T09:40:32.678108Z:

- The initial Make apply ran from 09:20:23.258377Z to 09:32:37.624425Z and returned 0. The identical-input reapply ran from 09:39:14.122178Z to 09:39:24.525444Z and returned 0 with changed=0 and ARCHIVER_INSTALL_SKIPPED. Actual receipt argv arrays are identical; the nine runtime/input files retain the T1 source snapshot's hashes.
- Native observations confirm the full source pair in Scope, OpenJDK 21.0.13.1, Tomcat 9.0.121, four live `mid-srv` JVMs and active main service, the ready `appliance0` management API, the application account over `/run/mysqld/mysqld.sock`, skip_networking=1, all four named tables and no TCP 3306 listener. The Maven checkout has no build target directory; no application compilation is part of this distribution installation.
- The actual cached archive and all four WAR hashes match G3. Native package expansion agrees with the deployed webapps. All selected installation-file bytes, sentinel/configuration stamps, boot ID, JVM/service lifetime identities and before/after version, artifact and database observations are unchanged. Complete metadata agrees except for the separately retained password permission-update ctime; its bytes, inode, size, mtime, mode and ownership are unchanged. Credential-bearing comparisons ran only inside the guest.
- Original native receipts and non-secret observations are under `work/m1-install-20261203/distribution-debian13/`. Complete member and SHA-256 manifests were frozen before the comparison. A fresh native comparison using verified separate copies returned 0 under `distribution-debian13-evaluation/comparison/`; the originals, copied inputs and independent selected-input file remained unchanged. Root-only snapshots and the full worker journal remain on the guest, without external credential bytes or hashes.
- The provider's native shutdown verification at 2026-12-03T09:42:28.725611Z confirms shut off, matching UUID and retained definition, original disk identity, seed, reservation, creation record and evidence. The NVRAM definition path is unchanged; filesystem metadata is inaccessible, so no NVRAM byte verification is claimed. Root-only snapshots and journal remain on the retained disk without an independent content reread or hash. The comparison receipt's actual hash agrees with the provider's before/after shutdown record. Native closure and requester record 343 are preserved under the private `inputs/distribution-debian13-shutdown-*` paths. All four matrix guests are now closed for this requester and retained; none was deleted.

##### Closure Evidence

All five technical completion criteria have actual implementation and T1-T3
evidence. Both acquisition paths passed installation and identical-input
reapply on both OS families, using D8's real private native package for the
distribution path. G1 and G3 are Complete. All four guests have verified normal
shutdown with retained disks and evidence. On 2026-12-03 the owner-called
second-person pass completed with no outstanding findings after the accepted
README service-state correction and architecture distribution-path update.
The review covered all ten changed files.

Commit `44c1272a7d494b6679e93324f5d3c456c1248595` contains the ten reviewed
implementation and documentation paths. After the authorized push and a fresh
fetch, native verification completed at 2026-12-03T18:32:48.232671Z with status 0:
HEAD and origin/master both identify that commit, their complete tree diff is
empty, the ahead/behind counts are 0/0 and the working tree is clean. The actual
command, UTC interval and output are retained under
`work/m1-install-20261203/controller/git-landing/`. Recheck with the fetched
origin/master ref and the committed paths named by that commit.

M1 is Complete on 2026-12-03: all five completion criteria, T1-T3, the
second-person review, G1/G3 and repository landing have evidence. There is no
linked issue or outstanding external action for M1. The prior-state document
retains the earlier operator increments, source refs and their measured scope.

#### M2 - Complete SQLite installation on a dedicated VM

Origin: 6bf1b9d / M2
Identity History: none
GitHub Issue: none
Status: Complete

##### Summary

Apply `archiver_server_sqlite` to one fresh dedicated Rocky Linux 8.10 VM
and complete the general-server SQLite acceptance checks. D9 replaces the
existing-server target; the prior assembly and disposable-environment results
remain prerequisite evidence, separately from this new installation. The new
installation, functional checks and retained normal VM shutdown passed on
2026-12-03. The revised plan and result record passed the second-person review
with no findings and landed on origin/master in commit `98af87b`. The milestone
is Complete.

##### Scope

Use the VM's existing login account and sudo policy, with
`common_manage_sudo=false` and `chrony_ptp_kvm=false`. Retain env source
`e2ade5a184098379424ed87972ff308490eeedec` and Maven source
`af2e734857dab01105576086adeca0d4f318d6ee`. Verify the installed SQLite
appliance through the actual Make assembly, unchanged three-PV IOC fixture,
independent CA observations and retrieval, normal restart and same-input reapply.

Out of scope: physical-server deployment, proxy configuration ownership,
account access changes, MariaDB removal, a second OS matrix, long observations
and new test tooling.

##### Completion Criteria

- [x] Local assembly contract and the optional proxy-check role have recorded passing checks.
- [x] The assembly installs on the fresh dedicated Rocky Linux 8.10 VM at the fixed source pins.
- [x] SQLite contains `PVTypeInfo`, `PVAliases`, `ArchivePVRequests` and `ExternalDataServers`, and the service account can access them.
- [x] Four JVMs run, the appliance becomes ready, and a health run triggered by its timer succeeds.
- [x] Three changing numeric IOC PVs are collected and retrieved, with new data after restart.
- [x] Same-pin reapply succeeds without installation drift.

##### Dependencies And Decisions

- D9 removes M2's G2 dependency and resumes its authorized In progress status on 2026-12-03. G2's former conditions are retired, not verified.
- The 2026-10-11 accepted assembly removes the proxy readiness gate and keeps the optional role available.
- The separate completed three-PV installation VM result is available as prior evidence.

##### Implementation Plan

Plan Status: accepted
Plan Acceptance: 2026-10-10, amended on 2026-10-11 to remove proxy-check wiring; on 2026-12-03 the explicit direction to create a VM and test selects the revised dedicated-VM target under D9.
Implementation Authorization: 2026-12-03 explicit direction to create a VM and test authorizes VM preparation, actual SQLite installation and the retained functional checks, followed by normal shutdown with all resources retained.
Superseded Plan Artifacts: the earlier proxy-gated assembly design and the existing-server target with G2 preparation and approval requirements.

1. Request one fresh Rocky Linux 8.10 VM from its provider, subject to the provider's capacity check. Verify the assigned UUID, OS, key-only access and existing sudo policy; preserve its private inventory and fixed source inputs under ignored `work/`.
2. Apply the unchanged `archiver_server_sqlite.rocky8` Make target with the real one-host inventory and private fixed inputs. Retain the native installation receipt and installed source identities.
3. Use the shipped `tests/archiver-install/target-check.py` and unchanged `tests/archiver-soak/fixtures/aasoak.db` for SQLite access, four JVMs, readiness, a completed timer-triggered health invocation, and three PVs with at least 60 independently observed updates each. Compare exact numeric values and timestamps within 1,000 ns using finalized CA and HTTP evidence.
4. Stop and start the appliance once; retain the stopped state and process lifetimes. Verify the original retrieval interval persists and new collection occurs after the recorded startup boundary. Reapply the identical Make command once; verify build skip, unchanged nonempty deployed-file populations, stamp and JVM/service lifetimes, and fresh retrieval after reapply.
5. Stop the fixture, preserve the complete private evidence and configuration, and send the provider a finished notice. Verify normal VM shutdown and retention of its definition, disks, seed, NVRAM where applicable, reservation and evidence. Record actual results here; repository landing requires separate git authority.

##### Test Plan

| Label | Layer | Method | Environment | Expected Result |
| --- | --- | --- | --- | --- |
| T1 | Existing prerequisite evidence | Reuse the recorded assembly and optional proxy-check results. | Retained real records | Existing implementation coverage is identified. |
| T2 | Installation | Apply the shipped general-server Make assembly once with fixed source pins and the private one-host inputs. | Fresh dedicated Rocky Linux 8.10 VM | Installation succeeds at the selected pins without changing the existing access policy. |
| T3 | Functional acceptance | Execute the shipped target-check modes for tables, JVMs, readiness, timer-triggered health, real three-PV CA/retrieval comparison, one normal restart and one identical-input reapply. Freeze evidence before saved comparisons; stop the fixture and retain the VM after normal shutdown. | The same dedicated VM | Every declared SQLite acceptance condition passes; missing evidence stays Incomplete and confirmed violations stay Failed. |

##### Verification Results

| Label | Observed At | Environment | Result | Evidence |
| --- | --- | --- | --- | --- |
| T1 | 2026-10-11 | Controller and dedicated Rocky/Debian guests | Passed within the recorded scope | Assembly checks 10/10, optional role cases 21/21 on Rocky and 7/7 on Debian. Complete original records are in History. |
| T2 | 2026-12-03T21:24:04.622888Z | Fresh dedicated Rocky Linux 8.10 VM, 2 vCPU, 4 GiB configured RAM and 48 GiB disk | Passed | Actual `archiver_server_sqlite.rocky8` Make/Ansible installation returned 0: 26 ok, 8 changed, 0 failed and 0 unreachable. Installed env and Maven identities match both full pins. Existing key-only access, sudo and cloud-init completion were verified before installation. Native receipts and fixed inputs are under `work/m2-sqlite-20261203/`. |
| T3 | 2026-12-03T21:34:45.214465Z | The same dedicated VM; real shipped collector and unchanged 110-record IOC fixture | Passed | SQLite tables and service-account access, four JVMs, HTTP readiness and a completed timer-triggered health invocation passed. Three saved comparisons passed with native status 0: initial collection, the same old interval after normal restart, and new post-restart collection. Every selected PV had 61 independent CA records and 60 value changes per new window; every reference matched retrieval within the fixed 1,000 ns tolerance. Identical-input reapply returned 0 with 24 ok, 0 changed, 0 failed and 0 unreachable, and `ARCHIVER_BUILD_SKIPPED`. Four built WARs, all 3,527 deployed files, stamp, JVM/service lifetimes and original sudo policy remained unchanged. Fresh post-reapply data was verified without registration; the fixture stopped. Normal VM shutdown and full resource retention were then verified. |

The shipped collector SHA-256 is
`5463cdece56901c81bdd03537d45210ad972060b8bd4f504222c10bd7b969cf4`;
the unchanged fixture SHA-256 is
`c0a70bbd3b4e9bf9b37df6ad3cb6fb5b78889c5dc1bac172ce738b5619d2e1b5`.
Each comparison used a separately verified copy of finalized CA/HTTP evidence;
original membership and hashes were checked again afterward. The bounded final
evaluation completed at 2026-12-03T21:32:59.675234Z with every declared assertion
passing. Its native controller receipt and selected results are in
`work/m2-sqlite-20261203/controller/evaluate-summary/`.

Complete raw evidence, configuration and replay copies remain in the retained
VM's root-owned `/var/tmp/archiver-install/` tree, containing 745 frozen files.
The membership/hash manifests and final evaluation are separate root-only
files on that VM. Controller command receipts, exact private target mapping
and provider creation/shutdown records remain under the same ignored workspace;
`evidence-locations.json` resolves their locations. No full raw archive is
required on the controller. The shutdown verification is retained as
`inputs/provider-shutdown-verification.json`; it records `shut off`, matching
UUID and retained definition, disk, seed, reservation and creation record.
This BIOS guest has no NVRAM.

##### Closure Evidence

All required installation and functional checks passed on the newly created VM,
and normal shutdown with all resources and evidence retained is verified.
D9 removes physical-server installation from this scope; no physical-server
result is claimed. No application code or test tool changed for this run.

The 2026-12-03 standalone second-person pass on the revised VM plan and
verification record returned no findings. The revised plan, actual verification
results and review record landed in commit
`98af87b0cec8e28e3dbf38f56fa67db5e0449ea3` on `origin/master`.
After a successful post-push fetch, the native comparison at
2026-12-03T21:57:59.477376Z returned status 0: HEAD and the fetched upstream
both named that commit, ahead/behind was 0/0, the committed document matched
the upstream and working tree, and the working tree was clean. The recheck
procedure, exact command and observed output are retained in
`work/m2-sqlite-20261203/controller/git-landing/receipt.json` and its companion
streams.

Complete on 2026-12-03: T1-T3, review, the replacement environment under D9,
retained normal VM shutdown and repository landing have evidence. M2 has no
linked issue or outstanding external action. Its separate completion record
subsequently landed in `a78c683b91bcb2c5ae998e1b2402e5b1d4857e49`; the native
post-fetch comparison at 2026-12-04T02:29:28.437747Z returned 0 with identical
HEAD/upstream commits, 0/0 ahead/behind and a clean working tree. The receipt is
`work/m2-sqlite-20261203/controller/closure-git-landing/receipt.json`.
M2 requires no further closure operation. D10 separately resumes M3 planning.

#### M3 - Unify the EPICS-env release selector

Origin: 6bf1b9d / M3
Identity History: none
GitHub Issue: none
Status: Complete

##### Summary

The `epics` and `epics_build` roles currently select the release through
`epics_env_version` and `epics_env_tag`. Unify selection and verify that provenance
records the effective value, including an inventory or extra-vars override.
D10 resumes plan preparation on 2026-12-04. D11 selects the canonical input and
legacy compatibility policy; D12 selects coordinated planning with
`cloud-provision`. D13 records approval and execution direction for that exact
r2 contract. Formal review retained that exact contract without correction.
Authorized resolver/query preparation is implemented with one actual bounded
default-distribution controller query. Preparation reader report
rev20261204_203047 records PASS with zero in-scope findings. Preparation and
the compatible cloud consumer have now landed and been independently verified.
G4 is Complete; P007-P012 producer code is implemented under
auth20261204_231317. T1 passed at controller scope. T2's original eleven-call
failure remains preserved; auth20261205_015053 explicitly authorized one
additional unchanged twenty-case run, which passed 61/61 assertions on the
corrected source. Both exact baseline manifests then matched and T3's two
original mutations reached their intended assertion failures, with driver
4/4. The original recorder suite remains Passed at 52/52 without repetition.
Controller verification is complete at this scope. Producer reader
rev20261205_020203 completed the direct second-person pass with R1-R3 PASS
and all finding counts zero. auth20261205_020359 records the existing accepted
live-stage authority, subject to each actual resource/input preflight.
The first distribution/default guest is created and READY; actual provider
capacity, creation, access, initialization and private inventory records were
read under cmt20261205_023020. Its earlier key-decision hold is resolved for
that exact guest. The original common Make2/SSH255 socket-path failure remains
preserved. auth20261205_024346 separately authorized one shorter private
ControlPath directory and one common retry on the same retained guest, after
actual restart preconditions recorded in cmt20261205_024820. That retry and the
original Python prerequisite completed0. Python's pip output reports an
unresolved dependency conflict; cmt20261205_025646 keeps it separate from V009
without claiming compatibility or authorizing a repair/test. The first
distribution/default initial EPICS application and identical-input reapply
both completed0 with the expected commit, activation/profile and requested
provenance. The second distinct fresh guest was independently verified and
released by cmt20261205_031655 under unchanged auth20261205_020359. Its canonical
epics_env_version=1.3.0 input, independent commit and actual private runtime
inputs/source were frozen before the first common call. Common/Python each
completed0 once, followed by the shipped fixture and initial/reapply EPICS0.
Actual commit d18e1cd0da2b62580d7d48d6e496bcb7e5757c38, tag/requested1.3.0,
native activation/profile and standalone provenance match those inputs.
The same pip dependency diagnostic remains unresolved. The distinct fresh
source/default guest was verified and released by cmt20261205_033451. Its
actual native build/check completed, trusted state and sentinel were published,
and initial/reapply both completed0 with the independently expected source
commit and actual installed activation. cmt20261205_040803 confirms that source
activation uses its native installed script; automatic global profile deployment
is distribution behavior and was not added. All five original T5 applications
then ran once with their expected outcomes and actual original-file/role
restoration. The final source/1.3.0 cell was separately released by
cmt20261205_042621 after verified fresh resource/input preflight. Its native
initial/reapply completed0 with the expected commit, trusted state, installed
activation and requested provenance, without a replacement worker. T4 is Passed
for all four cells and T5 is Passed; thirteen of thirteen direct applications
are consumed. All four direct guests were normally shut down and retained.
Producer d17ff825fb628c455f32864c23435c73677e126e landed on 2026-12-07;
the cloud source d86154d0759cb1b5be79ae38a5bd1253d34f2f0c also
landed before the original native T6. Under auth20261208_024221, that driver
ran once on 2026-12-08 and failed before query/species execution because
Ansible rejected its non-UTF-8 launcher locale. Native EPICS acquisition and
application counts were zero and T6 acceptance was Incomplete at that original
boundary. The fifth guest was normally shut down and retained after the actual
requester finished notice. The owner later approved exactly one additional
P013/V011 invocation and sixth fresh guest under auth20261210_224719. With
producer d17ff825 unchanged and actual cloud c3fe9e4371c102ba9a0fd2d6229de349399e7f80,
r2 completed0 through all eight native stages, including real query/species,
checkout validation, seal and publication. Independent final-image manifest
comparison establishes current T6 Passed. The original r1 failure remains
preserved below. Both native resources are shut off and retained, with actual
creation+24h deadlines and requester finished notices. Total EPICS applications
are direct13 plus native1; native driver attempts2 and fresh guests6. P013
was independently inspected and accepted under auth20261210_233323. The
completed-state reconciliation below accounts for all four completion
criteria, T1-T6, G4, implementation landings and retained limitations. M3 is
Complete at that approved technical scope; G4 remains Complete. Formal
review-session administration and Git publication are handled separately.

##### Scope

Use `epics_env_version` as the canonical input with `epics_env_tag` compatibility
under D11. Settle the shared default location, update both role readers and
provenance, and update their documentation. Coordinate the compatible
`cloud-provision` manifest validator, checkout selection and bake selector reader
under D12. Retain tag selection for `epics`, tag-first and branch-fallback
selection for `epics_build`, and standalone role usability.

Out of scope: site modules, changes to the EPICS Base selector, unrelated bake
behavior, automatic upgrades of existing installations, a second OS runtime
matrix, repeated M1/M2 acceptance, and editing another session's repository.
Only the owning cloud-provision session changes that repository's files.

##### Completion Criteria

- [x] One override changes the release used by both roles.
- [x] Provenance records the effective release with and without an override.
- [x] Every species playbook passes its syntax check.
- [x] The coordinated consumer accepts the agreed old/new record forms, both supported EPICS repository identities and the effective bake selector; both repository owners report their own verification and landing.

##### Dependencies And Decisions

- D10 supersedes D2 for M3 on 2026-12-04. The selected action authorizes detailed planning only.
- D11 selects the canonical input and legacy compatibility policy on 2026-12-04; it does not accept the full plan or authorize implementation.
- D12 selects coordinated producer/consumer planning on 2026-12-04. The separate-provenance alternative is no longer the selected scope.
- D13 records owner approval of r2, Q4 and the revised budget, with explicit direction to proceed together. The selected L / Mode B / hybrid session and contract review are complete; existing authority is recorded against the final named mapping and is not requested again.
- G4 is a behavioral compatibility dependency. Its former Open state blocked M3 with resume as Not started. The compatible consumer evidence and actual immutable landing were independently verified on 2026-12-04; G4 is Complete. M3 resumed as In progress when auth20261204_231317 released P007-P012 implementation/controller verification under the same accepted plan. The final completion record retains that earlier executable state and the actual later T1-T6 evidence.
- The source facts below were inspected at repository baseline `a78c683b91bcb2c5ae998e1b2402e5b1d4857e49`. They are code observations, not new runtime test results.
- The exact r2 scope and budget have owner approval under D13. Both owners' direct progress instructions have been observed; neither peer message supplies the other's permission. The owner separately selected the session roles and workflow, recorded in its README.

##### Implementation Plan

Plan Status: accepted
Plan Acceptance: 2026-12-04; D13 accepts the exact M3-joint-r2 contract, Q4 and revised budget. Final conv20261204_200435 retains those bytes; plan20261204_201025 maps that same accepted contract to files without superseding its technical scope.
Implementation Authorization: 2026-12-04; auth20261204_201314 records preparation authority against plan20261204_201025. Preparation and its external handoff are complete. After verified compatible consumer landing, auth20261204_231317 records current owner direction for P007-P012 implementation and controller V001/V002/V004-V008. On 2026-12-05, auth20261205_015053 records the bounded owner exception for one additional unchanged twenty-case parent invocation, preserving the original eleven calls and making 31 physical V005 calls total; it is now consumed. The two original V007 exposures followed successful exact current baseline checks. No source-only dispatcher, fixture, assertion or technical-plan change was authorized. After hand20261205_020149 and actual reader acceptance rev20261205_020203, auth20261205_020359 records the existing V009/V010 authority for four sequential fresh guests and thirteen direct applications. cmt20261205_023020 supersedes the first guest's historical key-decision hold after actual creation/READY evidence. Its real inputs/source were frozen before the original failed common prerequisite. The owner's direct option1, recorded in auth20261205_024346, permits only the shorter private ControlPath directory and one additional common call on the same retained guest. Actual restart/capacity/identity/access evidence in cmt20261205_024820 released that continuation; all other inputs/source remained unchanged. The common retry0 consumed the exception; the original Python prerequisite0, shipped fixture and two original first-cell EPICS applications then ran. cmt20261205_025646 classifies the real pip conflict as an unresolved limitation without adding a Python compatibility assertion, probe or repair. After the completed first-cell handoff and verified retained shutdown, cmt20261205_031655 verifies the distinct fresh second guest and releases only the original distribution/1.3.0 cell under unchanged auth20261205_020359. Actual second-cell inputs/source/argv were frozen; common/Python each ran once0 and the two original EPICS applications completed0, without using the consumed first-cell retry exception. P012 records both distribution cells and the subsequent original source/default resource release cmt20261205_033451. The source initial/reapply and five original V010 applications completed, totaling eleven direct calls. cmt20261205_040803 applies the existing native source activation contract without adding global login-profile behavior. cmt20261205_041004 bounds one tool-only evaluation from verified frozen copies; the unsuccessful original evaluator and all native source proofs remain unchanged. No new guest/application or assertion followed that recovery. The original fourth source/1.3.0 cell was subsequently released by cmt20261205_042621 after actual verified fresh resource inputs. Its canonical-only1.3.0 input, exact environment/Make argv and116 source members were frozen before common/Python, shipped fixture and the original two EPICS applications completed0. All thirteen direct calls are now consumed. That P012 status record released no T6. The owner separately delegated producer landing, completed as d17ff825fb628c455f32864c23435c73677e126e, and P012's immutable handoff completed at hand20261207_071850. After actual cloud d86154d0759cb1b5be79ae38a5bd1253d34f2f0c landing, auth20261208_024221 released only the original P013/V011 one-bake stage and the accepted 24h-from-creation condition. Its sole driver invocation failed before query/species execution; the first P013 report recorded that observed failure and verified retained closure. At that original boundary the native attempt/guest bound was consumed, no native EPICS application had run and U5's possible continuation was unapproved. The owner's direct continuation recorded in auth20261210_224719 later resolved U5 for exactly one additional invocation/sixth fresh guest, using unchanged producer d17ff825 and actual landed cloud c3fe9e4371c102ba9a0fd2d6229de349399e7f80. Provider-owned trust preflight was resolved by its own owner's narrow managed-refresh authority; this repository granted no trust exception. That additional native invocation completed0 and is consumed. That P013 update independently recorded its actual result and retained closure only; it released no third attempt, extra application/guest, source repair, P014 completion or Git/cloud mutation. auth20261210_233323 then accepted P013 and authorized P014's existing-evidence reconciliation and exact completed-state candidate. Independent final acceptance of those exact candidate bytes must be recorded before their application. No further functional, VM or Git scope follows.
Superseded Plan Artifacts: none

###### Baseline Implementation And Constraints

| Area | Observed Source | Consequence For The Plan |
| --- | --- | --- |
| Distribution | `roles/epics/defaults/main.yml` defines `epics_env_version=1.5.0`; `roles/epics/tasks/main.yml` uses it for the Git tag, sparse tree and activation path. | One effective value must reach every one of these consumers. |
| Source build | `roles/epics_build/defaults/main.yml` defines `epics_env_tag=1.5.0`; its tasks embed that value in the detached worker. | Renaming a default alone cannot establish that the worker uses the override. |
| Ref resolution | The worker first checks out `refs/tags/<selector>`, then tries the exact selector. | Preserve this existing sequence; do not add implicit `release-` rewriting. Distribution remains tag-based. |
| Shared values | `inventory/group_vars/all.yml` owns shared inventory inputs, but a custom inventory can omit it. | An inventory-only default would not preserve standalone role use; shared default loading must be tested through actual Ansible role loading. |
| Installed source tree | The source launch guard accepts any matching `setEpicsEnv.bash` below the install root. | A different selector may be hidden by an existing tree. This is an unverified runtime risk to cover explicitly, not an observed failed installation. |
| Provenance | The distribution role calls `record-iocrunner-source app_epics`; the source role has no recorder call. | Add source-path recording and bind it to the installation actually accepted by the role. |
| Recorder contract | `roles/provenance/files/record-iocrunner-source.bash` accepts six-field `app_epics` records; its optional `requested` argument currently belongs only to `app_ioc_runner`. An absent manifest is a successful no-op. | An EPICS selector field needs a deliberate contract change. A zero exit with no manifest cannot establish a recorded selector. |
| Install roots | Both acquisition paths default to `/opt/epics`. | Use independent fresh environments for the live matrix; one path must not satisfy the other path's installed-tree guard. |
| External validator | At `cloud-provision` commit `0a2e070e3695be7899fa851dd8cacd3157ea91dc`, `bin/validate_iocrunner_bake.bash` allows a trailing `requested` field only on `app_ioc_runner`, fixes `app_epics` to the distribution repository and defaults its checkout to `/opt/epics`. | Adding a field or recording the source repository under `app_epics` requires a coordinated consumer change. Merely updating the existing version header cannot resolve source-record compatibility. |
| External default reader | At the same commit, `bin/bake_iocrunner_image.bash` reads literal `epics_env_version` and `epics_base_version` values in Step 3, after Step 1 creates the VM and before Step 4 applies the species. | Moving the default declaration requires a coordinated reader update. The existing missing-selector check is not a pre-VM refusal; the proposed earlier validation phase has not run. |

The external-reader audit above was observed at 2026-12-04T17:36:32Z; both
examined files matched the stated local commit. Exact file hashes and the
public input queries are retained in
`work/m3-release-selector-plan-20261204/input-discovery.json`.
Recheck the two named consumer functions and the default-reader block at that
commit, or repeat the same source inspection when its baseline changes. These
are source-contract findings, not executed validator or bake results.

###### Selected Release Input Policy

D11 selects the following input policy. Rejecting every legacy input is no
longer an alternative in the current plan.

| Input Condition | Required Selection |
| --- | --- |
| Neither input explicitly supplied | Use canonical `epics_env_version` with default `1.5.0`. |
| Canonical input supplied alone | Use its effective inventory or extra-vars value in both roles. |
| Legacy `epics_env_tag` supplied alone | Use that value as the compatibility fallback in both roles. |
| Both inputs supplied with equal values | Accept the shared value. |
| Both inputs supplied with different values | Refuse before package installation or build; do not silently choose one. |

The effective selector must reach the checkout, distribution tree/profile,
source worker and provenance. Resolve through normal Ansible precedence, not a
cached host fact; distinguishing an explicit canonical input from its default
must be verified through actual role loading.

###### Shared Resolver And Preparation Boundary

The accepted shared-default mechanism is an internal `epics_release` role
with one default declaration and a read-only input guard. Preparation provided
the actual role and controller query while retaining both parent defaults.
After verified G4 handoff, both parents now declare that shared dependency and
remove their independent defaults. Distribution loading, including a complete
custom inventory, and all ten source-parent cases have actual passing selection
evidence from the authorized additional run. The original source-load failure
is retained separately. It adds
no public operator or Make target. The files are
`roles/epics_release/defaults/main.yml` and
`roles/epics_release/tasks/main.yml`, with dependencies declared in
`roles/epics/meta/main.yml` and `roles/epics_build/meta/main.yml`.
Parent role defaults no longer define independent selectors. Normal inventory and
extra-vars precedence remain effective; the resolver must not overwrite an
explicit caller value. The file layout follows the unchanged approved r2;
the public input policy is selected under D11.

###### Joint Contract Proposal M3-joint-r2

D12 selected coordinated changes; D13 subsequently approved this exact r2.
The following marked contract preserves its original proposal metadata and Q1-Q6 answers to the cloud owner's published
`work/m3-joint-plan-r1.md`. This detail owns the contract; the peer owns its
consumer plan and files. Agreement on a digest settles planning only.

<!-- M3-joint-r2:start -->
Revision: M3-joint-r2
Plan acceptance: pending owner review.
Implementation authority: none.

**Q1 - Common default and compatibility.** The final default source is
`roles/epics_release/defaults/main.yml`. It declares the literal scalar
`_epics_env_default_version: "1.5.0"` and the canonical role default
`epics_env_version: "{{ epics_env_tag | default(_epics_env_default_version) }}"`.
Inventory/extra-vars can override the canonical role default normally; the
shared guard rejects differing canonical/legacy values, empty values and
whitespace. This is a proposed resolution mechanism whose behavior must be
proved through real Ansible loading, not an observed result. Remove the
parent roles' independent selector declarations only in the final activation
stage. Temporary old declarations remain during preparation for compatibility.

A prepared/new layout requires the valid common-default file and selector
query together. A present malformed definition or missing query is an error,
never a fallback. A known legacy layout with neither new file nor query may
retain its existing literal default for a default-only bake. If that legacy
layout supplies an EPICS override, refuse with a preparation requirement
instead of guessing precedence or silently using the default. This compatibility
policy remains a proposal for owner acceptance.

**Q2 - Effective selector and actual bake input.** Add an ansible-owned
controller query at `playbooks/queries/epics_release.yml`. It loads the actual
shared resolver role with the caller's exact inventory sources in the same
order, selected host and supported caller variables. It accepts
`epics_release_acquisition=distribution|source` and a private controller
`epics_release_output_path`; select exactly one host. It makes no guest
connection or guest changes. Its only write is its requested mode-0600
controller result, containing one UTF-8 JSON object with exactly:
`schema=1`, `epics_env_version`, `acquisition`, `repository` and
`checkout_path`. All except schema are nonempty strings. Do not emit a result
after failed validation; absence, stale output, malformed JSON or unknown keys
is an error to the consumer.

Use actual Ansible precedence for the selector and effective repository/path
variables. Read unoverridden repository/path defaults as data from their
existing parent-role defaults, selecting only the needed keys; do not import a
legacy selector default into the resolver. Distribution uses `repo_epics` and
`path_epics_local`; source uses `repo_epics_source` and
`path_epics_source_src` plus the worker's literal `/EPICS-env` suffix.
The current IOC-runner bake's acquisition is distribution. This introduces no
EPICS CLI option and preserves `-r` as the IOC-runner selector.

Before creating a VM, validate available configuration and layout inputs where
possible; this is not a guarantee that all host-dependent expressions can be
resolved then. After writing the real runtime inventory and before package or
build work, query with the exact inventory/host context. Freeze the result and
the invocation inputs. The bake stamps the returned effective release and
passes that same selected value as both canonical and compatibility inputs to
the real species invocation, after original-input conflict validation. This
keeps the temporary old producer and final producer aligned. Preserve the
existing Base selector policy and reject changed selector inputs rather than
recording one value and installing another.

**Q3 - Retained checkout and invocation compatibility.** Preserve zero-argument
and four-positional-argument validator use. With zero arguments, choose only
the fixed allowlisted repository-to-checkout mapping: distribution to
`/opt/epics`, source to `/opt/epics-env-src/EPICS-env`. With four arguments,
the supplied EPICS checkout takes precedence and must match the record's actual
origin, commit, dirty state and tag. The bake passes the query's effective
checkout through the real four-argument call when its selected path differs
from the default, preserving the existing runner paths. No checkout path or
command is taken from free-form manifest text.

For `app_epics`, keep schema 1 and its six required fields. Permit exactly one
optional final `requested=<selector>`, nonempty and without whitespace.
Accept only the existing distribution repository and
`https://github.com/jeonghanlee/EPICS-env`. Requested intent is independent
of the actual tag and dirty state. Preserve IOC-runner handling and reject
unrelated applications' extra fields, duplicates and unknown fields. Continue
all real retained-checkout identity comparisons.

**Q4 - Recording lifecycle and source reuse.** Do not fabricate a complete bake
manifest during standalone application. Preserve the existing no-manifest
installation behavior, but expose it explicitly as provenance unavailable;
neither role may report that provenance was recorded from recorder exit 0
alone. Standalone success without a manifest is installation success only.
Positive provenance acceptance requires a valid manifest produced by the real
bake or the shipped fixture generator at the declared outer filesystem
boundary. No fake bake identities or independent provenance format is added.
Existing historical bake headers remain unchanged during standalone updates.

When the manifest exists, use the actual recorder: distribution after checkout,
source only after native build/install/check completion or verified reuse.
The source role's root-owned operational completion record is proposed at
`/var/lib/epics-env/build-state`, mode 0644 below a root-owned 0755 directory.
Its strict literal data fields are `build_state_schema=1`, `requested`,
`source_commit`, `install_root`, `build_flavor` and `activation_path`;
reject missing, duplicate, unknown or malformed fields and never source/eval
the file. Write atomically after native `make check.env` succeeds, before the
success sentinel. This is build/reuse control state, not another provenance
report. Match it to the real retained checkout and installed activation path.
Unknown or mismatched state refuses before replacement build work; add no
automatic rebuild, force option or silent migration. With no bake manifest,
verified reuse still exposes provenance unavailable. Owner acceptance of these
lifecycle policies remains outstanding.

**Q5 - Proposed bounded verification.** No test is authorized or executed by
this contract. Producer: 14 species syntax checks; 20 actual Ansible selection
cases; the existing recorder suite plus six EPICS scenarios; two controller
mutation cases; four fresh Rocky 8.10 installation cells with identical-input
reapplies; and three existing-state cases on the default source cell
(different selector, missing trusted state, absent bake manifest with explicit
unavailable reporting). Keep one real old-baseline guard exposure and one
correct-role restoration. This is 13 direct live role applications.

Cloud consumer: its existing real suite once, the peer's twelve proposed
validator invocations plus two for zero-argument source mapping and an explicit
custom source checkout; its seven selector/layout cases plus two for a present
new layout missing its query and a legacy override without preparation; syntax
checks for changed Bash. Thus 14 added validator invocations and nine
selector/layout cases, without an automatic rerun or separate mutation campaign.
Run the actual query and Ansible loading; an internal stand-in cannot establish
selector or bake acceptance.

Add one final shared native Rocky 8.10 bake using the proposed nondefault
`1.3.0` input after both compatible sides have landed. The cloud owner runs the
shipped bake driver, real species, validator and sidecar path; this session
independently reads the resulting selector/checkout/manifest evidence. Use one
additional fresh VM, for five planned guests in total, and no automatic bake
rerun. This bake adds one EPICS application: 14 live acquisition applications
overall, including the 13 direct role runs. Preserve all resources and native
evidence; stop after failed or incomplete required evidence for diagnosis.
Neither mocked VM transport nor separate unit passes establish this native
bake result. Both owners must accept this revised budget before execution.

**Q6 - Failure phases and current-source correction.** Currently Step 1 boots
the VM, Step 2 creates runtime inventory, Step 3 reads literal defaults and
stamps the manifest, and Step 4 applies the species. Missing-selector refusal
therefore follows VM creation. The future plan requires available-input
validation before resource creation where possible and exact host-dependent
resolution before packages/builds, followed by stamping from the frozen result.
Do not describe existing behavior or the proposed phase split as a proved
pre-VM guarantee.

**Ownership and ordered handoff.**
1. Settle this exact contract and each owner's plan, review and authority. Land the accepted contract under separate Git authority.
2. The ansible owner lands the actual shared resolver/query preparation with the old producer record shape and legacy default-reader path still working. Report its immutable commit and real bounded query evidence. This first executable interface prevents a circular dependency on an unimplemented query.
3. The cloud owner consumes that landed preparation, verifies backward-compatible manifest reading and actual query/caller integration, then lands and reports its consumer commit. This closes G4; no expanded producer record is emitted before that handoff.
4. The ansible owner verifies the handoff, activates shared selection in both parent roles, removes temporary defaults, implements post-success recording and trusted reuse, and runs its accepted checks.
5. After the producer landing, the cloud owner runs the one accepted native joint bake. Each side reports only its own observed results and landing; this session records the shared T6 conclusion from independently checked evidence.

The ansible session is the canonical contract's single writer. The cloud session
owns its consumer files and plan. No session edits the other's artifacts or
derives implementation authority from the peer's message.
<!-- M3-joint-r2:end -->

Planning agreement was confirmed at 2026-12-04T18:26:41Z. Both owning sessions
accept the exact marked r2 contract as a joint proposal for owner review, with
SHA-256 `75616f29c2b7f913bff0e05a4d0dcc3728fc56bdc8e37c20c946543df0b88958`.
Recheck by hashing only the bytes after the start marker's newline and before
the end marker. The cloud owner answered all Q1-Q6 without a remaining technical
contract question in `cloud-provision/work/m3-joint-plan-r2.md`, SHA-256
`cf056acd09cbb3c68ff15f32b36c7ce0390bd24c8de706345fb610a6b90cea11`.
Its r1 response remains unchanged; r2 supersedes that response's open questions.
The response bytes, file identities and actual delivery result are retained in
`work/m3-release-selector-plan-20261204/joint-planning-r2.json`.

The planning agreement did not itself grant execution authority. D13 records
subsequent owner approval/progress direction for the same r2 bytes, Q4 policy
and revised budget. The marked proposal retains original metadata for exact
version traceability; the current fields above record authority.

Formal session: `work/review_sessions/20261204_190312_m3-joint-r2/`, selected by
the owner as L / Mode B / hybrid. Its README names the Facilitator, two
independent Reviewers and separate Implementer. Final conv20261204_200435
combines the author and two independent whole-target passes; all reported zero
findings and no contract correction was required. Independent closure
acceptance remains a later requirement.

The prepared ten-file interface received its direct second-person reader pass
in `reviews/rev20261204_203047_codex_gpt6_m3_root_preparation.md`, finalized
2026-12-04 20:30:47 UTC under charter cmt20261204_202757. It records PASS with
zero in-scope findings and requires no correction. This completes preparation
reader review only; it does not provide Git authority, immutable landing, G4
completion or full M3 acceptance.

The final mapping is `plan/plan20261204_201025_codex_gpt6_m3_implementer.md`.
`plan/auth20261204_201314_codex_gpt6_m3_root.md` in that same session records
the existing owner's preparation direction. Its README indexes both files.
Hybrid boundaries remain accepted contract, executable query preparation,
compatible cloud consumer, activated producer and final joint verification.
Cadence grants no Git authority; the cloud peer remains its repository's owner.

Preparation provides the actual shared role/query, bounded query driver and
contract ADR/index. Exactly one real default-distribution query completed at
2026-12-04T20:20:13.618960+00:00 with native status 0; scope and evidence are
recorded below. Parent defaults/dependency loading and recorder bytes remain
unchanged at that preparation boundary. Under separate owner Git authority,
contract 8222c874c6694519f1644acd6e1207fb6c84451d and executable preparation
dcf131efb332125fd421943e34689df27d35f642 landed; the successful post-push fetch
at 2026-12-04 21:49:57 UTC showed HEAD=origin/master, 0/0 and clean. Actual
receipts and the successful cloud notice are retained in
`work/m3-release-selector-r2/preparation-landing-20261204.json` and final
handoff hand20261204_215540. This completes P006's preparation external handoff.

The compatible cloud consumer subsequently landed at
cd9da3fa945d24da1d9aa779956f8794bb64204c. Its actual landing record,
`cloud-provision/work/m3-cloud-consumer-landing-20261204.md`, and complete
reader report rev20261204_230235 were read. Auth20261204_231317 records the
Facilitator's independent native GitHub master-ref observation and equality of
all five immutable source blobs to the reader-accepted target. The retained
corrected local suite is native 0 with 224/224 assertions; the original
unsuccessful outcome remains preserved. Its declared partial promotion-boundary
coverage establishes no native bake. These observations close G4 before
expanded producer emission; they do not establish producer or T6 acceptance.

Source reuse follows approved Q4 of the unchanged r2 contract. It replaces the earlier
unselected `/var/tmp/epics-env-build.config` candidate with the specified
root-owned operational build state. No migration or automatic rebuild is introduced.
The existing application record remains the provenance record; operational
completion state only controls whether native build work may be skipped.
The source role implements the strict literal six-field state, actual retained
origin/ref/commit and native activation-path checks, atomic post-check state
publication, and a running-worker identity check. The default source cell now has actual native build/check completion, unchanged reuse, trusted-state refusals, explicit unavailable provenance and correct-role restoration evidence below. The separately released nondefault source cell has matching native completion/reuse evidence below. The later original native bake failed before query/species execution; its T6 observation below is Incomplete.

###### Ordered Implementation Work After Acceptance

1. Preserve D11-D13 and the final unchanged contract review. Execute only IDs released by the final named authorization; retain the compatibility sequence above. Preparation and consumer handoffs are complete; auth20261204_231317 releases P007-P012 implementation and controller verification before live resource preflight.
2. Use the observed default pins and proposed `1.3.0` alternate below to finalize the accepted live input table. Recheck tag resolution and full native tree membership before execution; a metadata query establishes availability, not a successful installation. Preserve actual immutable identities under private `work/`; reusing the default under another spelling cannot prove an override.
3. Prepare the actual shared default, read-only guard and controller query while retaining parent defaults and producer behavior. Update both consumers only after verified compatible consumer landing closes G4. Preserve distribution minimal/full clone behavior, its versioned activation path, source tag-first/exact-ref fallback, OS package branches and detached build lifecycle.
4. Bind source reuse to verified installed identity. Add the accepted install record after successful native completion; reject mismatches and unknown installed state without claiming a successful selection or starting a replacement build. A changed-input diagnostic is separate from a successful unchanged-input reapply.
5. Update the existing provenance producer only after the compatible consumer handoff. Record distribution provenance after checkout and source provenance only after native completion or verified reuse. Require a readable matching source checkout; do not invent a commit from the requested selector. Reuse the existing provenance installer in the standalone operator path and document its prerequisites in `playbooks/operators/epics.yml` and `playbooks/operators/epics_build.yml` as needed.
6. Keep the existing real recorder suite as regression coverage, extend its EPICS cases for the accepted contract, and add a tracked Bash selector suite at `tests/check-epics-release-selector.bash`. Reuse the shipped manifest fixture generator where the bake manifest is an actual input; do not recreate its fixture text or substitute a middle step. Keep scratch below repository `work/tmp/`. The cloud-provision owner defines and runs its own consumer coverage. Build tests only after their exact case budget is accepted.
7. Run T1-T6 through the actual paths below after their respective handoffs and authority. Preserve native failures and missing evidence. Selection-only runs are unit coverage; full Make/operator runs establish role installation acceptance and T6 alone establishes the declared native joint bake. Use the existing `tests/archiver-install/capture-command.py` for native command receipts without modifying it.
8. Update `README.md` and `docs/ARCHITECTURE.md` with the one input, shared default location, selected legacy policy, exact source fallback, provenance field semantics and installed-state refusal/reuse behavior. Keep examples aligned with actual operator Make targets and private extra-vars files. Update this detail with observed results, review evidence and separately authorized repository landing.

###### Proposed Test Budget And Live Inputs

The revised r2 budget is approved under D13: 14 current species syntax checks, 20
selection-only Ansible runs, the existing recorder suite plus six EPICS
scenarios, and two controller mutation cases. The four independent role cells
have one identical-input reapply each. Three source-state cases cover different
selection, missing trusted state and an absent bake manifest. One actual
old-baseline source-guard exposure and one correct-role restoration bring the
direct role count to 13. A fifth guest runs one native joint nondefault bake,
adding one EPICS application for 14 live acquisition applications in total.

The original native invocation failed before EPICS acquisition. The later
owner-authorized exception auth20261210_224719 added exactly one invocation
and sixth fresh guest, preserving r1. Its one completed native EPICS
application brings the actual total to direct13 plus native1, still14 applications,
across two native driver invocations and six fresh guests. No further
invocation or guest is authorized.

The proposed cloud budget is its existing suite once, 14 added validator
invocations and nine selector/layout cases, as enumerated in Q5 and the peer's
published r1 response. The native bake is shared T6, not a second cloud bake.
No automatic rerun, second OS matrix or additional mutation campaign is
included. Both owners' progress instructions cover this same r2 budget; review
and execution handoffs remain prerequisites rather than new budget requests.

The proposed role matrix is one fresh Rocky Linux 8.10 VM for each cell:
distribution/default, distribution/nondefault, source/default and
source/nondefault, plus the fifth native joint-bake guest. The real bake driver
creates that fifth guest; do not pre-create a second guest for the same case.
Use its existing `-k` keep option and retain both the build disk and published
image copy in the later capacity calculation. Do not boot an additional
consumer under this budget. Propose 2 vCPU,
8 GiB RAM and 64 GiB disk per VM, subject to
the provider's native capacity check and final plan acceptance. Run cells
sequentially if required. Do not reuse M1/M2 evidence VMs. Guests have no fixed
expiry: keep them until testing and evidence handoff finish, then send finished
notices and verify normal shutdown with every resource retained.

The following real inputs were observed through read-only `gh api` queries by
2026-12-04T17:36:32Z. The alternate is a proposed input, not an accepted runtime
cell. Annotated tag objects were resolved to their commit objects.

| Input | EPICS-env Commit | Distribution Commit | Distribution Activation Path |
| --- | --- | --- | --- |
| Default `1.5.0` | `0752183b2723016441a1f8f0f2cff5e749e83ac2` | `fc2e04ef1681bb282b65700e73e2e6446a2eef93` | `1.5.0/rocky-8.10/7.0.10/setEpicsEnv.bash` |
| Proposed override `1.3.0` | `96736196236fd1009f6e674cdea5e0464e886216` | `d18e1cd0da2b62580d7d48d6e496bcb7e5757c38` | `1.3.0/rocky-8.10/7.0.10/setEpicsEnv.bash` |

Both activation files and Base `7.0.10` directories exist in the queried trees;
the alternate source `configure/RELEASE` also selects Base `7.0.10`. These
observations do not establish successful builds, activation or runtime behavior.
The revised exact test budget in Q5 is approved under D13. D12 retains the existing
provenance system rather than selecting a separate current-installation format.
The role matrix, consumer checks and native joint bake remain distinct claims.

Default and override cells use distinct commits and real native contents.
Runtime inputs include the assigned UUID, one-host inventory,
existing checkout owner, selected ref, OS/Base path, installation/build paths,
build flavor and effective Ansible variables. Vendor repositories keep their
existing acquisition policy; record their actual used commits without claiming
reproducible vendor pinning.

For checks that consume the bake manifest, establish and retain a valid schema-1
input before the role runs. Prefer an actual provider-produced baseline. If that
is unavailable, use the shipped recorder suite's native fixture generator as
the declared filesystem-boundary input and label that use explicitly; do not
claim native bake acceptance. The original recorder's missing-manifest no-op
remains regression coverage and never counts as a provenance update. Do not
claim provenance was updated on a host where the manifest is absent.

The selection-only cases, for each parent operator, are: default; canonical
inventory override; canonical extra-vars overriding inventory; legacy-only;
equal canonical/legacy inputs; conflicting inputs; empty canonical input; and
whitespace canonical input. That is 16 runs. Repeat default and canonical
override for both operators with a complete custom inventory that omits the
repository's shared group variables: four more runs. D11 requires the legacy-only
and equal-input cases to succeed and conflicting inputs to fail. Empty,
whitespace and conflicts must not reach package installation or build. Unit
probe selectors need not be downloadable releases and establish no checkout or
installation result.

###### Evidence And Stop Rules

Store controller records under `work/m3-release-selector-<run-id>/`, with private
per-cell inventory/configuration and source identities. Keep source manifests
separate from immutable observation manifests. Bind worker completion to native
unit state, sentinel, actual checkout and installed tree; a launcher exit or an
old install directory alone is insufficient. Record both requested selector and
actual commit independently of the output being judged.

Freeze evidence membership and hashes before saved-data evaluation or replay;
use verified copies for any replay and keep original unsuccessful outcomes.
Record UTC for correlation and monotonic elapsed time for command duration;
there is no soak-duration or performance requirement. Real Git ref targets and
the accepted input table supply expected values, with exact string/commit
comparisons rather than timing tolerances. The mutation and old-baseline cases
must expose the intended wrong behavior through the real path; no internal
function mock or fabricated build can establish acceptance.

There is no retention-volume, service-outage, broker, long-observation or storage
fault claim in this work. The existing recorder's interruption and atomic-write
coverage remains part of its unchanged suite. Limit new fault exposure to the
declared input/mutation cases and the controlled missing-build-state and
absent-bake-manifest cases; restore original records and the correct role before
finishing. Required missing
evidence is Incomplete; an observed contradiction is Failed even if another
claim is Incomplete. Diagnose tool-only faults from frozen evidence before
considering a new installation run. A material contract, fixture or test-budget
change returns for owner direction.

##### Test Plan

| Label | Layer | Method | Environment | Expected Result |
| --- | --- | --- | --- | --- |
| T1 | Static | Syntax-check every shipped species playbook, currently 14, and check modified Bash scripts with Bash syntax checks and ShellCheck. | Controller | Every selected file is checked; scope contains no independent selector readers or stale documentation references. |
| T2 | Selection unit | Execute the 20 declared cases through actual Ansible parent-role loading and the shipped shared guard, using only its read-only selection tag. | Controller and isolated local inventory | Default, inventory and extra-vars resolution match the accepted input table; standalone loading works and invalid inputs stop before provisioning. This is not installation acceptance. |
| T3 | Provenance unit | Keep the existing real recorder suite and its atomic/interruption coverage. The six proposed EPICS scenarios are clean selected checkout, dirty selected checkout, repeated selection update, empty selector, whitespace selector and an unknown extra field; finalize their exact expectations against the joint contract. Prove selector/provenance assertions with the two declared controller mutations. | Isolated filesystem boundary and real Git fixtures | Exact accepted fields and actual commits agree; the compatible consumer handoff remains a separate G4 requirement. |
| T4 | Real installation | Run the shipped operator Make target for each of the four frozen input cells, then reapply the same cell input once. Prepare normal common/provenance/Python prerequisites through their shipped operators. Read actual checkout, installed tree/profile, worker result and manifest. | Four provider-assigned fresh Rocky Linux 8.10 VMs | Default and nondefault releases match independently frozen commits and paths; provenance matches the installed selection. Same-input reapply does not rebuild or select a different installation. |
| T5 | Existing state | On the completed default source cell, request a different selector at the same root, then separately move trusted build state aside; preserve both native refusals and restore the record. Separately move the bake manifest aside and reapply the unchanged verified install once, requiring explicit provenance-unavailable reporting and no fabricated manifest; restore the original. Expose the old wildcard guard once using equal canonical/legacy alternate inputs so the old variable name cannot explain the result, then restore the correct role. | The same dedicated source VM | Mismatch/unknown state refuses without a replacement build. Absent bake provenance does not become claimed recording success; installation identity remains unchanged. Originals and final correct state remain available. |
| T6 | Native joint bake | The cloud owner runs the shipped bake driver with its existing `-k` option and proposed `1.3.0` inventory selection on one additional fresh guest after both sides land. Use the actual query, species, validator and sidecar path. Preserve native exits and compare the frozen selection, actual checkout, final image manifest and sidecar; this session independently checks the returned evidence. | Fifth dedicated Rocky Linux 8.10 VM, created by the real driver | The actual species installs the selected pinned release, header and application requested value agree, real validation succeeds and sidecar bytes match the final image manifest. Preserve the guest and both disk copies. No mocked internal span, extra consumer boot or automatic rerun counts as this result. |

##### Verification Results

| Label | Observed At | Environment | Result | Evidence |
| --- | --- | --- | --- | --- |
| T1 | 2026-12-04T23:32:52.893992+00:00 | Controller, Ansible core 2.19.11 | Passed | Exactly 14 shipped species syntax invocations were native 0, with 16/16 driver assertions. Changed Bash syntax and plain ShellCheck passed at final versions; the original SC2015 info failures and their source bytes are separately retained. See activation-record-20261204 and species-syntax.CMJ8pm. |
| T2 | 2026-12-05T01:53:23.870332+00:00 | Controller, real shipped parent operators; selection only | Passed at controller scope | auth20261205_015053's one additional unchanged twenty-case invocation was native 0, 61/61 assertions: ten distribution and ten source cases. The original eleven calls, source-default native4 and driver 30/31 Incomplete remain in parents.tJc20I and activation-record-20261204/parents. Total V005 physical calls: 31. Current successful evidence: parents.SwQOMm and controller-rerun-20261205/parents. No installation is claimed. |
| T3 | 2026-12-05T01:54:06.968253+00:00 | Real recorder, isolated root user/mount namespace and filesystem Git fixtures; two scratch mutations | Passed at controller scope | Original existing suite once plus six EPICS scenarios remains native 0, 52/52, including interruption/atomic checks; no suite repeat. Exact fresh parent and unchanged recorder baseline manifests matched. The original two mutation exposures each reached their intended assertion with targeted status 1: M001 selected 9.9.9 instead of 1.5.0; M002 emitted six fields instead of seven. Mutation driver native 0, 4/4. See mutations.4iid2a, controller-rerun-20261205, recorder.8fIz37 and activation-record-20261204/recorder-suite. The earlier identity-preflight failure and both original manifests remain unchanged. |
| T4 | 2026-12-05T04:53:40.080721+00:00 | Four distinct fresh Rocky 8.10 guests: distribution/default and1.3.0, source/default and1.3.0 | Passed | All eight original installation/reapply applications completed0; the five separate T5 calls bring the direct total to13/13. Earlier three-cell proofs remain immutable. Final source1.3.0 initial0 and same-input reapply0/changed0 match independent commit96736196236fd1009f6e674cdea5e0464e886216, clean tag/requested1.3.0 and native1.3.0/rocky-8.10/7.0.10 activation. Actual check.env findings0/unit Succeeded, root-owned six-key completion state and original sentinel are retained. Full unit/journal bytes remain equal except collection timestamp/header; state/sentinel/checkout/activation remain unchanged. Both ordinary-account activations0 have identical1038-byte output. Actual empty source PROFILE_CANDIDATES remains explicit under cmt20261205_040803. Atomic helper publication metadata and manifest recorded_at refresh remain visible. Shipped standalone fixture retains its synthetic1.2.2 header and is not native bake identity. See direct-source-130-20261205, frozen58-member guest proof and guest-evaluation0; earlier failure/recovery and Python conflict remain separately preserved. Native T6 unrun. |
| T5 | 2026-12-05T04:16:28.586563+00:00 | The completed default source guest; original five state applications | Passed | Different-selector and separately missing-state calls each native2 at the trusted-state guard before build work. Actual original state was restored with bytes/inode unchanged. Absent-manifest call native0 reused the installation, explicitly reported unavailable and left no fabricated manifest; actual original manifest was restored. Exact whole old baseline role c884d1b49a18d7a04e20df69703e09d0fff0206c8fe2ab3d9e9e7d86b641faa6 incorrectly accepted equal canonical/legacy1.3.0 with native0 while actual installation/state remained1.5.0. Exact correct-role bytes were restored and the fifth call native0 verified unchanged default reuse/provenance. All116 original source hashes, native journal and installed activation bytes are restored/unchanged; no replacement build or extra application. See v010-inputs, v010-* receipts, original-record restoration, guest-proof and guest-evaluation under direct-source-default-20261205. |
| T6 | 2026-12-10T23:14:37Z | Sixth fresh Rocky8.10 guest, real shipped driver/query/species/validator and published image; immutable producer d17ff825/cloud c3fe9e4 | Passed | The sole authorized additional invocation ran23:04:27Z..23:09:08Z native0 through all eight stages. Actual private query5keys/0600/176bytes and species select distribution1.3.0. Native header, requested1.3.0 and retained clean tag1.3.0 checkout match independent commit d18e1cd0da2b62580d7d48d6e496bcb7e5757c38; Base7.0.10 remains separate. Real validator accepted the checkout identity; seal/publication completed. Saved uid1000/guestfish--ro manifest extraction0 matches the retained and actual published sidecar byte-for-byte, SHA2568206cf9bd6e67546840b5e1b089da3cfab797b23529ee5fb72680dbe3ee98793. Creation+24h/deadline0, driver stop and later finished_notice with retained shut-off state are verified. Original r1 Failed1/then-Incomplete remains below and in immutable original evidence. Total native attempts2/fresh guests6, direct13+native1; no consumer boot or automatic retry. See current r2 observation below. |

###### Original Native T6 Observation And Retained Closure

The original P013/V011 driver invocation ran once at2026-12-08T03:00:54Z..
03:02:46Z under auth20261208_024221, using clean isolated producer
d17ff825fb628c455f32864c23435c73677e126e and cloud
d86154d0759cb1b5be79ae38a5bd1253d34f2f0c. Producer landing and its exact
fifteen committed target blobs were independently verified in
hand20261207_071850. The original compatible consumer cd9da3fa remains the
G4 completion boundary; the later cloud forwarding landing does not replace
that historical compatibility proof. The actual cloud local aggregate0,
238/238 assertions and matching driver/suite source hashes remain local
fixture evidence, separate from this failed native execution.

Frozen private inputs preserve the complete host-free lab group graph,
adjacent tracked group_vars and canonical epics_env_version=1.3.0 only.
The independent expected distribution commit is
d18e1cd0da2b62580d7d48d6e496bcb7e5757c38; the current Base policy remains
separate. Native argv includes Rocky8, -k and the real ordered inventory
context. Source commits and input pins are invocation inputs, not a
successfully stamped native manifest. The driver created one fresh guest,
wrote its actual fixed record before readiness verification, completed its
SSH/cloud-init readiness and wrote runtime inventory.

Actual native status is1. The4583-byte stdout ends at Step3; the381-byte
stderr states: "ERROR: Ansible requires the locale encoding to be UTF-8;
Detected None." The retained runtime inventory exists, while the driver's
inventory-before.json is empty. Source inspection confirms that real
ansible-inventory precedes the resolver query and manifest stamping in
Step3. The provider's final result attributes the inherited LC_ALL=C to its
actual launcher shell; native.argv records explicit env arguments and does
not itself capture that inherited value. No product-source defect is
established by this controller-environment failure. The native Failed
outcome remains explicit even though T6 acceptance is Incomplete.

The resolver query, species installation, EPICS and IOC runner acquisition,
native header/application acceptance, real validator, seal/publication and
driver Step8 stop path were not reached. No final image or sidecar was
produced; no final-image manifest bytes exist for the declared read-only
comparison. No manifest was reconstructed, fixture substituted, consumer
booted or guestfish path run to replace that missing proof. Direct
applications remain13/13; native driver attempts are1/1, native EPICS
acquisition/application0, and the fifth fresh guest has been used.
No automatic or separately approved native retry occurred.

The accepted native duration is24h from actual creation under
auth20261207_171313/auth20261208_024221. Actual created.utc is
2026-12-08T03:01:01Z. The fixed record retains its original provisional
2026-12-09T03:00:54Z deadline and960-byte identity, SHA256
91b5cb1694af93fc812d8b7160f1e9de304d885fa464ba9f4e2a0e6940bd81f5.
The real valid_until_extended event completed0 at03:05:19Z and sets the
effective deadline to2026-12-09T03:01:01Z, exactly creation+86400 seconds.
Original requester finished notice at03:08:41Z then preceded normal
shutdown0 at03:08:55Z..03:09:00Z. The terminal state captured at03:09:44Z is
shut off. Definition, independent20GiB virtual build disk, seed, creation
record, unchanged fixed record, complete events, live/config reservations
and evidence are retained under keep_until_owner_removes. No NVRAM was
defined; no published image/sidecar exists to retain. Retained shutdown
does not establish the unexecuted driver publication/stop path.

Actual returned evidence is under
cloud-provision/work/tmp/m3-native-t6-run-r1/: result.json/result.md,
native argv/timing/status/full streams, frozen inputs, intermediate bake
workspace, deadline/finished/shutdown receipts, guest records and retained
domain/disk/network observations. result.json SHA256 is
684963b4e5322e149260b40c57fc889e33d8975e6ec2b715984cf884a0a8704e.
The actual163-member evidence.sha256 has SHA256
fbdb4908bf4a366be7da5f4ae38faf7d1fe2a1e0c2e9d9b0c5997b992118cc48;
the Implementer independently checked every member and copied those exact
bytes into work/m3-release-selector-r2/native-t6-inspection-20261208-implementer.
Its native provider-identity receipt0 also confirms frozen inventory/tool
hashes, original release-tree evidence, both isolated clean commit identities
and all fifteen pre-update producer targets. These are read-only evidence/
source checks, not another functional execution.

P013's original failed-attempt inspection/report is recorded here; native
T6 acceptance was Incomplete and U5 was unapproved at that observation.
No further driver invocation, fresh guest, locale/source change, additional
application, controller run or P014/final closure followed from this failure
alone. The later bounded owner authorization and actual r2 result are
recorded separately below. T1-T5 observations, original failures, consumed exceptions,
the unresolved Python dependency diagnostic, source installed-script-only
activation and standalone fixture-header limitations remain unchanged.

###### Current Native T6 r2 Observation And Retained Closure

The owner's direct continuation is recorded in auth20261210_224719 against
unchanged plan20261204_201025. It adds exactly one native invocation and
sixth fresh guest after the preserved original failure. Actual isolated
execution pins are producer d17ff825fb628c455f32864c23435c73677e126e and cloud
c3fe9e4371c102ba9a0fd2d6229de349399e7f80. The cloud landing is independently
recorded in that authorization; current shared HEAD
d0628840ed13c94cd799e6e76a5b55d2f5ca37e2 is a later, distinct source state.
Native source checksum manifests cover300 producer and102 cloud regular
files. The complete native source checksum checks and clean commit
observations confirm those two execution checkouts.

The actual r2 driver ran2026-12-10T23:04:27Z..23:09:08Z, native0, all eight
stages. Its argv explicitly sets LC_ALL=C.UTF-8/LANG=C.UTF-8. Frozen copied
inventory/group_vars, symlink targets and canonical-only1.3.0 inputs retain
their original identity. The real controller query wrote a0600,176-byte
five-key JSON result selecting schema1, distribution1.3.0, the approved
distribution repository and /opt/epics. Actual query recap is
ok5/changed1/unreachable0/failed0. The species receives the same selection
as canonical and compatibility inputs and completed
ok38/changed6/unreachable0/failed0/skipped2. These are actual native-bake
query/species observations, separate from the single earlier preparation
query and the standalone direct applications.

The real native manifest records schema1, os_type rocky8, both exact
execution commits, epics_env_version1.3.0 and separate Base7.0.10.
app_epics records the approved distribution repository, independent expected
commit d18e1cd0da2b62580d7d48d6e496bcb7e5757c38, clean-tagged/tag1.3.0 and
requested1.3.0. The real shipped validator compares retained checkout
origin/HEAD/dirty state/tag against those records and returned successfully
inside Step6. No separate raw guest Git query is claimed. IOC runner also
records expected commit8b1aa9e8fc769ae19a02086ac9c8f258c90d21f3 and
tag/requested1.4.2. Native seal and publication completed before image
inspection; no reconstructed manifest or standalone fixture supplies this
native bake identity.

The retained final-image extraction ran23:11:09Z..23:11:14Z with saved
uid1000 and guestfish status0/empty stderr. cmt20261210_232730 preserves the
provider's recovered original guestfish--ro argv, obtained from its original
execution history; no separate raw argv file was saved. That recovered
report is distinguished from the retained on-disk uid/status/output receipts.
The exact returned published image is selected without a newest-file glob.
Its1568-byte extracted manifest and both retained/actual published sidecar
compare byte-for-byte, SHA256
8206cf9bd6e67546840b5e1b089da3cfab797b23529ee5fb72680dbe3ee98793.
Both source and published disks are independent20GiB virtual qcow2 images
without backing; their actual creation records are retained. No consumer
boot, writable inspection, replacement fixture or new inspection ran during
this independent P013 check.

Actual created.utc is2026-12-10T23:04:35Z. The fixed record preserves its
initial2026-12-11T23:04:27Z deadline; the valid_until_extended event0 at
23:10:25Z sets effective2026-12-11T23:04:35Z, exactly creation+86400 seconds.
The creation snapshot, closed snapshot and live fixed-record file compare
equal. The real driver recorded its owner-authorized normal stop at23:09:05Z.
The later original-requester finished_notice at23:14:36Z found the guest
already shut off; no redundant shutdown occurred. Closed state was recorded
at23:14:37Z. Definition, source/published disks, seed, both reservations,
fixed/events/creation records, sidecar and all evidence remain retained
under keep_until_owner_removes. NVRAM was not defined. Earlier r1 state and
resources remain retained.

The actual provider bundle is cloud-provision/work/tmp/m3-native-t6-run-r2.
result.json SHA256 is
1792f55a2366752d69ec13ca8fa29a33c606f015d416c42d38f8d8384dfa3229;
result.md SHA256 is
97b2184de44751cfc8c7d4c9c3bf00f59880c45826d88a20d495f06cea42ec83.
The frozen155-member evidence.sha256 has SHA256
25e378ddfc701d5d20363e1462db30f34b013adf847498e57730ab3921e4015e.
The Implementer independently checked all155 members and the exact manifest/
sidecar/fixed-record comparisons and retained copies under
work/m3-release-selector-r2/native-t6-r2-inspection-20261210-implementer.
Provider-owned managed trust authority and its original parser255/correction
on unchanged snapshots remain explicit private evidence, not a native rerun.

Current T6 is Passed at its accepted joint-bake scope. Original r1 remains
Failed1/then-Incomplete; native driver attempts total2 and fresh guests6.
Actual EPICS applications are direct13 plus native1, total14. No direct
application, controller suite or preparation query was repeated. Existing
Python dependency, source activation and standalone fixture limitations are
unchanged. At that P013 observation, M3 remained In progress and final
reconciliation was pending. auth20261210_233323 subsequently accepted P013
and released the completed-state record, with its exact bytes subject to
independent acceptance before application. The final criterion reconciliation
and unchanged limits are recorded in Closure Evidence; G4 remains Complete.

Preparation Q2 evidence is separate from T2 parent selection and T4-T6
installation acceptance. Exactly one shipped query ran through Ansible core
2.19.11 with the actual shared role and ordered repository/one-host inventories.
Native status was 0 with `ok=5 changed=1 unreachable=0 failed=0`. The original
JSON is 176 bytes, mode 0600, with exactly schema 1 and four nonempty strings:
`1.5.0`, `distribution`, the existing distribution repository and `/opt/epics`.
Native verbose output records localhost module execution and owned `work/tmp/`
staging. No guest, override, source-query, parent or cloud coverage is claimed.

The receipt, exact inputs/argv, source hashes, result bytes/stat and evaluation
are under `work/m3-release-selector-r2/query-preparation.Y1rcMt/`. Driver and
Bash/ShellCheck receipts are under
`work/m3-release-selector-r2/preparation-record/`. The three preparation
assertions passed; no query or functional check was automatically rerun.

Activation controller evidence is retained under
`work/m3-release-selector-r2/activation-record-20261204/`, with exact native
argv, UTC/monotonic receipts, source identities and full streams. The original
one-query preparation evidence remains an immutable observation of preparation
commit dcf131efb332125fd421943e34689df27d35f642; later activated source bytes are
not silently substituted for that run. No additional query ran.

V005's failed raw-block source and the actual installed Ansible splitter are
preserved in `parents-failure-source/`. The corrected source uses an explicit
field counter, avoiding the Jinja comment opener in Bash array-length syntax.
The original failed native result remains Failed. The later source-selection
result comes from the separately authorized actual twenty-case run, not from
the earlier syntax result.

The producer driver conservatively freezes all role sources. The existing
successful distribution baseline therefore detects the subsequent source-only
counter correction as one checksum mismatch, although the distribution guard,
operator, assertion and recorder bytes are unchanged. The original V007
preflight stopped at that identity prerequisite without a mutation exposure.
After the authorized additional parent run, its fresh successful default case
and the unchanged recorder clean-selected case passed their exact full-source
manifest checks; both intended mutations then ran once. No baseline scope was
narrowed and no original manifest was rewritten.

The earlier Facilitator-requested
`activation-record-20261204/source-only-continuation.patch` remains unapplied
and is no longer the proposed continuation. The full-snapshot identity guard
also requires a fresh exact current-tree distribution baseline; a source-only
entry would not satisfy it. Both original baseline manifests remain unchanged.

auth20261205_015053 records the owner's bounded additional-run approval.
The SAME existing `--parents` twenty-case driver completed once more on the
frozen corrected source, giving 31 physical V005 calls including the preserved
original eleven. No test-interface, fixture or assertion changed. Both exact
baseline checks were native 0 before the two original V007 exposures, whose
native receipts, source hashes, intended failures and actual manifest are
retained under `controller-rerun-20261205/` and `mutations.4iid2a/`.
M001's targeted parent invocation and M002's targeted recorder invocation are
V007 exposures, separate from V005's 31 calls and the original V006 suite.
No third parent invocation, baseline-only application, extra mutation,
query or recorder/species repeat ran or is authorized by this record.

On 2026-12-05, direct second-person report rev20261205_020203 accepted the
complete frozen fifteen-file producer target: R1-R3 PASS, Must-Fix/Minor/Info/
Hygiene/Other all zero. This is the completed reader gate, not a new functional
run or native installation result. auth20261205_020359 records the existing
accepted four-guest/thirteen-application live scope without changing the plan.

The first distribution/default request, M3-direct-dist-default-r1, initially
returned input-required before creation, as preserved in cmt20261205_021007.
cmt20261205_023020 supersedes that hold after provider-owned exact key approval
and actual creation/READY. The Implementer independently read the actual
requester/creation, precreate native0/FIT, host/guest initialization, key-only
access, sudo and private inventory records. The fresh guest matches Rocky 8.10,
2 vCPU, 8192 MiB and 64 GiB. Root and Implementer made no key or trust change.

The first cell froze its actual private inventory/host, empty extra-vars,
exact Make argv, source hashes and source archive before running the shipped
common prerequisite once. Its capture interval was
2026-12-05T02:34:20.526324+00:00 through
2026-12-05T02:34:21.053647+00:00. The supported host runtime permission was
used on this first Make call. Make returned2; the first RedHat detection task
reported SSH255 and an owned controller ControlPath too long for a Unix-domain
socket. The actual recap was ok0, changed0, unreachable1, failed0. This is a
failed transport prerequisite with T4 Incomplete, not an observed EPICS install
failure. The original native argv, streams, status and source/input identities
are retained under `work/m3-release-selector-r2/direct-dist-default-20261205/`.
That original failed attempt ended before Python, fixture or EPICS; its inputs
and proof bytes remain immutable. Root verified retained normal shutdown in
cmt20261205_024131. The owner's later direct option1 authorized only the private
ControlPath directory change and one additional common call, recorded in
auth20261205_024346. The same retained guest's actual restart READY at
2026-12-05T02:46:31.512852Z, native start0/FIT and unchanged disk/inventory/access
were read under cmt20261205_024820 before separate continuation inputs were
frozen. All other runtime inputs and all116 source identities stayed unchanged.

The actual common retry completed0 at2026-12-05T02:51:15.907781+00:00, recap
ok13/changed5/unreachable0/failed0. Common total is2 including the original
failure, and the additional-call authority is consumed. The original unused
Python prerequisite ran once0 through2026-12-05T02:55:06.456899+00:00, recap
ok1/changed0/unreachable0/failed0. Its real pip output reports pvxslibs1.5.4a1
requiring epicscorelibs>=7.0.11.99.0.0a1,<7.0.11.99.1 while installed
epicscorelibs is7.0.10.99.0.2. This remains an unresolved dependency limitation;
no import/solver test, package repair or compatibility claim was made.
cmt20261205_025646 applies the existing V009 scope without discarding that
diagnostic or adding a new acceptance criterion.

The shipped --write-manifest-fixture generator and actual guest transfer each
ran once0. Fixture bytes retain their existing1.2.2 header and synthetic bake
identity, explicitly labeled standalone filesystem input rather than native
bake provenance. The real standalone operator installed the unchanged recorder.
Initial EPICS ran2026-12-05T02:57:38.843191+00:00 through
2026-12-05T02:59:26.303252+00:00, native0. Identical-input reapply ran
2026-12-05T03:00:25.257736+00:00 through
2026-12-05T03:00:30.897835+00:00, native0. Actual checkout origin, commit, clean
tag1.5.0, sparse tree, native activation/profile and installed recorder hash
match their frozen expectations. Both ordinary-account profile activations
completed0 with byte-identical output. The root-owned0644 manifest has one
seven-field app_epics record, same actual commit/requested1.5.0 and an updated
recorded_at. Complete observations differ only at that timestamp and the
corresponding manifest hash. No source worker/build was launched. Guest work
is finished for that first cell. Its unchanged evidence under continuation-1
ended at two of thirteen direct applications and precedes the separately
released second cell below. Actual retained normal shutdown was verified;
the Implementer performed no lifecycle action.

The original second distribution/1.3.0 cell received a distinct fresh bare
guest under cmt20261205_031655. Its actual provider creation0 ran03:11:14Z
through03:12:44Z after matching native0/FIT, followed by after-create0/FIT.
Actual READY at03:13:58.494083Z, creation/guest/host/inventory records, key-only
access/sudo, cloud-init done and both EPICS paths absent were read before
execution. The provider followed its own maintained identity policy; root
and Implementer changed no key/trust/configuration or provider file.
Private canonical-only vars1.3.0, exact inventory/limit/env/argv and116 source
members were frozen under work/m3-release-selector-r2/direct-dist-130-20261205.
A short owned ControlPath was the cell's initial input. Source bytes match
the accepted producer; no first-cell retry exception applies here.

Second-cell common ran03:19:55.517294Z..03:20:26.309325Z, native0,
ok13/changed5/unreachable0/failed0. Python ran03:20:39.489758Z through
03:20:53.865604Z, native0, ok1/changed0/unreachable0/failed0. Its actual pip
output repeats the previously recorded pvxslibs/epicscorelibs conflict; that
limitation remains unresolved without a compatibility probe or repair.
The shipped fixture generator and real filesystem-boundary transfer each
ran once0; the original1.2.2/synthetic header remains a labeled fixture.

The second initial EPICS application ran03:21:25.883838Z through
03:22:46.848345Z, native0. Exact-input reapply ran03:23:48.018005Z through
03:23:53.874629Z, native0. Actual checkout origin and independent commit
d18e1cd0da2b62580d7d48d6e496bcb7e5757c38, clean tag/requested1.3.0 and sparse
tree1.3.0/rocky-8.10/7.0.10 match frozen inputs. Both ordinary-account native
profile activations return0 with identical954-byte output. Profile, actual
activation script and installed recorder bytes remain unchanged on reapply;
the root-owned0644 manifest contains one seven-field app_epics record and
refreshes recorded_at only. Complete native observations match except that
timestamp and corresponding manifest hash, as evaluated from retained real
streams. No source worker/build, extra application, retry, controller repeat
or third cell ran. Both distribution cells are Passed; T4 overall remains
Incomplete. Cumulative common3 includes the original failed call and its
accepted one retry; Python2, fixture generation/transfer2 each, EPICS4 of13.
Nine direct applications remain unrun. This guest's work is finished; root
owns the finished notice and verified normal shutdown with all resources
retained. No source/Git/cloud/README changes were made by this continuation.

The original third source/default guest was independently verified and
released by cmt20261205_033451 under unchanged auth20261205_020359. Its actual
fresh creation0/capacity0-FIT, READY, platform/access/initialization, absent
EPICS paths and generated inventory were read before input freeze. Default
vars contain no selector override. The exact inventory/limit/env/argv and
all116 source members were frozen before the original common prerequisite.
Common ran03:41:29.007493Z..03:42:08.728591Z once0; Python ran
03:42:17.336797Z..03:42:28.510131Z once0 with the same unresolved dependency
conflict. Shipped fixture generation and actual filesystem-boundary transfer
each ran once0, retaining the original synthetic1.2.2 header.

Source initial ran03:42:57.429110Z..04:05:34.787182Z, native0,
ok10/changed2/unreachable0/failed0. The one actual detached native worker
completed its existing package/vendor/native Make sequence, make check.env
findings0 and Succeeded at04:05:31.232565Z. The full6604556-byte terminal
journal and active-worker identity are retained; final unit is inactive/dead,
MainPID0 and collected. The root0755 state directory holds the actual root0644
six-key206-byte completion record, SHA256c62fa5dc3fd24769bdb4c05d9dfa69cf2a68e5bced1cf82c71feb564307013ce,
with requested1.5.0, expected source commit, install_root/opt/epics,
internal flavor and native activation path. The actual success sentinel follows
native completion. Same-input reapply ran04:07:33.964157Z..04:07:35.434751Z,
native0/changed0, with verified unchanged installation. State/sentinel,
retained checkout and complete native journal remain unchanged. Atomic helper
publication metadata and manifest recorded_at refresh are retained as actual
changes, not hidden as a rebuild or selection change.

Actual native activation is /opt/epics/1.5.0/rocky-8.10/7.0.10/setEpicsEnv.bash,
8889 bytes, SHA256ec58a4e0a69186f6bf5f5a3c9aad2c14e85a8094beb806619b636b2255e0df99.
Three ordinary-account activations, initial/reapply/final, each return0 with
identical1038-byte output and selected Base7.0.10/host architecture/command
paths. No source global login profile was created or claimed; actual empty
PROFILE_CANDIDATES is preserved under the existing-contract classification
cmt20261205_040803. Actual used vendor commits are uldaq-env
5bf26d9a87095b2beb8ac6d981fe9db24dcf2a13 and open62541-env
ab7570088aa813cc1a906db6a638bd332ef03df1; acquisition policy is unchanged
and no vendor reproducibility claim is made.

The original local baseline-evaluation1 occurred before behavioral comparisons
because dynamic enumeration included its own starting receipt. Its actual
argv/traceback remain preserved. cmt20261205_041004 records bounded tool-only
recovery: the original89-member proof and two controls were verified on a
separate91-file copy. Only receipt enumeration and copy-path relocation changed;
assertions/expected values/normalization stayed unchanged. One corrected local
evaluation0 established the complete baseline; native post-checks0 confirm all
original/copy bytes unchanged. No guest/application was repeated.

Original T5 then ran once each: different selector04:12:08.805357Z..
04:12:09.757557Z native2; missing-state04:13:03.287353Z..
04:13:04.151504Z native2; absent-manifest04:14:00.948266Z..
04:14:02.314909Z native0; exact old-guard exposure04:15:18.293318Z..
04:15:19.454326Z native0; correct-role restoration04:16:05.567525Z..
04:16:06.955022Z native0. The first two are expected native refusals before
replacement work, separately recorded from failed checks. Actual moved state
and manifest originals were restored, without synthesized replacement data.
Absent-manifest reporting explicitly remains unavailable and no manifest was
fabricated. Equal canonical/legacy alternate1.3.0 inputs exposed the actual old
wildcard acceptance of retained1.5.0. The complete original baseline role was
used, then exact correct role bytes/mode/mtime restored; all116 source hashes
match. The final correct application reused the same installation and recorded
actual default provenance. Full native journals remain unchanged through every
state case; the original sentinel, trusted-state bytes/inode/mtime and actual
activation bytes remain. The expected move-related state ctime/directory metadata
and atomic helper/manifest publication metadata remain visible.

Final actual observations through04:16:28Z and frozen180-member guest proof
ad919890f91eb56b472ed3a180b67cac6f05e56111b89cbd1189a97f5c74909d,
with guest-evaluation0, retain the complete source/default and T5 results.
This cell consumed exactly7 EPICS calls, cumulative11 of13. Common cumulative4
includes the preserved original failure/accepted retry; Python3 and shipped
fixture generation/transfer3 each. Guest work is finished with no active native
worker. Root owns the finished notice and verified retained normal shutdown;
the Implementer performed no lifecycle action and makes no new resource claim.
At that third-cell boundary, source/1.3.0 and T6 were unrun. Earlier proofs
remain immutable; no controller/query/suite/species/mutation repeat followed.
The separately released final direct cell is recorded below.

The final original source/1.3.0 cell was released by cmt20261205_042621 under
unchanged plan20261204_201025/auth20261205_020359. Its distinct fresh Rocky8.10
resource had actual creation0/N1 capacity0-FIT, READY/access/sudo/cloud-init and
absent-EPICS evidence. The Implementer read the actual provider inventory and
independent native tag/tree records, then froze canonical-only1.3.0 vars,
ordered inventories, one-host limit, complete environment/Make argv and all116
source identities. Provider-owned identity handling granted no root or
Implementer trust/configuration exception. Inputs and source archive are under
work/m3-release-selector-r2/direct-source-130-20261205.

Common ran04:31:57.790152Z..04:32:40.326731Z once0, recap ok13/changed5/
unreachable0/failed0. Python ran04:32:53.568715Z..04:33:14.432068Z once0,
recap ok1/changed0/unreachable0/failed0, retaining the same unresolved pip
conflict under cmt20261205_025646. Shipped fixture generation and actual
filesystem-boundary transfer each ran once0. The unchanged371-byte synthetic
header remains labeled standalone fixture input, not native bake identity.

Initial source application ran04:33:44.041288Z..04:51:51.772558Z native0,
recap ok10/changed2/unreachable0/failed0. Actual native package/vendor/Make
work completed with check.env findings0 and unit Succeeded. The complete
5965488-byte terminal unit/journal is retained; the collected unit is
inactive/dead/not-found with MainPID0. Actual source origin and independent
commit96736196236fd1009f6e674cdea5e0464e886216, clean tag1.3.0 and native
/opt/epics/1.3.0/rocky-8.10/7.0.10 installation match the frozen inputs.
The root0755 state directory contains the actual root0644 six-key206-byte
completion record, SHA256a35315d7eae705424c217d8069503eba891dddc2c4163e8753e211b31b82446f,
with requested1.3.0, exact source commit, /opt/epics root, internal flavor
and native activation path; the original success sentinel follows completion.

The identical-input reapply ran04:53:04.263272Z..04:53:05.812853Z native0,
changed0 and verified unchanged installation. Complete unit/journal bytes
match apart from collection timestamp/header; no replacement worker ran.
Actual state/sentinel bytes, ownership/modes, device/inode/times, checkout,
vendor observations and installed activation bytes remain unchanged. Atomic
helper publication inode/mtime/ctime and manifest publication metadata refresh
remain visible. The manifest retains the exact fixture header and one seven-key
app_epics record with the expected actual source identity/tag/requested1.3.0;
only recorded_at changes within the application record.

The actual8743-byte native activation script has SHA256
3462cd4033e68bb4eb9bb12bc6b5135f4da330450112624bfb614407e44ca9ec.
Both ordinary-account installed-script activations return0 with identical
1038-byte output, SHA256bcc14dc05a2b346ce22c8a330bb3718b3c23f0993377c378517b77b5cdbc67e7,
showing the selected1.3.0 root, Base7.0.10, modules/host architecture and actual
caget/softIoc paths. Final activation finished04:53:40.080721Z. Global source
profile absence is retained under cmt20261205_040803; login activation is not
claimed. Actual vendor commits remain uldaq-env5bf26d9a87095b2beb8ac6d981fe9db24dcf2a13
and open62541-envab7570088aa813cc1a906db6a638bd332ef03df1, without a vendor
reproducibility claim.

The original58-member guest evidence was frozen before local evaluation,
with proof SHA256bea529d3350092ed0d26751a4f0cf6c1d92cf5ed01c6b1bb08b7ead5ca147d07.
One actual saved-evidence evaluation completed0 at04:55:00.033993Z, verifying
all original member/stream hashes before and after the complete declared
comparisons. Evaluation output is outside frozen input membership; no guest
or application replay followed. This cell consumed exactly2 EPICS calls,
cumulative13/13. T4 Passed all four cells; T5's earlier five outcomes remain
Passed and unchanged. Cumulative common5 includes the preserved first failure
and consumed accepted retry; Python4, fixture generation/transfer4 each.
Guest work is finished with no active worker. Root owns the original-requester
finished notice and verified retained normal shutdown; the Implementer performs
no lifecycle action or further guest command. At that direct-cell boundary,
producer landing and native T6/final acceptance were pending. The later actual
producer landing and original failed T6 are recorded above; all direct proofs
remain unchanged.

##### Closure Evidence

Complete on 2026-12-10 at the accepted M3 scope. D11-D13 retain the canonical input, coordinated scope and exact
approved r2/Q4/budget. Contract review and the final named mapping are recorded;
authorized preparation has actual bounded query and changed-Bash evidence.
Preparation reader review completed at rev20261204_203047 with PASS and zero
in-scope findings. Contract 8222c874c6694519f1644acd6e1207fb6c84451d and
preparation dcf131efb332125fd421943e34689df27d35f642 have verified landings;
P006's cloud notice and immutable external handoff are complete. Compatible
consumer cd9da3fa945d24da1d9aa779956f8794bb64204c and matching evidence were
independently verified as recorded in auth20261204_231317. G4 is Complete and
M3 resumed as In progress at that implementation boundary. P007-P012 code and controller reporting are implemented.
Controller T1-T3 verification is complete at its declared scope: original
species syntax and recorder results, the explicitly authorized additional
twenty-case parent run and the original two intended mutation failures above.
The original eleven-call failure and failed identity preflight remain preserved;
the bounded additional-run authority is consumed. The earlier source-only
patch is retained unapplied. Producer second-person acceptance completed at
rev20261205_020203 with R1-R3 PASS and all finding counts zero. Existing live
authority is recorded in auth20261205_020359. cmt20261205_023020 records the
actual first guest's creation/READY and resolved provider-owned preflight.
The original common socket-path failure remains preserved. The later bounded
owner-authorized continuation, actual same-disk restart release and native
common/Python0 outcomes are recorded above; the common retry authority is
consumed. The Python dependency conflict remains unresolved and separate from
V009. The completed first-cell handoff and actual retained shutdown preceded
cmt20261205_031655's release of the distinct second distribution/1.3.0 guest.
Both distribution cells passed real initial/reapply, actual independently
pinned checkout, native activation/profile and fixture-based provenance.
The source/default resource was subsequently verified under cmt20261205_033451.
Its original native initial/reapply and five T5 applications now have the actual
completed proofs above. Source activation/profile absence is accurately scoped
by cmt20261205_040803. The original local evaluator1 and bounded frozen-copy
evaluation0 under cmt20261205_041004 remain separately recorded; no guest work
was repeated. The final fresh source/1.3.0 release cmt20261205_042621 and
actual frozen inputs subsequently permitted only its original initial/reapply.
Those two applications completed0 with all native completion/identity/reuse
proofs above and saved-evidence evaluation0. T4 is Passed for all four original
cells; T5 remains Passed. All thirteen direct EPICS applications are consumed.
All source workers are completed/inactive, original records and exact correct
role are retained, and guest work is finished. Root owns the original-requester
finished notices and verified retained normal shutdowns; the Implementer
performed no VM lifecycle action. The later producer landing
d17ff825fb628c455f32864c23435c73677e126e and immutable P012 handoff
hand20261207_071850 are verified; the committed canonical was the earlier
pre-landing snapshot. Cloud d86154d0759cb1b5be79ae38a5bd1253d34f2f0c
landed before the original auth20261208_024221 P013/V011 attempt. That
attempt Failed1 at the locale precheck before native EPICS acquisition;
its then-Incomplete T6 result and actual retained closure remain preserved.
The later owner-approved additional invocation auth20261210_224719 used
actual landed cloud c3fe9e4371c102ba9a0fd2d6229de349399e7f80 and unchanged
producer d17ff825, completed0 through the real joint bake, and now has an
independently inspected Passed T6 result. Exact final-image manifest/actual
sidecar equality, actual checkout validation, creation+24h event0, unchanged
fixed record and already-shut-off retained closure are recorded above.
Two native driver invocations and six fresh guests are consumed; EPICS
applications are direct13 plus native1. The original failed bytes and all
prior proofs/limitations remain intact. P013 was independently inspected
and accepted as recorded in auth20261210_233323. The four criteria reconcile
to the original real evidence as follows:

| Completion Criterion | Actual Evidence And Result |
| --- | --- |
| One override changes the release used by both roles. | T2's actual twenty-case final run passed61/61 for both real parents, including inventory/extra-vars and standalone contexts. T4 installed independent1.3.0 commits d18e1cd0da2b62580d7d48d6e496bcb7e5757c38 for distribution and96736196236fd1009f6e674cdea5e0464e886216 for source, distinct from their1.5.0 defaults. Initial/reapply and native activation/reuse proofs passed. |
| Provenance records the effective release with and without an override. | T3's actual recorder suite passed52/52, and both intended mutations reached their declared failures. T4's four actual cells record requested1.5.0 or1.3.0 beside their independently expected checkout commits. T5 proves truthful unavailable provenance and trusted reuse/refusal. T6 supplies real native1.3.0 header/requested/checkout/sidecar agreement; standalone fixture headers retain their explicit limitation. |
| Every species playbook passes its syntax check. | T1 retains exactly fourteen native syntax invocations with driver16/16 and the final changed-Bash checks. No extra syntax or functional replay was used for completion. |
| The coordinated consumer accepts both record forms/repositories and the effective bake selector, with both owners' verification and landing. | Original cloud224/224 suite and reader rev20261204_230235 cover old/new records, both repositories and nine layout/selector cases. Actual consumer cd9da3fa945d24da1d9aa779956f8794bb64204c closed G4 before producer activation. Producer d17ff825fb628c455f32864c23435c73677e126e landed with matching fifteen blobs and producer reader rev20261205_020203. Actual native cloud c3fe9e4371c102ba9a0fd2d6229de349399e7f80 and producer d17ff825 completed the shared real T6 with exact final-image comparison. |

The accepted contract/ADR and index landed with contract8222c874 and
preparationdcf131ef; producer and consumer implementation landings are
recorded above. T1-T6 are Passed at their declared scopes. No M3 product
verification or implementation remains. Original failures, expected refusals,
consumed exceptions, the unresolved direct-cell Python conflict, source
installed-script-only activation and synthetic standalone fixture identity
remain preserved; no broader compatibility or reproducibility claim is made.
All four direct and two native guests are shut off with resources and
evidence retained. No M3 issue is linked.

Final independent acceptance of the exact completed-state record precedes
its application under auth20261210_233323. M3 is Complete and G4 is Complete
at the approved scope. Formal review-session administration and separately
authorized Git publication follow their own records. This completion neither
reopens another milestone nor authorizes a new functional run, source repair,
VM action or Git mutation.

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

#### G1 - Confirm the delivered middleware baseline and fresh verification environment

Origin: 6bf1b9d / G1
GitHub Issue: none
Status: Complete

##### Summary

The cloud-provision owner supplies the operator/species definition, middleware
package baseline and fresh verification environments used by M1. The relevant
branches are included in both master branches. Fresh Rocky 8.10 and Debian 13
source-build guests and their private inventories have been provided and
checked through the requester's real Ansible/SSH path.

Responsible party: cloud-provision owner.
Affected work: M1.

##### Completion Criteria

- The merged definition and package baseline are identified on master and match M1's selected system OpenJDK 21, shared Tomcat 9.0.121 and MariaDB/socket contract.
- The provider confirms current fresh Rocky 8.10 and Debian 13 guest provisionability through its shipped creation, readiness and inventory flow. Actual image/source identities and the private target handoff are recorded before live installation.
- Its integration/publication evidence is compared at its original scope with the accepted M1 revision; old VM availability is not inferred from a historical document.

##### Verification Results

At 2026-12-03T02:47:01Z, the real GitHub comparisons recorded zero commits ahead
for both middleware branches. cloud-provision master
`0a2e070e3695be7899fa851dd8cacd3157ea91dc` contains comparison merge base
`cbca6542f621c7075e41d5b05d9684e8e3ca5ada`; ansible-provision master
`80f5719e4d9caae37b04ee494177fb585b6b1942` contains
`230307e7e5fd73dd4efd1c9aaf2825e0afc123e7`. Recheck the respective
`compare/master...m11-middleware-operators` and
`compare/master...m14-middleware-reconcile` GitHub API endpoints.

The provider's M11 record at cloud-provision's master commit above retains its
actual 2026-09-29 Debian 13/Rocky 8.10 source-build, identical-input reapply and
bounded PV results. Those results used ansible-provision `b8823c1`,
epicsarchiverap-env `d09dca7` and epicsarchiverap-maven `2fc12f01`.
They establish their historical scope. No current guest was provisioned or
installed by this planning update.

The subsequent accepted implementation received a fresh Rocky 8.10 guest at
2026-12-03T07:44:21.666259Z and a fresh Debian 13.7 guest at
2026-12-03T07:49:46.925246Z, both from provisioner
`0a2e070e3695be7899fa851dd8cacd3157ea91dc` after its native capacity check
reported FIT. Each has 2 vCPU, 4096 MiB configured RAM and a 20 GiB disk.
The source-image SHA-256 values are
`e56066c58606191e96184de9a9183a3af33c59bcbd8740d8b10ca054a7a89c14`
for Rocky and
`ff6ebc90e1fe97d92618eedbf82498cd242026f612088997df556e985d4d6d4f`
for Debian. Provider readiness recorded 18,368,978,944 and 18,532,241,408
available root-filesystem bytes, respectively.

Actual requester Ansible/SSH probes completed at 2026-12-03T07:46:11.120114Z
and 2026-12-03T07:50:36.812487Z with native return code 0. They confirmed
the assigned UUIDs, OS, root access through passwordless sudo, two CPUs,
usable memory/disk and absence of an earlier Archiver install/sentinel.
Both provider inventories match their private original hashes and select one
host in the correct OS and `archiver_dev_uds` groups. Debian cloud-init
reported `degraded done`, native status 2, `errors=[]` and an unset-password
warning; the native warning is retained separately from the successful key-only
SSH/sudo checks. No authentication policy was changed by the requester.

Private provider/requester and command records are retained under
`work/m1-install-20261203/inputs/` and each OS directory. Capacity must be
checked again before any later guest allocation. This source handoff alone
implies no application installation result.

The separate distribution handoff completed at 2026-12-03T08:50:11.984893Z
through the same provisioner revision and source images. Its combined and
per-guest native capacity checks reported FIT. Both bare-profile guests have
2 vCPU, 4096 MiB configured RAM and a 20 GiB disk. Actual requester preflight
confirmed each assigned UUID, OS, sudo/root access and the absence of an
appliance or either installation sentinel. Available root bytes at requester
preflight were 18,369,581,056 for Rocky and 18,532,233,216 for Debian.
Both actual inventories select exactly one host in the correct OS and
`archiver` groups. Their SHA-256 values are
`f0a99306e0c135500b2de34e5fef5fbd74230711697dff1cf60dcd3a870317e6`
and
`94f142511980a3e7de2dfe6023ccc674fd24a27e497a986aff0831c546b3f00e`.
The source guest images and evidence remain retained. Debian has the same
unset-password cloud-init warning with successful key-only SSH/sudo;
its persistent NVRAM path is verified, while NVRAM filesystem metadata was
inaccessible. Actual provider/requester records and runtime inputs are under
the private `inputs/distribution-*` paths. Installation verdicts belong to
M1 / T3, independently of this readiness handoff.

##### Closure Evidence

Complete for the merged baseline and the observed two-family fresh source-build
and distribution environment handoffs. M1 / T2–T3 own application acceptance;
G3 separately records the selected private distribution input.

#### G2 - Prepare and approve the existing server

Origin: 6bf1b9d / G2
GitHub Issue: none
Status: Complete

##### Summary

Former condition: the existing server's owner prepares the proxy environment,
DNF and Maven settings and approves appliance installation on that server.
D9 replaces that deployment target with a fresh dedicated VM.

Responsible party: existing-server configuration owner.
Affected work: M2 before D9; no remaining dependent work.

##### Completion Criteria

- Required proxy configuration and Maven settings are present on the server.
- Installation approval is recorded with its date.

##### Verification Results

The retained record contains no completed server-preparation/approval condition.

##### Closure Evidence

Retired under D9, Decision Date: 2026-12-03. Both former checks are waived:
existing-server proxy/DNF/Maven preparation and approval to install on that
server. Neither was verified. M2's dependency is removed in the same change;
the explicit VM creation and testing instruction authorizes the replacement
environment, without claiming physical-server acceptance.

#### G3 - Provide immutable Archiver distribution install inputs

Origin: 6bf1b9d / G3
GitHub Issue: none
Status: Complete

##### Summary

The actual native Maven assembly selected under D8 supplies the built Archiver
WAR distribution consumed by the proposed `archiver` operator. This is distinct
from G1's shared OS/package baseline and guest provisionability. Public artifact
publication is outside this private acceptance matrix.

Responsible party: M1 implementation, consuming the selected native producer output.
Affected work: M1 distribution-install path and whole-milestone completion.

##### Completion Criteria

- The actual producer repository and an immutable native artifact identity are supplied and readable by the authorized consumer through the private transport selected under D8.
- All four WARs have recorded hashes and source provenance. The corresponding launcher, instance-layout, schema and service installation contract is identified from the producer's native files.
- The selected inputs support a real distribution-only installation; the consumer need not compile the application or invent a positive payload to complete T3.

##### Verification Results

The provider's `docs/OPERATOR_MODEL.md`, at cloud-provision
`0a2e070e3695be7899fa851dd8cacd3157ea91dc`, defines aa-env as the producer and
`aa-distribution` as the WAR payload consumed by `P_archiver`. The current
planning inspection at 2026-12-03T02:47:01Z did not identify a concrete Archiver
distribution release, manifest or WAR set. Repository-name discovery alone
does not prove absence elsewhere. No distribution artifact had been downloaded,
installed or verified at that stage.

On 2026-12-03 the source producer answered the current input request with
`input-required`: it did not supply a published payload matching the selected
source pins, four WAR hashes or a standalone distribution-consumer installation
contract. The original response is retained privately in
`work/m1-install-20261203/inputs/producer-response.json`. No build or
publication was requested from the producer, and no alternate source was
selected by that response. That observation did not complete G3.

At 2026-12-03T08:36:21.433640Z, native controller receipts verified the private
archive transferred from the completed Debian source cell:

- Producer: `https://github.com/jeonghanlee/epicsarchiverap-maven`, commit `2fc12f01acc1d1d1d8604878a2004a0773d2b46a`, driven by env commit `d09dca7a604840bc3f8dcd9edd7a7434fdf6992e`.
- Actual artifact: `aa-20261203-2fc12f01.tar.gz`, 457,450,515 bytes, SHA-256 `18db4631564d0582b0d73e90f0a21101b076a2bd6b8dfe5bd23563a852b58502`. This is retained native build output, not a substitute fixture or published release.
- Internal WAR SHA-256: `mgmt` = `d23f74710b8ac366a0a989b70581b33731b31427165388c4a48f19397463ea08`; `engine` = `87264f83effb5aa1a24301aeb9efd6d7e90db26dae8a3e4c523a0582d17aee68`; `etl` = `f12c24d559d89a659317c38ba461477add0652fc97fcc05b85f0f11408651f2b`; `retrieval` = `b98c6dd668f164e8ee37044be2766f127e38e745540f197c5b0babbf76df1a42`. Native archive reads and the original target-file hashes agree for all four.
- The Maven assembly's native `src/assembly/release.xml` supplies those WARs, four Tomcat Log4j JARs and `install_scripts/archappl_mysql.sql`. The matching pinned env's `CONFIG_SITE`, `CONFIG_SQL`, `RULES_FUNC`, `RULES_INSTALL`, `RULES_PROPERTIES`, `RULES_SQL` and `RULES_SYSTEMD` define instance expansion, configuration, schema, launcher and service installation. Override `ARCHAPPL_WARS_TARGET_PATH` and `SQL_AA_ORIG_SQL` to the extracted package; retain its pinned Maven checkout solely for the native installer's `src_version` metadata prerequisite. No Maven build is part of this consumer contract.
- The private input file is `work/m1-install-20261203/inputs/distribution.json`; archive, original transfer receipt and native archive/WAR identity receipts are retained under the same workspace. Target-specific transport and guest identifiers remain private.

##### Closure Evidence

Complete under D8 on 2026-12-03: the actual native package is available with
verified archive/WAR identities, source provenance and a matching native
installation contract. This closes the input gate only; M1 / T3 separately
records the actual consumer installation and reapply results on clean guests.

#### G4 - Provide compatible EPICS provenance consumers

Origin: 6bf1b9d / G4
GitHub Issue: none
Status: Complete

##### Summary

The compatible cloud-provision consumer now accepts the agreed old/new EPICS
record forms and both retained-repository layouts and uses the actual shared
selector query. The accepted five-file change landed at
cd9da3fa945d24da1d9aa779956f8794bb64204c, consuming ansible preparation
dcf131efb332125fd421943e34689df27d35f642. D12's coordinated consumer boundary
is complete before expanded producer activation.

Responsible party: the cloud-provision owning session, acting under its own
owner's authorization.
Affected work: M3 expanded provenance and shared-selector implementation.

##### Completion Criteria

- The peers agree on the same immutable contract revision and each records the corresponding authorized plan in its own canonical record.
- The cloud-provision owner supplies actual legacy/new record, repository/checkout identity and effective-selector compatibility results against the accepted contract.
- The compatible consumer change has a landed commit identified by its owner and independently readable by this session before the expanded producer is enabled.

##### Verification Results

Complete on 2026-12-04. The full actual landing record at
`cloud-provision/work/m3-cloud-consumer-landing-20261204.md` identifies consumer
cd9da3fa945d24da1d9aa779956f8794bb64204c and the consumed preparation commit.
The retained corrected suite records native 0, 224/224 assertions, actual
query/validator coverage and explicit stand-in limits; the original failure is
preserved. Direct reader report rev20261204_230235 accepts R1-R3 with zero
findings. Before auth20261204_231317, the Facilitator independently observed
that exact consumer on GitHub master through a native read-only API call and
matched all five actual immutable Git blobs to the accepted source hashes.
This is compatible-consumer evidence and landing verification, not a producer
installation or native T6 result.

##### Closure Evidence

Complete on 2026-12-04 under D12/D13 and auth20261204_231317. The actual consumer
landing, independently matching immutable bytes and accepted compatibility
evidence satisfy the G4 criteria. The session README indexes the authorization
and reader report; the cloud owner retains its own source and Git authority.
M3 producer verification, producer landing and native T6 remain separate.

#### M8 - Provide the default IOC autosave directory

Origin: 6bf1b9d / M8
Identity History: none
GitHub Issue: none
Status: Not started

##### Summary

An IOC server provides `/opt/epics-autosave` as the default autosave location
of an EPICS IOC. The owner stated this requirement on 2026-12-10. The
`iocrunner` role creates `/opt/epics-iocs` and does not create this directory.

##### Scope

The directory on an IOC server, its use as the default autosave location, and
the group and permissions of the entries an IOC creates under it.

Out of scope: edits to repositories owned by other sessions.

##### Completion Criteria

- `/opt/epics-autosave` has the same ownership and permissions as
  `/opt/epics-iocs`: `root:ioc` 2775, default ACL `g:ioc:rwx` and `o::r-x`.
- It is the default autosave location of an EPICS IOC.
- Directories and files an IOC creates under it keep the same group and
  permissions.

##### Dependencies And Decisions

- none
- Not decided: which component sets the IOC save path (the role, ioc-runner or
  the IOC startup script).

##### Implementation Plan

Plan Status: draft
Plan Acceptance: none
Implementation Authorization: none
Superseded Plan Artifacts: none

1. Select the component that sets the default save path.
2. Create the directory with its ownership, mode and default ACL in the role.
3. Apply the default save path in the selected component.
4. Verify with a real IOC that writes autosave files.

##### Test Plan

| Label | Layer | Method | Environment | Expected Result |
| --- | --- | --- | --- | --- |
| T1 | Provisioning | Apply the role and read the owner, mode and ACL of the directory | Fresh guest | Values equal those of `/opt/epics-iocs` |
| T2 | Runtime | Start a system-mode IOC with no explicit save path | Fresh guest | Autosave files appear under `/opt/epics-autosave` |
| T3 | Permissions | Read the directories and files the IOC created, including after a rewrite | Fresh guest | Group `ioc` is kept and the group can write them |

##### Verification Results

| Label | Observed At | Environment | Result | Evidence |
| --- | --- | --- | --- | --- |
| T1 | Not run | Fresh guest | Pending | none |
| T2 | Not run | Fresh guest | Pending | none |
| T3 | Not run | Fresh guest | Pending | none |

##### Closure Evidence

- none

## Backlog

### Work

| Group | ID | Work unit | Type | Status | Ready | Deps | Done when / Evidence |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Provisioning | M9 | Add the TFTP server role from atftp-env | Milestone | Open | No | | Owner decides consumption, the raw-only exception and the hosts; [detail](#m9---add-the-tftp-server-role-from-atftp-env) |
| Provisioning | M10 | Close two privileged configuration gaps | Milestone | Open | No | | Owner sets its priority; [detail](#m10---close-two-privileged-configuration-gaps) |

### Backlog Details

#### M9 - Add the TFTP server role from atftp-env

Origin: 6bf1b9d / M9
Identity History: none
GitHub Issue: none
Status: Open

##### Summary

A TFTP server host is provisioned from this repository through the Ansible role
that atftp-env publishes. At commit `254a628` of
https://github.com/jeonghanlee/atftp-env the role is in `ansible/roles/atftp`.
It installs with `dnf`, runs the `make install` rule of atftp-env, which
enables the socket and leaves it stopped, requires a running firewalld, and has
check-mode paths. It takes `TFTPD_CLIENT_NETWORKS`,
`TFTPD_FIREWALL_ZONE` and `TFTPD_CLIENT_NETWORKS_REMOVED`.

##### Scope

A playbook and Make target here that run the atftp-env role at a pinned commit,
passed as `atftp_repo_version`, with the Python interpreter the role needs.

Out of scope: edits to the role or to atftp-env (atftp-env is the single writer of the role); starting the service; Debian hosts.

##### Completion Criteria

- The role runs from this repository at a pinned commit.
- A check-mode run and an apply succeed on a Rocky host, and a second apply succeeds with the firewall rules and the enabled socket unchanged. The role reports its build and install steps as changed on every apply.
- The socket is enabled and not started by the run.

##### Dependencies And Decisions

- Not decided: how this repository consumes the role. Proposed: a checkout at a pinned commit, fetched by Make and added to `roles_path`.
- Not decided: whether the raw-only rule of `docs/RAW_STYLE.md` and `docs/ARCHITECTURE.md` gets an exception for this role on live hosts.
- Not decided: which hosts run it and where their values are set; the role stops before any change while `TFTPD_CLIENT_NETWORKS` or `TFTPD_FIREWALL_ZONE` is empty. Proposed: no species includes it, the owner names the hosts, and a small step installs only the `python39` package on Rocky 8.
- To confirm at the pinned commit: the minimum Python version on the target.

##### Implementation Plan

Plan Status: draft
Plan Acceptance: none
Implementation Authorization: none
Superseded Plan Artifacts: none

1. Settle the three undecided points.
2. Add the pinned fetch and the playbook and Make target.
3. Verify on a fresh guest.

##### Test Plan

| Label | Layer | Method | Environment | Expected Result |
| --- | --- | --- | --- | --- |
| T1 | Provisioning | Run the Make target in check mode with firewalld active, `python39` installed, and `TFTPD_CLIENT_NETWORKS` and `TFTPD_FIREWALL_ZONE` set | Fresh Rocky guest | No change is made and the planned steps are reported |
| T2 | Provisioning | Apply the Make target twice with the T1 preparation | Fresh Rocky guest | Both runs succeed, the second keeps the firewall rules, and the socket is enabled and not started |

##### Verification Results

| Label | Observed At | Environment | Result | Evidence |
| --- | --- | --- | --- | --- |
| T1 | Not run | Fresh Rocky guest | Pending | none |
| T2 | Not run | Fresh Rocky guest | Pending | none |

##### Closure Evidence

- none

#### M10 - Close two privileged configuration gaps

Origin: 6bf1b9d / M10
Identity History: none
GitHub Issue: none
Status: Open

##### Summary

Two provisioning tasks fall short of their failure and write rules. The
sudoers drop-in of `roles/common/tasks/redhat.yml` builds with `mktemp` and
places the file with `install`, while rule 6 of `docs/RAW_STYLE.md` asks for a
temporary file in the same directory, validation and `mv -f`. The task "Select
the RT kernel as boot default" of `roles/ethercat` pipes its command group to
`tee` without `pipefail`, so a failed step is reported as success.

##### Scope

The write sequence of that sudoers task and the failure status of that ethercat task.

Out of scope: other tasks of the two roles.

##### Completion Criteria

- The sudoers drop-in is replaced by a validated rename within its directory, and a rejected file leaves the target unchanged.
- A failing command in the boot selection task fails the task, and the log is still written.

##### Dependencies And Decisions

- none

##### Implementation Plan

Plan Status: draft
Plan Acceptance: none
Implementation Authorization: none
Superseded Plan Artifacts: none

1. Build the drop-in under a name that sudo ignores in the same directory, validate it, set mode and owner, then `mv -f`.
2. Keep the exit status of the command group through `tee`.
3. Verify each change on the real task.

##### Test Plan

| Label | Layer | Method | Environment | Expected Result |
| --- | --- | --- | --- | --- |
| T1 | Provisioning | Apply the common role twice, then once from a scratch copy of the repository whose `desired` line in that task holds content that `visudo` rejects | Fresh RHEL-family guest | Changed, then unchanged; the rejected content leaves the target as it was |
| T2 | Failure path | Run the boot selection task with `ethercat_grub_cfg` set to a missing file | Debian guest | The task fails and the log holds the output |

##### Verification Results

| Label | Observed At | Environment | Result | Evidence |
| --- | --- | --- | --- | --- |
| T1 | Not run | Fresh RHEL-family guest | Pending | none |
| T2 | Not run | Debian guest | Pending | none |

##### Closure Evidence

- none

## History

| Reset Date | Prior State Commit |
| --- | --- |
| 2026-11-26 | 6bf1b9d11ed404dc6307f5a83acd4b4f263239c2 |
