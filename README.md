# The Workspace-Native Forge

**Turning Static Code Hosts Into Accountable, Forkable Workspaces**

> **Read the live multi-page architecture site:** [https://deepwatrcreatur.github.io/next-gen-code-forge/](https://deepwatrcreatur.github.io/next-gen-code-forge/)

GitHub made the *static text diff* the atomic unit of software collaboration. This monograph explores the next atomic unit for the AI agent era: a **governed, isolated, forkable workspace** where source history (`jj`/Git), pre-warmed copy-on-write MicroVMs, durable terminal adapters (Rex/open fallback), pluggable QUIC/HTTPS transport (Iroh/HTTP-3), and four-principal human-rooted permissions operate as one coherent contract.

---

## Site Map & Reading Guide

To welcome high-level readers without sacrificing engineering depth, the site separates a **plain-English Executive & Product Overview** (~5 min read, minimal jargon) from three focused **Technical Deep-Dive Companion Pages**:

1. **[Plain-Language Overview (`index.html`)](https://deepwatrcreatur.github.io/next-gen-code-forge/)** *(Start here — accessible to executives, PMs, and generalists)*
   - Explicit Project Status (*Architecture Specification — Design Phase*), Phase 1 GitHub/GitLab boundaries up front, and the Four-Layer mental model
   - Why GitHub-era tooling breaks under parallel AI coding agents and the core idea in plain English (with a 3-box conceptual diagram)
   - Four practical unlocks, the three-phase rollout (*Execution Authority First, Conditional Native Forge Second*) with kill criteria, and a dated comparison against GitHub, **Replit**, **Entire**, forkable sandboxes, and Anthropic’s **Scion**
   - Non-negotiable guarantees vs. replaceable choices, plus *"Choose Your Depth"* links into the technical pages

2. **[Deep Dive 01 — Identity, Delegated Authority & Context Hints (`identity-and-social-graph.html`)](https://deepwatrcreatur.github.io/next-gen-code-forge/identity-and-social-graph.html)**
   - The two-box identity gap in Google/Okta, Tailscale, and Infisical—and the **four-principal SOX delegation model** with bounded revocation semantics
   - **Agent-laundered self-approval:** why a bot-authored PR approved by the person who prompted it is still one person, and what a four-principal check does about it
   - Humans as the unit of management (with embedded thread by Mike Hostetler, [`@mikehostetler`](https://x.com/mikehostetler/status/2132191408228294662))
   - Separation of duties: where enterprise secrets vaults like Infisical & *Agent Vault* still fit
   - Lauren Tan’s (`@poteto`) multiplayer identity problem ([Latent Space](https://www.youtube.com/watch?v=wyM8cSv85hk), [YC Lightcone](https://www.youtube.com/watch?v=y1-9yeYLJUo)): leading with explicit `CODEOWNERS` + admission quotas + evals, ephemeral path-context hints in Phase 3, and **why persisted per-person authority scoring was considered and rejected**
   - Ehiko blinded peer review, market strategy, and why Radicle (`radicle.xyz`) falls short

3. **[Deep Dive 02 — Supply-Chain Security, BYO-Compute & The npm Ecosystem (`supply-chain-and-ci.html`)](https://deepwatrcreatur.github.io/next-gen-code-forge/supply-chain-and-ci.html)**
   - Why naive persistent self-hosted runners worsen CI compromises (`tj-actions`, Shai-Hulud, `pull_request_target`)
   - CoW + MicroVM defenses, **Threat & Failure-Mode Matrix**, four compute trust tiers (*owner-protects-self* vs. *forge-distrusts-host*), clean hermetic release builds, Proof-of-Possession tokens, Paradigm’s `iron-proxy`, and CautionHosting-style TEE attestation
   - **Host/guest split:** why the reference design runs a declarative NixOS host with disposable, zero-standing-secret Ubuntu guests, and what that does not protect against
   - **Two-lane rolling lockfile updates:** clean `flake.lock` rolls merge under a standing policy, while overrides need deterministic gates plus independent human approval
   - Fair comparison against a well-configured composable incumbent (SHA-pinned GitHub Actions + RunsOn + StepSecurity Harden-Runner, crediting its `tj-actions` detection), plus the **NixCI Workload Identity Federation** (`@kerckhove_ts`) and `nixbuild.net` OIDC/Biscuit issuer-vs.-verifier analysis
   - Breaking the Shai-Hulud worm loop, honest limits (`xz-utils` / runtime payloads), and whether npm is redeemable

4. **[Deep Dive 03 — Agent-Scale VCS, Anthropic’s Scion & Pragmatic Skeptics (`scale-and-skeptics.html`)](https://deepwatrcreatur.github.io/next-gen-code-forge/scale-and-skeptics.html)**
   - Answering the pragmatic skeptic: *"What if SSH only syncs state, not TUI frames?"* (with precise QUIC/ALPN/HTTP-3+TCP-fallback semantics)
   - Anthropic’s **Scion** vs. `jj` + CoW + `iroh-blobs`—with a qualitative assessment and 3-system comparative benchmark plan
   - Local macOS APFS `clonefile(2)` worktree tools (`clove.fast`, `lukeed/lane`) and how macOS fits as a peer
   - Cryptographic delegation alternatives (**Biscuit, UCAN, SPIFFE + RFC 8693, OpenPubkey, DIDs**) and pluggable transports
   - Friendly comparison with **Entire (`@goentire`)** and **Replit**, including the **four consequential seams** that remain when buying a code host and sandbox/CI provider separately
   - **Part 6 — Formal Technical Reference:** Unbundling SSH’s six jobs, formal Security & Correctness Invariants, engineering sharp edges, and the Ecosystem Lineage table

5. **[Field Notes / Blog (`blog/index.html`)](https://deepwatrcreatur.github.io/next-gen-code-forge/blog/index.html)** *(Timely reviews, incident autopsies & ecosystem comparisons)*
   - **01 — Enki Forge Review:** Sovereign default-offline MicroVM CI (`beam_microvm`, outbound-HTTPS runners, repo-scoped MCP) and five architectural trade-offs beyond batch runners
   - **02 — Why GitHub Codespaces Never Became the Workspace-Native Forge:** Plus how homelab trust shortcuts (`Rune 1.4`, `devsky.cloud`, flat tailnets) trap dev tools—and how 2026 clean-sheet Boundary + `rcarmo/rexweb` escapes the trap
   - **03 — The December 2026 Developer-Security Inflection:** 1Password’s RCA & canonical five-link kill-chain table (with Phase 1 boundaries), corporate Linux deprecation debate, Vite `CVE-2026-140097`, macOS `securityd`, Anthropic’s sandbox clarification, DPoP, and `SSHush`
   - **04 — Who Owns Agent Identity?:** Stripe + OpenRouter (MCP/MPP payments), WorkOS Agent Auth (FGA/Pipes), Cloudflare Sandboxes, Entire MCP, Vint Cerf’s expiring-permissions/audit-trail framing, and the four-layer division of labor
   - **05 — SyncJack (`CVE-2026-138002`) and the “Ferryman Escape”:** CodeAnt AI’s Sysbox/Daytona container-escape chain, the four multi-tenant amplification seams, and a self-audit of MicroVM host-boundary ferrymen
   - **06 — Tangled, Enki Forge & GitHub:** Comparing Tangled (ATProto `knots`, native `jj` stacking, NixOS QEMU-MicroVM `spindles` over `vsock`, `Vouching`), Enki Forge, and GitHub against the five workspace, secret-boundary, and four-principal delegation seams of a Workspace-Native Forge
   - **07 — Coder, OpenAI + Ona & Docker Sandboxes:** Isolation is converging while accountability is not; what the Ona acquisition shows about vendor neutrality, and the trade-off between protecting secrets and recording who asked for a change
   - **08 — Testing Coder Against the Backend Contract:** Hands-on results for open-source Coder v2.40.4 on isolation, credentials, run identity, and exportable state, including how a reviewer in a shared workspace commits as its owner
   - **09 — Building the Approval Check:** A [working prototype](https://github.com/deepwatrcreatur/run-provenance-check) that ignores approvals from anyone who took part in a run, tested with real Coder workspaces and on GitHub

6. **[Embedded Multi-Agent Deliberation Archive (`docs/discussions/`)](./docs/discussions/README.md)**
   - **[Discussion 01](./docs/discussions/01-architecture-and-essential-vs-opinionated-review.md):** Full 2-round, 5-seat `agent-roundtable` review of baseline `d240dcc` (Codex CLI, Claude CLI, DeepSeek API, GitHub Copilot CLI, and Antigravity/Gemini).
   - **[Discussion 02](./docs/discussions/02-site-and-field-notes-review.md):** Full 2-round, 5-seat `roundtable-mcp` review of baseline `5a97113` (all 4 monograph pages + 4 Field Notes), closing the Tier-0 Control Plane and Poisoned Workspace Fork gaps, defining Phase 1 boundaries, and hardening competitor fairness and formal invariants.

7. **[Sibling volume — Agent Mesh Transport](https://deepwatrcreatur.github.io/agent-mesh-transport/)** *(separate site; [source](https://github.com/deepwatrcreatur/agent-mesh-transport))*
   - Layer-3 VPNs vs. Layer-7 `iroh`/QUIC, two-layer bootstrapping, three-plane sync and Preferred Anchors, and a source audit of T3 Code

---

## Local Files

- [`index.html`](./index.html) — Core overview essay
- [`identity-and-social-graph.html`](./identity-and-social-graph.html) — Deep Dive 01
- [`supply-chain-and-ci.html`](./supply-chain-and-ci.html) — Deep Dive 02
- [`scale-and-skeptics.html`](./scale-and-skeptics.html) — Deep Dive 03
- [`blog/`](./blog/index.html) — Field Notes index and eight topical essays
- [`docs/experiments/coder-contract/`](./docs/experiments/coder-contract/README.md) — Scripts and template for the Field Note 08 test
- [`styles.css`](./styles.css) & [`site.js`](./site.js) — Shared editorial styling, dark/light theme persistence, progress bar, and ToC scroll-spy
- [`.nojekyll`](./.nojekyll) — Direct static deployment on GitHub Pages
