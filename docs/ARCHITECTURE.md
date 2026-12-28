# ansible-provision Architecture

## 1. Overview

Ansible-based Linux system unification baseline for Rocky 8 and Debian 13.
The repository installs common operating-system services and validates EPICS
operation above that baseline. The first-pass validation environment uses
`cloud-provision` VMs, but VM lifecycle is not owned by this repository.

---

## 2. Provisioning Flow

```
[ cloud-provision ]
     |
     | VMs running, SSH accessible through the example lab inventory
     | Static IPs assigned outside this repository
     |
     V
[ ansible-provision ]
     |
     | species assembly (playbooks/species/<species>.yml)
     |   = operator playbooks imported in the operator definition's order
     |     (cloud-provision docs/IMAGE_WORKFLOW.md is normative)
     |
     | bare       -> common
     | iocrunner  -> common, provenance, con, conserver, procserv,
     |               python, epics, iocrunner, testusers
     | iocrunner_nfs -> iocrunner + nfs_sim
     | iocserver  -> common, provenance, con, conserver, procserv,
     |               python, epics, iocrunner
     | epics_dev  -> common, python, epics_build
     | nfs_sim    -> common, nfs_sim
     | rtbase     -> common, rt
     | ethercat   -> ethercat (on the rtbase golden)
     | archiver   -> common, provenance, python, epics, java, tomcat,
     |               mariadb_uds, archiver
     | archiver_dev_uds -> common, provenance, python, epics, java, tomcat,
     |                     mariadb_uds, archiver_build
     | archiver_dev_tcp -> archiver_dev_uds with mariadb_tcp in place of mariadb_uds
     | archiver_dev_sqlite -> archiver_dev_uds with sqlite in place of mariadb_uds
     | archiver_server_sqlite -> archiver_dev_sqlite on an existing server (proxy set by its owner)
     | archiver_dev     -> deprecated alias of archiver_dev_uds
     |
     V
[ Linux nodes ready for EPICS IOC validation ]

Every operator also has its own playbook under playbooks/operators/
for a single-operator run (make op.<operator>).
```

---

## 3. Directory Structure

```
ansible-provision/
|-- Makefile                         (entry point)
|-- ansible.cfg                      (defaults: inventory, become)
|-- configure/                       (EPICS-style Makefile system)
|   |-- CONFIG / RULES               (aggregators)
|   |-- RELEASE                      (appname, species and operator lists)
|   |-- CONFIG_SITE                  (inventory path, vacua, .local override)
|   |-- CONFIG_VARS                  (ansible command variables)
|   |-- RULES_FUNC                   (dynamic target macros)
|   |-- RULES_SETUP                  (host setup, tool checks)
|   |-- RULES_ANSIBLE                (species and operator targets)
|   `-- RULES_VARS                   (env inspection)
|-- inventory/
|   |-- lab.ini                      (host-free lab group relationships)
|   `-- group_vars/
|       |-- all.yml                  (values shared by more than one operator)
|       |-- archiver_dev_uds.yml     (archiver species group; socket-only MariaDB)
|       |-- archiver_dev_tcp.yml     (loopback-TCP MariaDB)
|       |-- archiver_dev.yml         (deprecated alias of archiver_dev_uds.yml)
|       |-- archiver_dev_sqlite.yml  (archiver_db_backend: sqlite)
|       |-- archiver_server_sqlite.yml (existing general server: system-only proxy scope, SQLite, source pins)
|       |-- debian12.yml             (epics_os_dir: debian-12)
|       |-- debian13.yml             (epics_os_dir: debian-13)
|       |-- rocky8.yml               (epics_os_dir, rocky 3.9 python overrides)
|       |-- rocky10.yml              (epics_os_dir: rocky-10.2)
|       |-- ubuntu24.yml             (epics_os_dir: ubuntu-24.04)
|       `-- ubuntu26.yml             (epics_os_dir: ubuntu-26.04)
|-- playbooks/
|   |-- operators/                   (one playbook per operator, 21, and the deprecated mariadb alias)
|   |-- queries/                     (controller-only internal interfaces)
|   `-- species/                     (one assembly per species, 13, and the deprecated archiver_dev alias)
`-- roles/                           (operator roles, internal epics_release and optional proxy_check)
    |-- common/      rt/          provenance/  python/
    |-- proxy/       epics/       epics_build/
    |-- epics_release/               (shared read-only selector; prepared query use)
    |-- procserv/    conserver/   con/         java/        tomcat/
    |-- nfs_sim/     iocrunner/   testusers/   ethercat/
    |-- mariadb_uds/ mariadb_tcp/ sqlite/      archiver_build/
    |-- archiver/                    (checksum-pinned native distribution)
    `-- proxy_check/                 (optional read-only precondition, not wired in)
```

