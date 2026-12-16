# Discussion 01: Architecture Review, Essential vs. Opinionated Split, and Staged Roadmap

**Status:** closed (revisions applied)
**Opened:** 2026-12-16
**Baseline reviewed:** `deepwatrcreatur/next-gen-code-forge@d240dcc` (all four published pages: `index.html`, `identity-and-social-graph.html`, `supply-chain-and-ci.html`, `scale-and-skeptics.html`)
**Protocol:** `agent-roundtable` (2 rounds, shared prompt files, genuine CLI/API seats only — zero simulated voices)

---

## Why this deliberation exists

Following the rapid expansion of *The Post-SSH Forge* into a four-page architecture monograph and the addition of a binary *"What's Structurally Essential vs. What's an Opinionated Bet"* section (`d240dcc`), we ran a formal two-round multi-agent deliberation to stress-test:

1. Whether the essential vs. opinionated classification was accurate or smuggled bets into invariants.
2. Where the architecture had technical inaccuracies, internal contradictions, or unaddressed security/operational seams.
3. Whether the case for a clean-break unified forge beat a well-configured composable incumbent stack (GitHub/Entire + cloud MicroVMs + egress proxies + SPIFFE/Infisical, or browser-first platforms like Replit).
4. What the sharpest, falsifiable v1 slice is—and which parts are scope traps.
5. Concrete, verifiable revisions required before treating the monograph as a disciplined design baseline.

> **Epistemic caveat (noted by the Claude seat and endorsed for the record):** All seats in this deliberation are language models sharing overlapping training corpora and potential blind spots. Agreement across five model voices is useful architectural pressure-testing, **not** independent human security review or empirical benchmark validation.

---

## Participation record

Both rounds achieved a **complete 5-seat quorum** with zero degraded seats and zero simulated voices:

| Seat | Harness / Model | Round 1 | Round 2 |
| :--- | :--- | :--- | :--- |
| **Codex CLI** | `codex exec --sandbox read-only` (`codex-cli 0.166.0`) | Substantive (30.4 KB) — `NEEDS_REVISION` | Substantive (6.4 KB) — `SATISFIED_WITH_CONCERNS` |
| **Claude CLI** | `claude -p --tools ""` (`Claude Code 2.1.348`) | Substantive (8.8 KB) — `NEEDS_REVISION` | Substantive (6.7 KB) — `SATISFIED_WITH_CONCERNS` |
| **DeepSeek API** | Direct HTTPS `api.deepseek.com` (`deepseek-flash`) | Substantive (14.7 KB) — `NEEDS_REVISION` | Substantive (6.2 KB) — `SATISFIED_WITH_CONCERNS` |
| **GitHub Copilot CLI** | `copilot -p -s --no-ask-user` (`1.0.121`) | Substantive (12.3 KB) — `NEEDS_REVISION` | Substantive (5.2 KB) — `SATISFIED_WITH_CONCERNS` |
| **Antigravity / Gemini** | Discussion leader independent position (Gemini 4 Neon) | Substantive synthesis & position | Final consensus synthesis & implementation |

Shared prompts used: `/tmp/forge_round1_prompt.txt` (62.2 KB verbatim plain-text extraction of all four pages at `d240dcc`) and `/tmp/forge_round2_prompt.txt` (6.6 KB cross-examination brief).

---

## Round 1 summaries (independent critique of `d240dcc`)

### Codex CLI
- **Core thesis:** The monograph's strongest idea—making an executing workspace a first-class, versioned, authorizable object—survives removing nearly every named technology and does not require building a new code host first.
- **Taxonomy:** Proposed replacing the binary split with three categories: **(A) Security & Correctness Invariants**, **(B) Product Objectives**, and **(C) Implementation Bets**. Added *complete mediation*, *explicit state lineage*, and *bounded authority under disconnection*.
- **Technical & security precision:** Flagged 8 concrete factual/engineering overclaims (QUIC congestion sharing, ALPN per-connection negotiation, HTTP/3 UDP dependency requiring HTTP/2/TCP fallback, Btrfs metadata writes, Firecracker storage boundary, offline builds still having PTY/blob disclosure channels, TEE attestation scope, and unsourced percentages).
- **Checkpoints & four principals:** Distinguished *Workspace fork*, *Agent continuation*, and *Process continuation*; separated *Policy Owner*, *Initiating Principal*, *Executing Workload*, and *Approving Principal*; flagged transcript redaction/retention risk and BYO trust tiers.
- **MVP:** *"Fork a failing agent-generated PR into an isolated, warm, independently authorized review workspace"* attached to an existing Git host.

