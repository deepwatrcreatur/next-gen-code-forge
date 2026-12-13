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

---

## III. Iroh vs. Tailscale: Why Context Determines the Winner

Iroh is not strictly better than Tailscale in every context—they make opposite bets on who owns identity and operations:

- **What Tailscale provides that Iroh leaves out:** SSO integration (Okta, Google, GitHub, Passkeys), centralized ACLs and audit logs, human-readable MagicDNS names with trusted Let's Encrypt certs, whole-OS Layer-3 routing for legacy protocols, and **one-click instant revocation** when a device is lost. For a standalone terminal app like Rex, integrating Tailscale avoids rebuilding an IdP and enterprise control plane.
- **Where Iroh beats Tailscale:** Cross-org and ad-hoc collaboration without sharing a VPN, zero-clutter ephemeral `EndpointId`s for short-lived agent sandboxes, true QUIC application-level multiplexing via ALPN (combining terminals, `iroh-blobs`, `iroh-gossip`, and `iroh-docs` on one connection with no TCP head-of-line blocking), and zero third-party SaaS lock-in.

---

## IV. The Pivot: When the Code Forge Becomes Iroh’s Control Plane

Every capability Tailscale provides and Iroh lacks is **something a code hosting platform already has to build anyway**: user accounts, SSO, org hierarchies, RBAC, instant offboarding, audit logs, human-readable names (`acme/api`, `pr/412`, `ws/alice-auth`), and global edge infrastructure.

When a GitHub successor adopts Iroh + Rex, the forge becomes Iroh’s control plane—and upgrades security from **machine-scoped networking** (*"Can Alice reach `build-box-3`?"*) to **code-object-scoped capabilities** (*"Alice can review `acme/api` PR #412 → mint a 15-minute signed capability token granting access to the exact Rex session and Btrfs/`jj` snapshot for PR #412, and nothing else on the host"*).

Unlike centralized cloud devboxes (e.g., Codespaces), Iroh makes **Bring-Your-Own-Compute** first-class: home workstations, on-prem GPU clusters, and cloud spot VMs all connect symmetrically into the same forge—direct peer-to-peer QUIC when possible, stateless edge relays when behind strict NAT, zero open ports, no Tailscale required.

---

## V. Collapsing the Forge and the Sandbox: Jujutsu Meets Copy-on-Write

Standard Git worktrees (and stock `jj workspace add`) share the object store but omit ignored build caches (`target/`, `node_modules/`, `.venv/`), forcing every fresh sandbox or CI job to pay a rebuild tax.

Pairing **Btrfs copy-on-write snapshots / reflinks** with **Jujutsu (`jj`)** transforms workspace economics:

- **Zero-cost warm clones:** Snapshot a pre-warmed subvolume in milliseconds with dependencies and compiled caches intact and zero duplicated disk blocks.
- **Agent-proof VCS:** `jj` auto-snapshots working copies, preserves stable **Change IDs** across rewrites, records an undoable operation log, and stores merge conflicts as **first-class committed objects** so agents never get stuck in broken merge states or detached HEADs.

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

---

## VIII. Engineering Reality: The Sharp Edges to Solve

1. **`jj workspace` + Btrfs CoW ergonomics:** Requires a thin workspace orchestrator to snapshot subvolumes (or reflink-copy), link `.jj` workspace metadata, and automate `jj workspace update-stale`.
2. **Token lifetimes vs. offline autonomy:** Pair short-lived auto-renewed capability tokens with a signed revocation list replicated via `iroh-docs`.
3. **Btrfs lifecycle hygiene:** Enforce TTL garbage collection of abandoned agent subvolumes, quotas, and scheduled metadata balancing under heavy CoW churn.
4. **Backward compatibility:** Maintain a Git-compatible backend shim for legacy tooling, keep **Tailscale as an optional enterprise overlay** (for strict CISO L3 policies and non-forge internal services like staging databases), and recognize that SSH remains unmatched for universal break-glass access to third-party servers.

---

## IX. Conclusion: From Static Archives to Live Execution Fabrics

GitHub perfected asynchronous collaboration around static text patches over SSH and HTTP. Software engineering is now multi-machine, concurrent, and heavily agentic. Unbundling SSH with **Iroh** and **Rex**, grounding workspaces in **Btrfs copy-on-write** and **Jujutsu**, and letting the **code forge serve as the capability-based control plane** produces a new primitive: a forge whose fundamental unit is no longer a dead diff, but a **cryptographically verifiable, instantly forkable, live workspace**.