---

## 4. Inventory and Network

`inventory/lab.ini` owns stable group relationships and contains no host
rows. `cloud-provision/bin/generate_ansible_inventory.bash` receives the actual
VM name, resolved IPv4 address, OS selector, and species and writes a
temporary host inventory. Ansible receives both sources, so group variables
remain in this repository while VM identity remains owned by cloud-provision.

Production and site deployments may provide a complete inventory instead.

**Inventory groups:**

| Group | Members |
|---|---|
| `vacua` | Parent of the six vacuum groups |
| `debian12`, `debian13`, `rocky8`, `rocky10`, `ubuntu24`, `ubuntu26` | Generated hosts of that vacuum |
| `iocrunner`, `iocrunner_nfs` | Generated ioc-runner bake hosts, per golden flavor |
| `epics_dev` | Generated EPICS build hosts |
| `nfs_sim` | Generated NFS-simulation hosts |
| `rtbase` | Generated `debian13-rtbase` bake hosts |
| `ethercat` | Generated `debian13-ethercat` runtime hosts |

---

## 5. Role Architecture

The raw-task house conventions (set -e, trailing assertions, quoted
heredocs, sentinel changed_when, validated atomic writes) are codified
in [`RAW_STYLE.md`](RAW_STYLE.md); roles below follow them.

### Proxy Precondition

The `proxy` role is the optional `P_proxy` precondition, applied before
`P_common` and every fetch on a site that reaches the network only through a
proxy. It does not reimplement the proxy artifact set: it streams the
single-authority `bin/proxy_contract.bash` from the control-host
cloud-provision checkout to the target and runs it in reconcile mode.

```
raw shell (root):
  stage /run/cloud-provision/proxy_contract.bash (0700)
    │
    ├── /run/cloud-provision/proxy-contract.input (0600)
    │     selected schema / proxy_url=<injected> / script_sha256=<staged hash>
    │
    └── /bin/bash -p proxy_contract.bash reconcile
          (self-hash guard; OS detected by the contract)
```

The proxy URL is never committed; it is injected per host (`-e proxy_url=` or a
site override) and the role fails when it is unset. `proxy_scope` defaults to
`cloud`: schema 1 retains the producer's cloud artifact set. `general-server`
selects schema 2 with the explicit `scope=general-server` input field and the
producer's six system artifacts on Rocky Linux 8.10. It requires no VM account
and excludes account and SSH changes. The producer's ADR-20260820 defines both
artifact sets. Golden-mode seal stays on the
cloud-provision bake side; this role is the Live/Instant reconciliation path.
Every application checks the complete artifact set, including when the profile
marker already exists. Missing artifacts and managed content or metadata drift
are repaired; safe shared modes and unrelated bytes are preserved.

The caller quotes the URL as shell data, validates root-owned staging parents
and control files before writing, and stages the script and schema input with
atomic renames. Existing unsafe staging state fails instead of being repaired.
CLI stdout and stderr are captured separately in a private target workspace;
only a zero exit status and one valid result for the selected schema and scope produce the
`changed` or `unchanged` sentinel. The sensitive raw task uses `no_log`.
`proxy_force` remains accepted for existing callers; an identical application
reports unchanged with either value. Other configuration writers must be
excluded while reconciliation runs, as required by the producer contract.