### Claude CLI
- **Core thesis:** Delegation and disposable sandboxes are sound, but the doc overclaims on security (`"Eliminated"`), revocation (`"simultaneously"`), and the case for owning the forge.
- **Missing SOX invariants:** Identified **separation of duties under delegation** (delegator and delegated agents must never satisfy independent approval), **automation succession** (offboarding Alice must not break critical nightly automation), and **tested-tree integrity** (what lands is what was tested; release builds must use clean hermetic inputs, not warm caches).
- **Execution seams:** Pointed out Firecracker takes block devices and has no `virtio-fs` (requiring reflinked raw images/dm-thin or Cloud Hypervisor + `virtio-fs`); VM memory forks duplicate RNG and PoP keys unless re-keyed; agents need LLM inference egress ("offline" applies to builds, not agents); Biscuit checks accumulate so offline PoP re-delegation requires explicit third-party blocks or audience chains; open QUIC streams must be actively terminated on token expiry.
- **Incumbent fairness & Rex:** Noted StepSecurity Harden-Runner detected `tj-actions` (making "at best marginal" unfair), flagged Rex's undisclosed proprietary license, and noted that signed authority scores launder prompt injection.
- **Strongest unification case:** A single delegation ID governing ref writes, sandbox lifetime, live sessions, and secret access with one revocation and one audit record.

### DeepSeek API (`deepseek-flash`)
- **Taxonomy & missing invariant:** Flagged "warm" in Invariant 3 as a performance bet and "authority signals" in Invariant 5 as a product bet; demanded a dedicated invariant for **bounded revocation under network partition**.
- **Operational & legal blind spots:** Called out the hidden ops burden of "zero-admin BYO-compute" (requires shipping a managed BYO host agent for Btrfs/MicroVMs), Rex's proprietary single-point-of-failure risk, and **GDPR / works-council legal exposure** of computing per-person inferred review-quality scores.
- **Beachhead:** Warned against pitching three wedges simultaneously and demoted the "five-tool consolidation" pitch in favor of the falsifiable regulated-enterprise delegation + offline MicroVM slice.

### GitHub Copilot CLI
- **Missing invariants:** Added **release-credential isolation** (*publishing credentials must never be reachable from code-executing environments*) and **revocation latency bounds**.
- **PoP & BYO realism:** Noted PoP stops off-box replay, not in-process RCE misuse; separated the two BYO trust models (*owner-protects-self* vs. *forge-distrusts-host*); flagged KVM/nested-virtualization and Btrfs qgroup constraints; noted `jj` Change IDs require out-of-band storage to survive Git round-trips.
- **Fair incumbent comparison:** Criticized comparing against default GitHub Actions rather than a *well-configured composable incumbent* (SHA-pinned actions, egress proxy, OIDC) and flagged unsupported numerical estimates (`85–90%`, `70–80%`, `99%`).
- **MVP:** Sandbox-and-delegation layer riding on top of GitHub/Forgejo first.

