# The Post-SSH Forge

**Unifying Code Hosting, Copy-on-Write Sandboxes, and Peer-to-Peer Agent Sessions**

> **Read the live multi-page architecture site:** [https://deepwatrcreatur.github.io/next-gen-code-forge/](https://deepwatrcreatur.github.io/next-gen-code-forge/)

This repository hosts an architectural monograph examining how combining **Jujutsu (`jj`)**, **Btrfs copy-on-write workspaces**, **Rex’s persistent terminal server**, and **Iroh’s QUIC networking** turns a passive Git host into a live, distributed execution fabric—with human-rooted delegated identity and social authority built into the platform.

---

## Site Map & Reading Guide

To keep the core thesis sharp and readable, the site is organized into a flagship overview essay plus three focused deep-dive companion pages:

1. **[Core Overview Essay (`index.html`)](https://deepwatrcreatur.github.io/next-gen-code-forge/)**
   - The accidental split between code hosting, remote execution, and overlay networking
   - Unbundling SSH’s six responsibilities across QUIC, Iroh, Tailscale, and Rex
   - Why a code forge becomes Iroh’s missing control plane (SVG architecture diagram)
   - Collapsing the forge and the sandbox with `jj` + Btrfs CoW
   - Six emergent possibilities, market summary, **essential invariants vs. opinionated bets**, ecosystem lineage, and four engineering sharp edges

2. **[Deep Dive 01 — Identity, Delegated Authority & The Social Graph (`identity-and-social-graph.html`)](https://deepwatrcreatur.github.io/next-gen-code-forge/identity-and-social-graph.html)**
   - The two-box identity gap in Google/Okta, Tailscale, and Infisical—and the missing third primitive
   - Humans as the unit of management (with embedded thread by Mike Hostetler, [`@mikehostetler`](https://x.com/mikehostetler/status/2132191408228294662))
   - Separation of duties: where enterprise secrets vaults like Infisical & *Agent Vault* still fit
   - Expanding identity into a Dual Authority Graph (Formal Org Chart + Inferred SNA) to solve Lauren Tan’s (`@poteto`) multiplayer agent blindness ([Latent Space](https://www.youtube.com/watch?v=wyM8cSv85hk), [YC Lightcone](https://www.youtube.com/watch?v=y1-9yeYLJUo))
   - Automated PR triage, anti-AI-slop scoring, the Hard-vs-Soft Authority guardrail, Ehiko blinded review proofs, the three market prizes, breaking GitHub’s cold-start moat via authority-graph network effects, and why Radicle (`radicle.xyz`) falls short

3. **[Deep Dive 02 — Supply-Chain Security, BYO-Compute & The npm Ecosystem (`supply-chain-and-ci.html`)](https://deepwatrcreatur.github.io/next-gen-code-forge/supply-chain-and-ci.html)**
   - Why naive persistent self-hosted runners worsen CI compromises (`tj-actions`, Shai-Hulud, `pull_request_target`)
   - Five defenses of offline Btrfs CoW + MicroVM + Iroh BYO-compute—including Proof-of-Possession tokens, Paradigm’s `iron-proxy` (boundary secret injection & MCP filtering), and CautionHosting-style TEE enclave attestation
   - Evaluating third-party GitHub Actions runners (Blacksmith, Depot, Namespace, WarpBuild, RunsOn + StepSecurity)
   - Breaking the Shai-Hulud worm loop, honest limits (`xz-utils` / runtime payloads), and whether npm is redeemable

4. **[Deep Dive 03 — Agent-Scale VCS, Anthropic’s Scion & Pragmatic Skeptics (`scale-and-skeptics.html`)](https://deepwatrcreatur.github.io/next-gen-code-forge/scale-and-skeptics.html)**
   - Answering the pragmatic skeptic: *"What if SSH only syncs state, not TUI frames?"*
   - Anthropic’s **Scion** (30,000 merges/day, 25M checkouts/day) vs. `jj` + `iroh-blobs` + Btrfs CoW—with an honest 5-point performance scorecard
   - Local macOS APFS `clonefile(2)` worktree tools (`clove.fast`, `lukeed/lane`) and how macOS fits as a peer
   - Whether Iroh is essential: cryptographic delegation alternatives (**Biscuit, UCAN, SPIFFE + RFC 8693, OpenPubkey, DIDs**), transport alternatives (**HTTP/3 reverse tunnels, `tsnet`, OpenZiti, libp2p**), and why **Iroh + Biscuit** is still the best v1 first cut
   - Friendly comparison with **Entire (`@goentire`)**: honoring Checkpoints, Trails, and multi-region Git while showing where warm CoW MicroVMs, `jj`, SOX delegation, and BYO-compute go further

---

## Local Files

- [`index.html`](./index.html) — Core overview essay
- [`identity-and-social-graph.html`](./identity-and-social-graph.html) — Deep Dive 01
- [`supply-chain-and-ci.html`](./supply-chain-and-ci.html) — Deep Dive 02
- [`scale-and-skeptics.html`](./scale-and-skeptics.html) — Deep Dive 03
- [`styles.css`](./styles.css) & [`site.js`](./site.js) — Shared editorial styling, dark/light theme persistence, progress bar, and ToC scroll-spy
- [`.nojekyll`](./.nojekyll) — Direct static deployment on GitHub Pages