The `archiver_server_sqlite` assembly imports `archiver_dev_sqlite.yml` after
a read-only prerequisite play. Its group variables select the system-only
proxy scope, SQLite backend, full source pins, and an explicit site checkout
owner. The server owner sets the proxy configuration directly; the assembly
neither writes nor checks it, and `archiver_build` keeps its own precondition
that a proxied host carries `/etc/maven-proxy-settings.xml`. Runtime
membership in `rocky8` and `archiver_server_sqlite` supplies both OS and group
variables.

The optional `proxy_check` role is a read-only proxy readiness gate that is not
part of the assembly. It is added to the playbooks only when a site needs it:

```
control host                                    target (root, /bin/bash -p)
  proxy_contract.bash (pinned SHA-256)  ──raw──▶  /run/proxy-check.XXXXXX/script (0700)
                                                   │ source hash == pinned value
                                                   └── script check --input-fd 3 3< <private input>
                                                         exit 0 ready │ 2 needs-change │ 1 refused
fixed result line  ◀──────────────────────────  proxy_check status=<s> detail=<token>
```

The raw task runs with `check_mode: false`, `changed_when: false`, and `no_log`;
only a validated fixed line is shown.
The group sets `common_manage_sudo=false` to preserve the existing sudo policy
and `chrony_ptp_kvm=false` to omit VM clock setup and synchronization waits.

### Build Pattern

`con`, `procserv`, `conserver` follow an identical raw
pattern (a single `ansible.builtin.raw` block; there is no
ansible-level block/always structure):

```
raw shell (root) streams roles/common/files/source-build.bash:
  path_<tool>_src empty
    mktemp -d build workspace (EXIT trap removes it on success or failure)
    git clone → checkout requested ref when set → make targets → install
  path_<tool>_src set (the source stays there)
    absent: the owner of the nearest existing parent directory clones it
    present: ref set, the owner fetches and checks it out; ref empty, built as is
    upstream source already fetched by make init is kept, with its edits;
      after the repository version changes, the run stops until it is removed
    the owner builds, root installs
    the owner steps run through sudo, which may drop the caller's proxy
      variables; a proxied host needs the proxy in system settings
      (the proxy operator)
  installed binary confirmed with test -x
  install record /usr/local/share/source-build/<tool> (repository, commit,
    checksums), written by a temporary build: while it matches the requested
    commit and the main program of the tool (conserver: conserver and
    console), the run builds nothing and reports ok; otherwise it builds and
    reports changed; remove the record to build again; a kept source is
    always built
```

### EPICS Release Query

The internal `epics_release` role owns a literal default `1.5.0` and the
canonical `epics_env_version` default expression with `epics_env_tag` fallback.
It validates effective inputs through normal Ansible precedence and refuses
empty, whitespace-containing or conflicting selectors without setting a cached
host fact.

`playbooks/queries/epics_release.yml` loads that role against exactly one host
from the caller's ordered inventory sources. It runs assertions on the
controller and delegates the sole result write to the controller with
privilege escalation disabled. It gathers no facts or guest data.

```text
Ordered inventory + selected host + supported caller variables
  -> actual epics_release role and read-only guard
  -> effective repository/path, using only needed parent-default data
  -> private controller JSON result, mode 0600
```

The query accepts `epics_release_acquisition=distribution|source` and
`epics_release_output_path`. Distribution selects `repo_epics` and
`path_epics_local`; source selects `repo_epics_source` and
`path_epics_source_src` plus `/EPICS-env`. Parent defaults are parsed as data
and restricted to those keys; no selector default is imported from a parent
into the resolver's variable space.

Output contains exactly integer `schema=1` and nonempty strings
`epics_env_version`, `acquisition`, `repository` and `checkout_path`.
The caller supplies fresh output, checks freshness/types/keys and freezes
inputs with the result. Failed validation produces no result.

