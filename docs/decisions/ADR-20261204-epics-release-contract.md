# ADR: EPICS Release Selection And Provenance

Date: 2026-12-04
Status: accepted
Source Session: `/data/gitsrc/ansible-provision/work/review_sessions/20261204_190312_m3-joint-r2`
Source Decisions: D001, D002

## Context

Distribution and source acquisition have separate historical selector defaults.
The bake consumer also reads those defaults and validates the existing EPICS
application record. A shared selector therefore requires an executable
controller interface and compatible consumer before parent/provenance
activation. This ADR retains the owner-approved M3-joint-r2 contract, SHA-256
`75616f29c2b7f913bff0e05a4d0dcc3728fc56bdc8e37c20c946543df0b88958`.

The prepared interface is available independently of parent activation.
Preparation leaves the parent defaults, dependency loading and six-field
EPICS producer unchanged. Later behavior in this ADR requires the compatible
consumer handoff; acceptance of the decision does not imply completed tests.

## Decision

The internal `epics_release` role owns these defaults:

```yaml
_epics_env_default_version: "1.5.0"
epics_env_version: "{{ epics_env_tag | default(_epics_env_default_version) }}"
```

Normal Ansible inventory and extra-vars precedence applies. Legacy-only
`epics_env_tag` is a fallback; equal explicit inputs are accepted. Empty,
whitespace-containing or conflicting selector inputs are refused before
package/build work. Parent selector defaults are removed only at activation;
EPICS Base selection and source tag-first/exact-ref fallback remain unchanged.

`playbooks/queries/epics_release.yml` loads the actual resolver for exactly one
selected host and the caller's exact ordered inventory and supported variable
inputs. It makes no guest connection or change. Acquisition is `distribution`
or `source`; the only result is the requested private controller file, mode
0600, containing one UTF-8 JSON object with exactly these fields:

| Field | Type And Meaning |
| --- | --- |
| `schema` | Integer 1 |
| `epics_env_version` | Nonempty string: effective selector |
| `acquisition` | Nonempty string: distribution or source |
| `repository` | Nonempty string: effective repository |
| `checkout_path` | Nonempty string: effective retained checkout |

Repository/path defaults are read as data from the existing parent files,
selecting only the required keys without importing a parent selector default.
Effective caller overrides retain normal precedence. Distribution uses
`repo_epics`/`path_epics_local`; source uses
`repo_epics_source`/`path_epics_source_src` plus the literal `/EPICS-env` suffix.
Validation failure produces no result. The consumer requires fresh output and
rejects absent, stale, malformed or unknown-field results.

A prepared layout requires both the valid common-default definition and
query. Malformed or incomplete prepared layouts fail without fallback. A known
legacy layout containing neither interface file may use its old literal
default for a default-only bake; a legacy override requires preparation.

Cloud checks available configuration/layout inputs before resource creation
where possible, then resolves the exact runtime inventory/host before
package/build work. It freezes that result and invocation inputs, stamps the
effective release and supplies it as both canonical and legacy input after
checking original conflicts. This does not promise every host-dependent value
can be resolved before VM creation. IOC-runner `-r` retains its meaning and no
EPICS CLI option is introduced.

The activated `app_epics` record retains schema 1 and its six required fields,
with exactly one optional final nonempty whitespace-free `requested` selector.
Requested intent remains independent of actual commit, tag and dirty state.
Only the distribution repository and `https://github.com/jeonghanlee/EPICS-env`
are accepted for EPICS. Existing IOC-runner handling and unrelated-application
extra-field refusals remain in force.

The validator retains zero-argument and four-argument forms. Zero arguments use
only the fixed repository mapping to `/opt/epics` or
`/opt/epics-env-src/EPICS-env`. An explicit EPICS checkout takes precedence and
must pass actual origin/commit/state/tag comparisons. No checkout path or
command comes from manifest text.

Standalone installation does not fabricate a bake manifest. An absent
manifest is reported as provenance unavailable; recorder status 0 alone cannot
establish recorded provenance. Existing historical bake headers stay intact.
With a manifest, distribution records after actual checkout and source records
only after native completion or verified unchanged reuse.

Source reuse is controlled by root-owned `/var/lib/epics-env/build-state`,
mode 0644 below a root-owned 0755 directory. Strict literal fields are
`build_state_schema=1`, `requested`, `source_commit`, `install_root`,
`build_flavor` and `activation_path`. Missing, duplicate, unknown or malformed
fields are refused; the file is never sourced or evaluated. Completion is
written atomically after native `make check.env` succeeds and before the
sentinel. Reuse must match actual retained checkout and installed activation
identity. Unknown/mismatched state refuses replacement build work, with no
automatic rebuild, force option or silent migration. This operational control
record is separate from bake provenance.

## Consequences

The compatibility order is: accepted contract; actual resolver/query
preparation with old parent/producer interfaces; landed compatible cloud
consumer; activated ansible parents/producer; then one shared native bake.
Immutable preparation and real bounded query evidence precede cloud
integration. G4 closes only after the compatible consumer's actual verification
and landing are independently checked. Expanded EPICS records cannot be emitted
before that gate.

Ansible owns the shared resolver/query, parents, producer, reuse state and
canonical contract. Cloud owns its consumer, reader/caller and bake execution.
Each owner reports its own observed verification and landing. Git and resource
authority remain separate from this architecture decision.

## Alternatives Considered

Independent selector defaults are retained only for the preparation boundary;
they cannot establish the final common input. An inventory-only default would
omit standalone custom inventories. An independent provenance format is outside
the selected coordinated contract; the existing application record remains the
provenance interface.

## Verification Or Enforcement

The preparation evidence is one actual default-distribution controller query.
It does not establish source-query, parent, installation or cloud acceptance.
The canonical M3 T1-T6 plan owns the accepted 14 species syntax checks, 20 real
Ansible parent cases, existing recorder suite plus six EPICS scenarios, two
controller mutations, 13 direct role applications and one native joint bake on
a fifth fresh guest. Cloud owns its existing suite once, 14 added validator
invocations and nine selector/layout cases. Native results, missing evidence
and failed outcomes remain distinct; no automatic rerun is implied.