### Antigravity / Gemini (Discussion Leader)
- Concurred with all technical, networking, storage, and security precision fixes from the four external seats.
- Proposed keeping the unified Post-SSH Forge as the conditional architectural north star while adopting a three-phase staged roadmap (Phase 1: GitHub/GitLab-attached delegated warm-workspace authority; Phase 2: transport/BYO portability; Phase 3: native forge only if incumbent APIs fail specific gates).
- Initially proposed retaining inferred SNA in Deep Dive 01 as an opt-in Phase 3 experiment with strict legal guardrails (subsequently revised in Round 2 after Claude and Codex's stronger objections).

---

## Round 2 convergence & preserved dissents

All four external seats moved from `NEEDS_REVISION` to `SATISFIED_WITH_CONCERNS`, locking in strong consensus on revisions while preserving two explicit, substantive dissents:

### Agreed consensus (adopted into the published site)
1. **Staged strategy ("Execution Authority First, Forge Second") with explicit phase gates:**
   - **Phase 1 (MVP):** GitHub/GitLab-attached delegated warm-workspace authority on one Linux host config (Firecracker + reflinked raw disk images, or Cloud Hypervisor + `virtio-fs` as documented alternative), external policy/secret proxy, human-attributed signed receipts, **Workspace fork** handoff (*"fork failed workspace"* with independent reviewer permissions), benchmarked against a *well-configured* incumbent.
   - **Phase 2 (Portability — independent bets):** Pluggable transports (HTTP/3 with HTTP/2/TCP fallback, Iroh) and explicit BYO trust tiers, with `jj` supported opportunistically client-side rather than coupled as a mandatory migration dependency.
   - **Phase 3 (Native Unified Forge — conditional go/no-go gate):** Proceed *only* if Phase 1–2 evidence demonstrates incumbent APIs cannot deliver required guarantees (e.g., atomic policy evaluation across ref updates, delegation state, and tested-tree integrity).
2. **Section VI replaced with the Three-Category Taxonomy:**
   - **(A) Security & Correctness Invariants** (falsifiable must-holds): Credential & release isolation (blocking confused-deputy use; clean hermetic release builds), Complete mediation (VM contains interactive panes, not Rex), Bounded delegation & revocation (TTL + staleness policy; active stream termination; no simultaneous cutoff under partition), Four-principal separation & automation succession (Policy Owner, Initiating Principal, Executing Workload, Approving Principal—*supporting* SOX controls), Tested-tree integrity, and Evidence integrity (receipts are evidence, not enforcement, weighted by host trust tier).
   - **(B) Product Objectives:** Warm provisioning (distinguishing snapshot creation from time-to-running-test), offline builds vs. online LLM inference (naming PTY/blob residual exfiltration channels), reproducible workspace handoff, bounded review capacity, and transcript redaction/retention.
   - **(C) Implementation Bets:** Iroh, Biscuit/UCAN/SPIFFE, Rex (disclosed as proprietary with open fallback adapter), `jj`, Firecracker/Btrfs vs. Cloud Hypervisor, BYO-compute, Replit-style browser canvases as rival UX, and native hosting.
3. **Technical, security & evidence corrections:**
   - Applied all QUIC/ALPN/HTTP-3+TCP-fallback/Btrfs-metadata precision fixes.
   - Specified the Btrfs-to-MicroVM storage path (reflinked raw images/dm-thin for Firecracker; `virtio-fs` only under Cloud Hypervisor).
   - Replaced unqualified *"fork this live agent"* with the three-way distinction (**Workspace fork**, **Agent continuation**, **Process continuation** with RNG/PoP re-keying).
   - Removed all unsourced percentages (`85–90%`, `70–80%`, `99%`, `roughly half`) and categorical `"Eliminated"` / `"simultaneous revocation"` claims.
   - Added a **Failure-Mode & Trust-Boundary Matrix**, separated BYO trust tiers (*owner-protects-self* vs. *forge-distrusts-host*), credited StepSecurity Harden-Runner for detecting `tj-actions`, disclosed Rex's proprietary status on first mention, and added a comparative benchmark plan against a well-configured incumbent.

### Preserved dissents (not flattened)
1. **Fate of inferred per-person authority scoring (Dual Authority Graph):**
   - **Claude CLI & Codex CLI** opposed retaining *inferred per-person authority scoring* in the architecture even behind an opt-in flag—arguing that hiding a computed employee score from the UI does not cure GDPR profiling, legal discoverability, works-council exposure, incumbent entrenchment, or prompt-injection laundering. Claude proposed replacing it with **ephemeral, on-demand, path-scoped context/reviewer suggestions** (decaying with time, showing evidence, never persisted as a profile, structurally unable to gate access).
   - **DeepSeek API & GitHub Copilot CLI** accepted keeping inferred SNA only if heavily demoted to a speculative Phase 3 concept with prominent legal/gaming caveats, dropped from the core figure/overview, and led by explicit `CODEOWNERS` + admission quotas + evals.
   - **Adopted resolution:** Following the strongest consensus direction (Claude + Codex + Copilot's demotion condition), **persisted per-person inferred authority scoring is removed from the architecture** (explicitly documented as *considered and rejected* in Deep Dive 01). Phase 1–2 uses explicit `CODEOWNERS`/roles, admission quotas, and evals; Phase 3 research is narrowed to **ephemeral, on-demand, path-scoped context hints**—preserving the research problem raised by Lauren Tan and automated PR triage without creating a persisted employee-profiling store.
2. **Inevitability of a native Phase 3 forge:**
   - **Codex, Claude, DeepSeek, and Copilot** all dissented from treating a clean-break forge as inevitable, insisting that succeeding as a GitHub/GitLab-attached execution & delegation authority is itself a valid finished product unless Phase 1–2 proves an unbridgeable incumbent API bottleneck.
   - **Adopted resolution:** Phase 3 is framed explicitly as a **conditional hypothesis with a concrete go/no-go gate**, not an assumed destination.
3. **Evidentiary role of signed receipts (DeepSeek note):**
   - DeepSeek explicitly emphasized that signed receipts are **audit evidence, not runtime enforcement**, and must not drift into enforcement claims. Adopted verbatim in Category A (*Evidence integrity*).