Both application roles load `epics_release` as a dependency and have no
independent selector default. The read-only `epics_release` tag reaches only
the shared assertion and selected-value diagnostic; it performs no package,
checkout or build work. Canonical inventory/extra-vars precedence and legacy
compatibility therefore use the same real role-loading path for standalone
operators and species. EPICS Base selection is unchanged. The
[contract ADR](decisions/ADR-20261204-epics-release-contract.md) defines the
consumer-before-producer activation order.

### EPICS Provenance And Source Completion

Standalone `epics` and `epics_build` operators install the existing provenance
role before their parent role. The six required schema-1 application fields
remain; EPICS may carry one optional final nonempty whitespace-free
`requested=<selector>`. It accepts only the distribution and source EPICS-env
repositories. Requested intent is separate from actual Git commit, tag and
dirty state. Distribution records after checkout; source records after native
success or verified unchanged reuse. Manifest absence is reported explicitly
as provenance unavailable and never creates or rewrites a bake header.

The source worker checks out `refs/tags/<selector>` with exact-selector
fallback, preserving vendor acquisition and native make order. Completion is
controlled by `/var/lib/epics-env/build-state`, root:root mode 0644 below a
root:root 0755 directory. The file is literal data with exactly
`build_state_schema=1`, `requested`, `source_commit`, `install_root`,
`build_flavor` and `activation_path`. Missing, duplicate, unknown or malformed
fields refuse; the file is never sourced or evaluated.

Reuse compares that state with the requested selector, actual retained origin
and commit, selected tag/ref, build flavor, install root, and the activation
path from the retained native configuration. The activation file must exist.
An existing unknown/mismatched installation refuses before package or
replacement build work; no implicit rebuild or migration is available. A
running unit is attached only when its generated worker and state verifier
match the same request. Native completion requires trusted state plus the
post-check sentinel; broad installed-tree wildcard matching is not success.

```text
Shared selector -> read-only fresh/reuse decision
  -> fresh: detached native build -> install -> make check.env
     -> atomic build-state publication -> success sentinel
  -> unchanged: retained checkout + trusted state + activation verification
  -> actual recorder when a bake manifest exists, otherwise unavailable report
```

Operational completion state controls build/reuse. The existing application
manifest record remains provenance. Native installation, reuse/refusal and
joint-bake acceptance require their separate live evidence.

### EPICS Binary Distribution

The `epics` role clones a pre-built binary distribution (no compilation):

```
git clone --depth 1 EPICS-env-distribution -> path_epics_local
  |
  `-- deploy /etc/profile.d/epics-env.sh
        source setEpicsEnv.bash when the login shell is Bash (version + OS specific path)
```

EPICS path resolution:

```
{{ path_epics_local }}/{{ epics_env_version }}/{{ epics_os_dir }}/{{ epics_base_version }}/setEpicsEnv.bash
```

| Variable | rocky8 | debian13 |
|---|---|---|
| `epics_os_dir` | `rocky-8.10` | `debian-13` |
| `epics_env_version` | `1.5.0` | `1.5.0` |
| `epics_base_version` | `7.0.10` | `7.0.10` |

### Shared Install-Root Ownership

When `epics_install_group` is set, the `epics` role treats the install root
(`path_epics_local`, e.g. `/opt/epics`) as a group-shared tree that one server
deploys and many hosts read:

```
Prepare the install root (<group> = epics_install_group):
  chgrp <group>; chmod 2775            root:<group>, setgid
  setfacl -d -m g:<group>:rwx          default ACL (local disk)
  setfacl -d -m o::rx
  git config --system safe.directory <path_epics_local>
