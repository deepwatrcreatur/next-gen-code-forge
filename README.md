# The Post-SSH Forge: Unifying Code Hosting, Copy-on-Write Sandboxes, and Peer-to-Peer Agent Sessions

> **Read the formatted web essay:** [https://deepwatrcreatur.github.io/next-gen-code-forge/](https://deepwatrcreatur.github.io/next-gen-code-forge/)

*How combining Jujutsu (`jj`), Btrfs copy-on-write workspaces, Rex's persistent terminal server, and Iroh’s QUIC networking turns a passive Git host into a live, distributed execution fabric.*

---

## I. The Accidental Split Between Code, Compute, and Connection

Modern software development is awkwardly fractured across three separate systems stitched together with thirty-year-old glue. First, a **code host** (GitHub, GitLab, Forgejo) stores static Git text and reacts to pushes by booting cold CI containers. Second, **remote execution** relies on SSH piped into `tmux`—or proprietary cloud devboxes that lock your compute inside one vendor’s datacenter. Third, a **private overlay network** (Tailscale, corporate VPNs, or bastion hosts) tries to make laptops, home workstations, and cloud runners reachable across NATs and firewalls.

For human-speed, single-branch development, that seamy stack was tolerable. The arrival of parallel AI coding agents has blown it wide open. When a single engineer routinely supervises five or ten concurrent sessions across a laptop, a home Linux server, and an on-demand GPU instance, every legacy compromise hurts at once: cold-starting containers burns minutes rebuilding `target/` or `node_modules/`; TCP-bound SSH connections freeze or die across Wi-Fi and cellular handoffs; Git’s detached HEADs and blocking merge conflicts derail autonomous workflows; and agent orchestrators like Herdr still depend on manually enrolling each machine into a Tailnet and piping sessions over SSH.

This essay examines what becomes possible if a successor to GitHub is designed from first principles around four composable primitives: **Jujutsu (`jj`)** for revision control, **copy-on-write filesystems (Btrfs)** for instant warm isolation, **Rex** for durable terminal and agent state, and **Iroh** for peer-to-peer QUIC networking.

---

## II. Unbundling SSH: Why Transport and Terminal State Belong Apart

SSH, designed in 1995, is a **monolith bundling six separate responsibilities** into one protocol: encrypted multiplexed transport, reachability, cryptographic peer authentication, user authorization/PAM integration, PTY/command execution, and file or port tunneling.

The sharpest criticisms of `sshd` target that bundling:

- **Privileged attack surface:** A C daemon listening on port 22, linked against PAM and system libraries (memorably underscored by the `xz-utils` backdoor targeting `sshd` via `libsystemd`/`liblzma`).
- **TCP fragility and head-of-line blocking:** IP-bound connections break on network roaming, and one dropped packet stalls every multiplexed channel.
- **Ephemeral session state:** Nesting `tmux` inside SSH creates double-parsing, scrollback/clipboard quirks, and awkward device handoffs.
- **Coarse, static trust:** `authorized_keys` files lack clean revocation and grant all-or-nothing shell access rather than scoped capabilities.

Mitchell Hashimoto’s **Rex** (Superlogical) illustrates the power of unbundling. Built on `libghostty`, Rex puts a userspace server daemon (`rex-server`) in charge of durable PTYs and replaces the entire SSH verb set—interactive sessions, structured JSON execution (`rex run`, `rex capture`, `rex wait`), native file transfers (`rex cp` and drag-and-drop), automatic port forwarding (`rex forward open`), and standardized agent state protocols (**OSC 7501** and **OSC 7577**).

Crucially, Rex refuses to invent its own auth system: it listens locally on a Unix socket/named pipe and delegates caller identity entirely to the transport layer (an embedded Tailscale node by default, or SSH). That clean seam already allows swapping transports—demonstrated in practice by `rex-iroh`, which tunnels Rex over Iroh peer-to-peer QUIC streams.

| SSH Responsibility | QUIC | Iroh | Tailscale | Rex |
| :--- | :--- | :--- | :--- | :--- |
| **1. Encrypted multiplexed transport** | Yes (UDP + TLS 1.3) | Yes (built on QUIC) | Yes (WireGuard L3) | No (delegates) |
| **2. NAT traversal & reachability** | No | Yes (hole-punch + relays) | Yes (WireGuard + DERP) | Via embedded Tailscale |
| **3. Cryptographic peer identity** | Needs PKI | Yes (Ed25519 `EndpointId`) | Yes (node + SSO) | No (delegates) |
| **4. Authorization & revocation** | No | Keys only | Yes (ACLs & SSO) | No (delegates) |
| **5. Durable PTYs & remote exec** | No | No | Tailscale SSH only | Yes (native + OSC 7501) |
| **6. Blobs, files & app subsystems** | Framing only | Yes (ALPN + `iroh-blobs`) | BYO over IP | Yes (`rex cp` / forward) |

### Answering the Pragmatic Skeptic: "What if SSH Only Syncs State?"

For a single developer or small team talking to a few static, already-reachable boxes, running state sync over `ssh://` works fine—and a next-gen forge should support SSH as an optional day-one transport. Where SSH breaks down even with zero TUI streaming is everything beyond the static-server regime: **NAT traversal for BYO-compute**, **TCP head-of-line blocking** when tiny RPCs share a pipe with huge build caches (plus roaming disconnects), **multi-peer BLAKE3 blob sync**, and **code-object capability authorization** rather than coarse Unix user accounts.

---

## III. Iroh vs. Tailscale: Why Context Determines the Winner

Iroh is not strictly better than Tailscale in every context—they make opposite bets on who owns identity and operations:

- **What Tailscale provides that Iroh leaves out:** SSO integration (Okta, Google, GitHub, Passkeys), centralized ACLs and audit logs, human-readable MagicDNS names with trusted Let's Encrypt certs, whole-OS Layer-3 routing for legacy protocols, and **one-click instant revocation** when a device is lost. For a standalone terminal app like Rex, integrating Tailscale avoids rebuilding an IdP and enterprise control plane.
- **Where Iroh beats Tailscale:** Cross-org and ad-hoc collaboration without sharing a VPN, zero-clutter ephemeral `EndpointId`s for short-lived agent sandboxes, true QUIC application-level multiplexing via ALPN (combining terminals, `iroh-blobs`, `iroh-gossip`, and `iroh-docs` on one connection with no TCP head-of-line blocking), and zero third-party SaaS lock-in.

---

## IV. The Pivot: The Code Forge as Control Plane & Human-Delegated Authority

Every capability Tailscale provides and Iroh lacks is **something a code hosting platform already has to build anyway**: user accounts, SSO, org hierarchies, RBAC, instant offboarding, audit logs, human-readable names (`acme/api`, `pr/412`, `ws/alice-auth`), and global edge infrastructure.

When a GitHub successor adopts Iroh + Rex, the forge becomes Iroh’s control plane—and upgrades security from **machine-scoped networking** (*"Can Alice reach `build-box-3`?"*) to **code-object-scoped capabilities** (*"Alice can review `acme/api` PR #412 → mint a 15-minute signed capability token granting access to the exact Rex session and Btrfs/`jj` snapshot for PR #412, and nothing else on the host"*).

### Humans Are the Unit of Management—Not Machines, and Not "Agents on the Org Chart"

In a five-person startup, SSH’s machine-bound identity (`alice@build01`) feels fine because machine identity is a workable proxy for human accountability. That proxy breaks once one host runs hundreds of forked agents across multiple contributors. Equally broken is the "X for Agents" instinct of giving every agent a permanent org-chart seat or bot account. As Mike Hostetler put it in [a December 2026 thread on X](https://x.com/mikehostetler/status/2132191408228294662):

> **1/** Stop putting humans and agents on the same playing field. Business friends pitch me on "X for Agents" regularly... assuming an "Agent" is an independent participant managed like hiring an employee. Wrong.
>
> **2/** The fundamental mistake is assuming an agent is a bounded unit of management. I can create an agent, modify it 100 times, fork it into 1,000 concurrent instances and discard them all before lunch. What exactly are you managing?
>
> **3/** **Humans are the unit of management. Agents are a means of executing delegated work.** A human should be accountable for what an agent is authorized to do, under what conditions, and with what consequences. Think SOX controls.
>
> **4/** Give me an org chart of accountable humans and a map of the authority they've delegated to software. That's something I can govern, audit, measure and manage risk against. Why does the agent need a seat on the org chart?
>
> — *Mike Hostetler (`@mikehostetler`), [Dec 13, 2026](https://x.com/mikehostetler/status/2132191408228294662)*

Anchoring authorization in a **human-rooted cryptographic delegation chain** solves both problems at once:

```text
Accountable Human (SSO / Root Ed25519) -> Bounded Task Capability (PR #412, 30m TTL) -> 1..N Ephemeral Agent Keys (Iroh EndpointId)
```

Forking an agent 1,000 times before lunch creates zero org-chart bloat, zero `authorized_keys` churn, and zero VPN node sprawl—while every commit, blob, and Rex transcript remains cryptographically attributable to the accountable human, and revoking that human or delegation cuts off all 1,000 instances at once.

Unlike centralized cloud devboxes (e.g., Codespaces), Iroh makes **Bring-Your-Own-Compute** first-class: home workstations, on-prem GPU clusters, and cloud spot VMs all connect symmetrically into the same forge—direct peer-to-peer QUIC when possible, stateless edge relays when behind strict NAT, zero open ports, no Tailscale required.

### Where Enterprise Secrets Vaults & SSH CAs (Like Infisical) Still Fit

Tools like **Infisical** (or HashiCorp Vault and Teleport) solve static SSH key sprawl with short-lived SSH certificates, *Machine Identities*, and proxies like *Agent Vault*. A post-SSH forge **displaces Infisical’s SSH CA and Machine Identity boilerplate for code, sandboxes, and devboxes**, but **does not displace Infisical as an enterprise secrets vault** (maintaining separation of duties for production credentials):

| Concern | Post-SSH Forge (Capability CA) | Infisical / Enterprise Vault |
| :--- | :--- | :--- |
| **Repos, `jj` trees, Btrfs sandboxes, Rex panes, BYO hosts** | **Owned** — scoped Iroh capability certs (displaces SSH CA here) | Not needed |
| **Ephemeral agent forking & attribution** | **Owned** — human-rooted delegation (`Alice -> PR #412 -> 1..N keys`) | Avoids per-agent Machine Identity sprawl |
| **Production & third-party secrets** (DBs, cloud IAM, SaaS) | Never stored in forge or build MicroVMs | **Owned** — master vault, rotation, compliance |
| **External API proxying for agents** (staging DB, Jira) | Mints signed human-delegated task claim | **Owned** — *Agent Vault* proxies secrets outside MicroVM |
| **Non-forge legacy infrastructure** (prod bastions, switches) | Out of scope | **Owned** — short-lived SSH CA & PAM |

Together, the forge authenticates to Infisical with a human-delegated task claim (*"SSO-verified Alice delegated read-only staging DB access to PR #412 for 20 minutes"*), so Infisical logs **Alice**—not an anonymous bot account—in the SOX audit trail and injects credentials outside the untrusted agent MicroVM.

---

## V. Beyond Git at Agent Scale: Anthropic’s Scion, Jujutsu, and Copy-on-Write

In October 2026, Anthropic illustrated where Git breaks under agent concurrency: daily monorepo merges surged from 2,500 to over **30,000 per day**, with ~100 GB history, 25+ GB working trees, and ~**25 million CI checkouts per day**. Anthropic replaced Git internally with **Scion** (and *Antique* for review)—an always-online, server-centered VCS with regional object caches, on-demand virtualized checkouts, and server-side merges.

Does Iroh solve Scion’s problem? **Partially—and paired with `jj`’s pluggable backend and Btrfs CoW, it outlines an open-source "Scion for everyone else":**

- **What Iroh solves:** BLAKE3 `iroh-blobs` replaces chatty Git packfile negotiations with decentralized regional/peer object caching—fetching only missing tree and file hashes from nearby peers.
- **What Btrfs CoW solves:** Millisecond `btrfs subvolume snapshot` (or `cp --reflink=always`) clones warm trees *including* `target/`, `node_modules/`, and `.venv/` with near-zero extra disk blocks. Local macOS tools like `clove.fast` (using APFS `clonefile(2)`) already prove developer demand for 1-second warm worktrees, though local laptop clones alone lack MicroVM isolation, `jj` semantics, and multi-machine federation.
- **What Jujutsu (`jj`) solves:** Automatic working-copy snapshots, immutable **Change IDs**, an undoable operation log, **first-class conflict objects**, and a **pluggable storage backend** (proven at Google atop Piper) capable of speaking to an `iroh-blobs` store instead of requiring full local Git clones.
- **What Iroh alone does *not* solve:** Extreme 30,000-merges/day monorepos still require **virtualized/on-demand checkouts** (FUSE/EdenFS-style materialization) and **server-side speculative merge queues** on the forge.

---

## VI. Six Emergent Possibilities

1. **Zero-Cold-Start CI & Streaming PTYs:** Pushing a `jj` change snapshots a warm Btrfs tree, runs tests in milliseconds, and streams the live PTY straight into your local Rex window over Iroh QUIC.
2. **"Fork This Live Agent" Checkpoints:** Every milestone binds a `jj` Change ID, a CoW filesystem snapshot, and an immutable Rex transcript (`iroh-blob`). Reviewers fork a live agent at turn 12 with warm build state intact rather than commenting on dead diffs.
3. **Conflict-Tolerant Agent Swarms:** Fan out parallel agents across heterogeneous machines; speculatively merge overlapping edits inside `jj` with conflicts preserved as data; sync build caches P2P via BLAKE3 `iroh-blobs`; let a synthesizer agent or human resolve cleanly.
4. **Zero-Admin Ephemeral Compute:** Spot VMs boot with a short-lived forge-signed capability cert, join `iroh-gossip`, stream `OSC 7501` status into your inbox, push signed `jj` commits back, and vanish—no manual machine registration or VPN clutter.
5. **Cryptographic Agent Provenance:** Delegated per-session Ed25519 sub-keys cryptographically bind every agent-authored commit to the authorizing human, sandbox host, and BLAKE3 hash of the full Rex transcript.
6. **Local-First Multiplayer Development:** With cached short-lived certs, `jj`’s CRDT-like operation log, and direct LAN/WAN Iroh QUIC, developers keep syncing code and sharing live terminal panes even if the central forge is unreachable.

---

## VII. Supply-Chain Security: The Double-Edged Sword of BYO-Compute

Recent 2025–2026 GitHub Actions supply-chain attacks—including `tj-actions/changed-files` (CVE-2025-30066, scraping runner memory/secrets into public logs), the self-replicating **Shai-Hulud** npm/CI worm, **GhostAction**, and `pull_request_target` ("pwn request") hijacks—highlight a sharp distinction between **naive** and **sandboxed** BYO-compute:

- **Why naive BYO-compute is worse than GitHub CI:** GitHub-hosted runners are at least ephemeral VMs destroyed after each job. Persistent self-hosted runners inside your LAN or VPC turn a single poisoned dependency into **cross-job persistence**, **lateral movement** into internal databases/SSH keys, and **warm-cache poisoning** if mutable caches are shared between untrusted PRs and trusted releases.
- **How CoW + MicroVM + Iroh BYO-compute beats GitHub CI:**
  1. **Offline-by-default builds:** Pre-warmed read-only Btrfs subvolumes + BLAKE3-verified `iroh-blobs` mean test/build MicroVMs need zero outbound internet route—cutting off `Shai-Hulud`-style exfiltration and C2 at the network layer.
  2. **Instant ephemerality with one-way cache flow:** Disposable MicroVMs boot in milliseconds over throwaway writable Btrfs CoW overlays cloned from a read-only base. Only verified `main` builds ever update the base; PR overlays are destroyed immediately on exit.
  3. **No ambient secrets in runner memory:** Build sandboxes never receive raw cloud keys or broad `GITHUB_TOKEN`s (neutralizing `tj-actions`-style memory dumps). Separate trusted signing/publishing peers—or a hardware YubiKey/HSM on the host—verify BLAKE3 output hashes outside the build’s memory space.
  4. **Immutable, content-addressed pipelines:** Pinned toolchains (Nix/OCI) baked into warm CoW images plus BLAKE3 blob hashes eliminate runtime fetching of mutable `@v4` third-party action tags.
  5. **Host-side observability:** Host-kernel eBPF monitoring (Tetragon/Falco) and egress enforcement run beneath the MicroVM where a compromised build step cannot tamper with them.

| CI Execution Model | Ephemerality | Egress Control | Secret Exposure | Lateral Risk |
| :--- | :--- | :--- | :--- | :--- |
| **GitHub-Hosted CI** | High (fresh VM per job) | Weak by default (open internet) | High (in-VM env/memory + mutable tags) | Low (isolated cloud VM) |
| **Naive BYO-Compute** *(persistent runner)* | Poor (reused host state) | Often weak | Critical (cross-job theft) | Critical (LAN / VPC access) |
| **CoW + MicroVM + Iroh** *(Post-SSH Forge)* | High (throwaway CoW overlay) | Strict (offline build + ALPN-only) | Low (externalized proxy / HSM) | Low (host-enforced MicroVM) |

### Breaking the Open-Source Worm Loop—and Its Honest Limits

Pairing human-rooted delegated identity with isolated CoW MicroVMs neuters the self-replicating mechanics of npm worms like **Shai-Hulud**: workspaces never hold ambient `~/.npmrc` publish tokens or global PATs, and publishing requires *both* an offline reproducible **BLAKE3 artifact hash** and an explicit hardware-attested human (or **M-of-N quorum**) signature—closing the runner-hijack gap even in current npm OIDC Trusted Publishing.

Its honest limits remain clear: delegated identity cannot stop an intentionally malicious or long-con insider (`xz-utils` / bought-maintainer attacks, mitigated only by M-of-N quorums and audit trails); it does not neutralize malicious runtime payloads already inside a registry (which still need `--ignore-scripts`, lockfile hash pinning, and runtime sandboxing); and full ecosystem protection requires registries to retire legacy static publish tokens in favor of artifact-pinned, human-delegated attestations.

---

## VIII. The Missing Identity Primitive & The Market Opportunity

Every major identity and access vendor today—**Google/Okta**, **Tailscale**, and **Infisical**—only provides **two boxes**, and autonomous coding agents break both:

1. **Box 1: Humans (Google Workspace, Okta, GitHub SSO)** — answers *"Who is this person?"* Giving an agent Alice’s personal token hands disposable software all of Alice’s privileges and blurs human actions with 500 agents spawned before lunch.
2. **Box 2: Static Machines & Services (Tailscale nodes, Infisical Machine Identities, SSH certs, AWS IAM)** — answers *"Which host or service is calling?"* It erases the accountable human and the specific task, and breaks if you try to register a machine identity per ephemeral agent fork.

**The missing third primitive is human-rooted, task-scoped delegation:** `Accountable Human (Alice) -> Specific Work Object (PR #412) -> Bounded Constraints (20m TTL, branch-only) -> Disposable Software (Agent fork #37 of 1,000)`. Google/Okta doesn't know PR #412; Tailscale only knows the host; Infisical only knows the secret being requested.

**Only the code host** sits at the exact junction of the **human org chart**, the **live work graph**, and the **execution fabric**. Owning this delegation chain unlocks three concrete market opportunities:

1. **The CISO & SOX Enterprise Wedge:** Unblocks enterprise AI coding adoption by turning every agent commit, sandbox run, and external secret request into a cryptographically verifiable, instantly revocable delegation from an accountable human.
2. **Consolidating a Five-Tool Stack (With BYO-Compute Economics):** Replaces GitHub + cloud CI/devboxes + Tailscale/Teleport + agent multiplexers + CI runtime security add-ons with one fabric—while letting orgs run agent swarms safely on their own hardware.
3. **Becoming the Universal Trust Broker for Software Agents:** Just as GitHub Actions OIDC became how CI proves repo identity to AWS, a forge’s human-delegated capability tokens become the standard credential trusted by Infisical, cloud IAM, databases, and ticketing systems—making the code host the indispensable bridge between human IdPs (Okta/Google) and enterprise infrastructure.

---

## IX. Engineering Reality: The Sharp Edges to Solve

1. **`jj workspace` + Btrfs CoW ergonomics:** Requires a thin workspace orchestrator to snapshot subvolumes (or reflink-copy), link `.jj` workspace metadata, and automate `jj workspace update-stale`.
2. **Token lifetimes vs. offline autonomy:** Pair short-lived auto-renewed capability tokens with a signed revocation list replicated via `iroh-docs`.
3. **Btrfs lifecycle hygiene:** Enforce TTL garbage collection of abandoned agent subvolumes, quotas, and scheduled metadata balancing under heavy CoW churn.
4. **Backward compatibility:** Maintain a Git-compatible backend shim for legacy tooling, keep **Tailscale as an optional enterprise overlay** (for strict CISO L3 policies and non-forge internal services like staging databases), and recognize that SSH remains unmatched for universal break-glass access to third-party servers.

---

## X. Conclusion: From Static Archives to Live Execution Fabrics

GitHub perfected asynchronous collaboration around static text patches over SSH and HTTP. Software engineering is now multi-machine, concurrent, and heavily agentic. Unbundling SSH with **Iroh** and **Rex**, grounding workspaces in **Btrfs copy-on-write** and **Jujutsu**, and letting the **code forge serve as the capability-based control plane** produces a new primitive: a forge whose fundamental unit is no longer a dead diff, but a **cryptographically verifiable, instantly forkable, live workspace**.