```

- Group members deploy through the setgid group bit and the default ACL. Git
  creates content in an ACL-bearing directory bypassing the deployer's umask, so
  the ACL grants the group write on newly cloned content — cloned files carry
  effective group `rw`, directories `rwx` — and a second deployer can update a
  first deployer's tree.
- The system-wide `safe.directory` lets any group member run git on the single
  shared repository despite git's repository-owner check. It is set only on the
  deploy server, not on read-only clients.
- `o+rx` lets any account, including the `ioc-srv` service account, read and
  traverse the tree to link against its shared libraries.

Deployment (`git clone`/`pull`) runs on the one host that owns the local
filesystem — the NFS server when the tree is exported. Other hosts mount it
read-only. Default ACLs apply only on local disk; a tree that is itself an NFS
mount cannot carry them and relies on the setgid group and a group-write umask
(`002`).

Site prerequisites (owned by the site provisioning record in
`server-configuration`, not this role):

| Prerequisite | Why |
|---|---|
| Consistent `<group>` GID on every host | An NFS-shared tree resolves group ownership by GID; a mismatched GID breaks group access on clients |
| `root_squash` export pins deploy to the fs server | Client root is squashed, so git writes must run on the filesystem-owning server |
| NFSv4 idmapping domain consistency | Mismatched idmapd domains render owners as `nobody` |
| World-readable tree | `o+rx` exposes the EPICS tree to every user on every client; accepted because the environment is not secret |

### EPICS-env Source Builds

`epics_build` runs through the `epics_dev` species assembly on dedicated
build hosts. It installs vendor libraries inside the EPICS-env release tree
before building EPICS Base and the EPICS-env module set, which includes the
AreaDetector modules (ADCore, ADSimDetector, ADGenICam, ADVimba).

```
operators/epics_build.yml
  |-- package automation
  |-- uldaq and open62541 -> <release>/vendor
  `-- EPICS-env -> /opt/epics/<version>/<os>/<base>
```

The `internal` flavor uses the normal build target. The `gz` flavor selects
the reduced-debug build target. The role detects an installed result and skips
it on a repeated run.

### ioc-runner Infrastructure

The `iocrunner` role sets up system-wide IOC management:

```
setup-system-infra.bash --full
  ├── groupadd ioc
  ├── useradd ioc-srv (nologin, isolated)
  ├── mkdir /etc/procServ.d (2770, root:ioc)
  ├── /etc/sudoers.d/10-epics-ioc (systemctl epics-@*.service)
  └── /etc/systemd/system/epics-@.service (procServ template)

ioc-runner CLI install
  ├── clone epics-ioc-runner → {{ path_ioc_runner_root }}/epics-ioc-runner
  ├── copy bin/ioc-runner → /usr/local/bin/
  ├── inject git hash + build date
  ├── copy completion → /etc/bash_completion.d/
  └── verify ioc-runner -V, list -vv, and inspect help

mkdir /opt/epics-iocs (2775, root:ioc, default ACL g:ioc:rwx)
mkdir /opt/epics-pvinfo{,/env,/names} (2775, root:ioc, default ACL g:ioc:rwx)
usermod -aG ioc {{ epics_ioc_engineers }}

gpasswd -d {{ epics_ioc_engineers_removed }} ioc
  (only when the removed list is nonempty; an entry in both lists stops
   the run; a member that is neither listed nor removed is reported and kept;
   a process started before the removal keeps the group until it ends)
```

### NFS root_squash Simulation

`nfs_sim` is applied through `operators/nfs_sim.yml`, inside the
`nfs_sim` and `iocrunner_nfs` species assemblies. The role reproduces
the production NFS root_squash environment on a single host, so
that epics-ioc-runner install and build flows can be exercised
against the same permission shape they meet in deployment:

```
install nfs-utils / nfs-kernel-server
  │
  ├── /srv/nfs/simulation/vmadmin/gitsrc  (export source, vmadmin:vmadmin)
  │
  ├── /etc/exports.d/nfs_sim.exports
  │     127.0.0.1: rw,sync,root_squash,no_subtree_check,fsid=10
  │
  ├── /home/nfs/simulation/vmadmin/gitsrc (mount point, fstab persistent)
  │     127.0.0.1:/srv/... nfs rw,soft,_netdev
  │
  └── ~vmadmin/gitsrc-nfs-sim -> /home/nfs/simulation/vmadmin/gitsrc
```

After application, root-owned operations under the lab user's
`gitsrc-nfs-sim` symlink are squashed to nobody by the kernel NFS client
over the loopback mount, with no second host required. The regular
iocrunner path keeps the local source root from `path_ioc_runner_root`.
The nfs_sim operator deliberately runs NO ioc-runner pass over the mount:
the playbook runs become-root, and under root_squash the root principal
cannot read, traverse, or execute inside the 0750 vmadmin-owned export —
that is the fixture working as designed, so root-principal in-place
validation is impossible by construction (3ea5c20). Consumer-side
coverage (tar-push + suite flow in epics-ioc-runner) owns validation
over this topology. `nfs_sim_namespace`, `nfs_sim_user`, and
`nfs_sim_group` are validation defaults and may be overridden in site
or lab overlays.

### Module-Use Boundary (EtherCAT exception)

Dual-OS roles and every bake-path role are raw-only: the Rocky 8
targets cannot support Python-backed ansible modules (the platform
constraint behind this repository's raw style). The Debian-13-only
LIVE validation role `ethercat` is the sole exception — it may use
target-side modules (`copy`) because its hosts boot a Debian 13 image
where target Python is guaranteed, and it never runs on the bake path
(the `rt` operator on the pristine rtbase build host stays fully
raw). New roles follow the same rule: raw-only unless the role is
Debian-13-live-only, and never modules on a bake path.

The MariaDB account task, like every other task here, is an ordinary raw
task: its password is made and kept in a root-only file on the target and
passed to the client on stdin, so no credential travels from the control host.

---

## 6. OS Differences

| Concern | Rocky 8 | Debian 13 |
|---|---|---|
| Package manager | `dnf` | `apt` |
| Task file    | `redhat.yml` | `debian.yml` |
| SSL headers  | not explicitly listed (arrive transitively; parity with Debian is an open item) | `libssl-dev` |
| EPICS os dir | `rocky-8.10` | `debian-13` |
| EPICS repo   | `EPEL + PowerTools` required | standard apt |
| Python pip   | `pip3.9` (system-wide)   | apt packages + `pip3 --break-system-packages` (EPICS only) |
| sudo secure_path | drop-in adds `/usr/local/{sbin,bin}` | default already includes `/usr/local` |
| Firewall | firewalld enforced, EPICS CA/PVA ports opened | no packet filter installed — permissive by design on the isolated lab NAT |

---

## 7. Site-Overlay Contract

There are TWO independent override planes; a value is reachable only
from its own plane. The Make plane cannot set an Ansible variable.

**Make plane** - `configure/CONFIG_SITE.local` (and `RELEASE.local`):
overrides `INVENTORY`, `PLAYBOOK_DIR`, `OS_GROUPS`, `NODE_IDS`,
`VM_PREFIX`, and the playbook topology lists. Two search locations,
later include wins: `$(TOP)/../CONFIG_SITE.local` (out-of-tree - the
recommended home for anything naming site identity) then
`$(TOP)/configure/CONFIG_SITE.local`. These files are gitignored;
never commit them.

**Ansible plane** - group_vars edits, a custom inventory, or
`ANSIBLE_OPTS='-e key=value'`: reaches users, paths, repos, package
lists, NTP servers. Caveat: Ansible loads group_vars from the
INVENTORY FILE'S directory - an out-of-tree custom inventory silently
loses every baseline variable under `inventory/group_vars/`. A custom
inventory must either live under `inventory/` next to the shipped
group_vars or carry its own complete group_vars tree.

**Intended site override points** (and their plane):

| Value | Plane / home |
|---|---|
| `INVENTORY`, `RUNTIME_INVENTORY`, `VM_PREFIX`, topology | Make / CONFIG_SITE.local |
| `ntp_servers` | Ansible / group_vars/all.yml |
| `epics_ioc_engineers` | Ansible / group_vars/all.yml |
| `path_ioc_runner_root` | Ansible / group_vars/all.yml (derived from `epics_ioc_engineers[0]`) |
| `epics_ioc_engineers_removed` | Ansible / `roles/iocrunner/defaults/main.yml` (empty default changes nothing; a name here is taken out of the ioc group, and a name in both this and `epics_ioc_engineers` stops the run) |
| `nfs_sim_user` / `nfs_sim_group` / `nfs_sim_namespace` | Ansible / roles/nfs_sim/defaults (override via inventory vars) |
| `epics_env_version` / `epics_env_tag` | Ansible / shared `roles/epics_release/defaults/main.yml`; canonical input with legacy fallback, consumed by both parent dependencies and the query |
| `epics_base_version` | Ansible / `roles/epics/defaults/main.yml` |
| `chrony_*` (`driftfile`, `makestep`, `rtcsync`, `logdir`, `minpoll`, `maxpoll`, `keyfile`, `leapsectz`, `ptp_kvm`) | Ansible / group_vars/all.yml (empty poll/keyfile/leapsectz omit the directive; `ptp_kvm` false stops adding the KVM PTP refclock and leaves its module and udev files in place) |
| `path_con_src` / `path_procserv_src` / `path_conserver_src` | Ansible / group_vars or `-e` (default empty in the role defaults; empty builds in a temporary directory; a path keeps the source, and its owner is trusted with root; a path that others can write is refused) |
| `con_version` / `procserv_version` / `conserver_version` / `ioc_runner_version` | Ansible / group_vars/all.yml (branch, tag, or commit; empty clones default HEAD) |
| `repo_epics` / `epics_install_group` | Ansible / group_vars/all.yml (empty group leaves the install root owned by the IOC engineer) |
| `epics_clone_mode` | Ansible / group_vars/all.yml (default `minimal` is a shallow single-OS checkout for a Docker or single-OS host; `full` on a production NFS server clones every OS tree under the pinned version) |
| `epics_ca_zone` / `epics_pva_zone` | Ansible / group_vars/all.yml (empty opens the EPICS ports in the default firewalld zone; a named zone must already exist and is never created by the role) |
| `epics_ports_removed` | Ansible / group_vars or `-e` (the default in `roles/epics/defaults/main.yml` closes 5065/tcp in the default zone and 5076/tcp in the PVA zone, and a site value replaces that list; each entry is `{zone, port}`, the port written as `5065/tcp` and an empty zone being the default zone; only listed ports are closed, other open ports in those zones are reported and kept, and a port that is also opened stops the run before any port is opened or closed, firewalld being installed and enabled by then; ports opened through a firewalld service are not affected) |
| `runtime_python_alts` | Ansible / group_vars per OS (RedHat family; `name -> path` pairs set via alternatives, each applied only where its group exists; `rocky8.yml` adds `python3` -> `/usr/bin/python3.9`) |

**Identity invariant** (must hold; only partially derived): the SSH
user (`ansible_user`), the first IOC engineer
(`epics_ioc_engineers[0]`), and the NFS simulation owner
(`nfs_sim_user`) are the same account on the lab, and
`path_ioc_runner_root` lives under that account's home. Overriding one
without the others fails late (clone/chown into the wrong home).

**Known consumers that bypass the Make plane**: `ansible.cfg` selects
`inventory/lab.ini` for stable group relationships. The cloud-provision
bake and EPICS-env scripts pass that file plus one generated inventory for
each actual VM. Direct CLI use must do the same.

| Scope | File | Contents |
|---|---|---|
| Public baseline defaults | `group_vars/all.yml` | package lists, public GitHub repos, pool NTP |
| Validation defaults | `group_vars/all.yml`, `roles/nfs_sim/defaults/main.yml` | EPICS versions, ioc-runner source root, NFS simulation namespace |
| Lab defaults | `inventory/lab.ini`, `group_vars/all.yml` | group relationships and example IOC engineer user |
| OS defaults | `group_vars/<vacuum>.yml` | `epics_os_dir` (EPICS binary directory selector); `epics_os_packages` (EPICS OS build dependencies, mirrored per vacuum from cloud-provision `configure/epics-packages`); OS python package lists |
