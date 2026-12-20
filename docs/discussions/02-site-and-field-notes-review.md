# Discussion 02: Site-Wide Monograph & Field Notes Constructive Review

- **Date** 2026-12-20
- **Roster** codex, claude, copilot, deepseek, agy

> Model agreement alone provides no empirical validation or independent human review.

## Executive summary

Two-round, 5-seat multi-agent deliberation conducted via `roundtable-mcp` (Codex CLI, Claude CLI, GitHub Copilot CLI, DeepSeek API, and Antigravity/Gemini Discussion Leader) reviewing baseline `deepwatrcreatur/next-gen-code-forge@5a97113` (4 core monograph pages + 4 Field Notes blog essays). Zero degraded seats and zero simulated voices. All five seats converged on closing two flagship security gaps (Tier-0 Control Plane residual risk and Poisoned Workspace Fork elevation), defining an honest Phase 1 enforceability boundary, deduplicating Deep Dive 02 against Field Note 03 and Deep Dive 01 against Deep Dive 03, enforcing dated competitor fairness and vocabulary hygiene, and adding Transcript & MCP Context Integrity and Model Inference Egress controls.

## Round 1

### Brief

Review the current published site for "The Workspace-Native Forge" (baseline commit `5a97113`: 4 core monograph pages + 4 new Field Notes blog essays; full 108,018-byte plain-text site snapshot supplied verbatim to all seats).

1. **Information Architecture, Redundancy & Readability:** Where do the 4 monograph pages and 4 Field Notes overlap, bloat, or add friction? What should be tightened, cross-linked, or moved?
2. **Technical & Security Rigor Across Recent Additions:** Audit Parallel Authorization Systems, NixCI WIF, `git-bolt`, Static-Key Honeypots, the 1Password RCA + read-only preview VM split, Enki Forge review, Codespaces & Homelab Trap, Dec 2026 Security Inflection, and the Four-Layer Agent Identity Map for factual overclaims, unfair competitor framings, missing security seams, or Discussion 01 contradictions.
3. **Strategic Positioning & Credibility:** With WorkOS Agent Auth, Cloudflare Sandboxes, Enki Forge, Entire MCP, Stripe + OpenRouter, and SSHush shipping fast, is the Phase 1 Execution Authority wedge differentiated, honest, and compelling?
4. **Top 3–5 Concrete, High-Leverage Edits:** Give surgical page + section edits.

### codex (ok)

## Round 1 — Independent architecture and editorial review

**Overall verdict:** The monograph has a substantially stronger product thesis than its opening pages suggest. The most compelling idea is the ability to transfer a failed execution environment between independently authorized principals while preserving provenance and preventing privilege inheritance. That is a specific, valuable engineering problem.

The biggest weakness is that the site repeatedly presents a proposed architecture as though it has already demonstrated stronger security properties than shipping products. The recent additions make that credibility gap more visible.

I would preserve the Phase 1 strategy, tighten the monograph, and make enforcement at the existing Git host the central unresolved engineering question.

## 1. Information architecture, redundancy and readability

[satisfied-conditional: Establish a clear editorial boundary between the durable architecture and time-sensitive ecosystem commentary.]

The four-page monograph plus Field Notes is a sound information architecture. The problem is that the editorial separation promised by the Field Notes landing page has yet to happen consistently.

### The executive overview is still carrying too much architecture

The strongest passage in `index.html` is Section IV, which explains how the product starts alongside GitHub and earns its way toward a standalone forge. That should appear considerably earlier.

An executive currently encounters a sweeping indictment of SSH, VPNs, GitHub, cold CI, developer credentials, and enterprise security before discovering what the proposed product would actually purchase, replace, or integrate with.

I would organize the overview around three questions.

- What happens when an agent’s pull request fails?
- How can another engineer investigate it without inheriting the original agent’s authority?
- How can the organization prove that the reviewed and tested result is what reached production?

Those questions carry the entire investment thesis. Transport modernization, alternative VCS backends, and decentralized compute can follow as optional extensions.

The six practical unlocks should become three primary outcomes covering investigation speed, security containment, and accountable change management. Compute freedom, networking, and PR triage are useful secondary benefits, but their current prominence makes the MVP appear much larger than Phase 1 actually requires.

### Deep Dive 01 and Deep Dive 03 duplicate the central argument

The new Parallel Authorization Systems table in Deep Dive 01 is one of the best additions. It translates an abstract identity thesis into recognizable operational failures.

Deep Dive 03 subsequently repeats most of that argument in “Why Buying Both Services Separately Still Leaves Four Consequential Seams.” The reader encounters the same explanation of split authority, debugging handoffs, and tested-tree provenance twice, accompanied by similar competitor positioning.

Make Deep Dive 01 the canonical treatment of authorization seams. Deep Dive 03 should retain the genuinely systems-oriented issue of duplicated data movement and discuss the technical limits of enforcing merge admission across independent systems.

### Deep Dive 02 has become a second blog

The section following the runner comparison now contains NixCI, static-key incidents, the complete 1Password kill chain, git-bolt, and then the original npm discussion. Each addition is relevant individually. Collectively they interrupt the argument and make the seven-minute reading estimate difficult to believe.

The 1Password case study belongs primarily in Field Note 03. The static-key incident chronology also belongs there or in a subsequent incident-focused essay. Deep Dive 02 should retain the enduring lessons and link to their evidence.

NixCI belongs with federation in Deep Dive 01. Git-bolt belongs with tested-tree integrity in Deep Dive 03.

### The Field Notes need clearer individual jobs

Field Note 01 is the strongest editorial model because it examines a concrete implementation and identifies where the proposed architecture converges or diverges.

Field Note 02 contains approximately three separate essays covering Codespaces, homelab product strategy, and Boundary/rexweb. The connecting thesis is defensible, but the repeated declarations of architectural superiority weaken it.

Field Note 03 should become the authoritative incident narrative.

Field Note 04 should become the authoritative ecosystem map, particularly for WorkOS, Cloudflare, Stripe/OpenRouter, and Entire MCP. The core monograph can then reference those examples without repeatedly embedding a December 2026 competitive landscape.

Finally, give technical readers a direct link from the overview to the formal invariants and benchmark plan. Currently the most important architectural commitments are buried near the bottom of the last page.

## 2. Technical and security rigor

[needs more evidence: A concrete Phase 1 enforcement protocol, safe workspace-fork semantics, and primary-source support for several vendor and incident assertions.]

The foundational invariants remain good. The principal issue is that several recent additions quietly weaken or overstate them.

### Parallel Authorization Systems

This is the right problem, but the language currently treats integration as equivalent to unified enforcement.

Phase 1 still has at least three independently administered authorities. GitHub controls repository admission, the execution service controls workloads, and downstream services control their resources. A common issuer can improve their coordination considerably. It cannot automatically eliminate their independent policy decisions, administrative bypasses, or revocation semantics.

“Zero glue tokens” is especially difficult to defend for a GitHub-attached service. GitHub App installation credentials, webhook authentication, federation exchanges, and resource-specific credentials remain integration mechanisms.

Similarly, one cryptographic receipt cannot establish that an independent approver existed when an agent originally started work. Approval may occur hours later or never occur.

The more rigorous model is a linked sequence of evidence covering delegation, execution, approval, admission, and release. Each event has its own issuer, timestamp, policy version, and applicable principals.

That also resolves the inconsistency between the table’s “Initiating Human” and the later allowance for schedulers and event-driven automation.

### NixCI WIF and the issuer-side argument

The issuer-side distinction is worthwhile. The treatment of GitHub OIDC is materially understated.

GitHub already includes contextual claims such as `actor`, `actor_id`, repository identity, workflow references, and commit information. Its [OIDC reference](https://docs.github.com/en/actions/reference/security/oidc) explicitly documents these claims.

The remaining gap is independently verifiable delegation intent, task-specific attenuation, approval relationships, and evidence of what executed under which restrictions. That is a stronger and more accurate argument than claiming GitHub cannot identify the initiating account.

The proposed downstream integration also needs qualification. An OIDC resource server accepting signed JWTs does not automatically support proof-of-possession, Biscuit attenuation, or four-principal policy evaluation. Each verifier must explicitly implement the relevant checks or sit behind an enforcement adapter.

I could not independently substantiate all the specified NixCI implementation details from an accessible primary source. Keep the distinction between announced work, deployed functionality, and proposed interoperability visible.

### Git-bolt and tested-tree integrity

This addition risks conflating three different objects.

A Git history-integrity commitment, a canonical source-tree digest, and a release-artifact digest serve different purposes. They need an explicit mapping.

A history-bound hash may change when identical source is rebased. A source-tree digest may remain unchanged when build inputs, dependencies, flags, or workflow definitions change. A correctly identified source tree can still produce an unauthorized artifact.

The proposed architecture should specify what the execution receipt commits to, including the integrated source tree, authenticated build inputs, evaluation policy, builder identity and trust tier, and resulting artifact digest where applicable.

Git-bolt can remain an optional interoperability precedent. A client-side hook cannot establish mandatory admission policy, and using the same hash algorithm as `iroh-blobs` does not establish identical serialization or object semantics.

The sentence saying that an offline MicroVM signs the tested-tree root also conflicts with the evidence-integrity invariant. A compromised guest must not be trusted to attest to its own successful evaluation. The trusted measurement and signing component needs to sit outside the untrusted workload, with its trust tier recorded.

### Static-Key Honeypots

The core observation is excellent. Centralizing transferable credentials can relocate risk into a more attractive target.

The incident table nevertheless groups several different failure modes under a single explanation. Codecov-style environment theft, centralized vault compromise, runner-memory disclosure, and hosted model-router compromise require different controls. Some occur without any multi-tenant platform storing static customer credentials.

I would classify these as credential custody, credential exposure during execution, and unauthorized credential use.

The architecture also needs to acknowledge its own concentrated risk. A compromised capability issuer or boundary proxy can authorize harmful actions without exposing any raw secret. Customer-owned custody reduces one category of exposure while leaving substantial authority concentrated in the execution control plane.

The inference-spend argument needs an additional invariant. Child budgets must be conserved across forks. Five hundred children each receiving the parent’s remaining allowance would turn supposedly narrow attenuation into a financial amplification mechanism.

I would remove the highly specific OpenCode Console billing and distillation claims unless the essay links directly to evidence supporting each assertion.

### The 1Password RCA and the preview-VM split

The five-link reconstruction is pedagogically effective. The [1Password primary RCA](https://1password.com/blog/security-incident-root-cause-remediation-nov-2026) supports the central account of the SSH pivot, stolen CLI token, unauthorized release, and 24-minute deployment window.

The treatment should also acknowledge that account records for a subset of users were downloaded. The present emphasis on the vault architecture holding risks understating the actual harm. Preserve the investigators’ qualification that they found no evidence of vault-data access.

I would remove speculative conclusions about attacker sophistication unless there is stronger evidence. User-agent strings and verbose commit messages are weak evidence of AI assistance and even weaker evidence of the expertise required.

The separate preview VM is an important architectural improvement, but “read-only” needs a precise definition. A preview server with a read-only source mount can still execute malicious code, disclose source, attack the reviewer’s browser, or abuse an authenticated tunnel.

The required controls should include isolated browser origins, no inherited control-plane cookies, independently restricted network access, no privileged agent or MCP channel, and disposable scratch storage. The preview should consume an immutable source snapshot and have no writable path back into the originating workspace.

There is an even larger omission in the flagship workspace-fork feature. A failed workspace is attacker-controlled state. It can contain malicious binaries, hooks, configuration, modified dependencies, shell startup files, tokens written to disk, and sensitive process state.

A fresh reviewer credential alone does not make that state safe.

This is the most consequential unresolved security seam in the entire monograph.

### Enki Forge

Field Note 01 gives Enki appropriate recognition, but its gap analysis compares documented shipping behavior against the proposed design’s intended end state.

Three distinctions would improve fairness substantially.

First, default-deny guest networking is meaningful isolation, but an air gap is a stronger property. Artifact exchange, runner control channels, registry access, and caches remain relevant boundaries.

Second, restricting the MCP tool schema is different from enforcing permissions on individual tool invocations. Conversely, a large tool count alone establishes little about the effective authorization surface.

Third, the existence of SSH support, deploy tokens, or repository secrets does not establish that a particular hardened deployment requires unsafe use of them.

The assertion of instant JWT revocation also deserves scrutiny against the monograph’s own disconnected-revocation invariant. Explain the online checks and partition behavior or qualify the claim.

I would label the five gaps as documented differences, unverified capabilities, and proposed advantages. I could not independently verify all the detailed Enki defaults from primary documentation during this review.

### Codespaces, the Homelab Trap, and Boundary

This essay has the highest concentration of avoidable competitor overclaims.

GitHub supports [Codespaces prebuilds](https://docs.github.com/en/codespaces/prebuilding-your-codespaces), so the cold-start argument must compare against prebuilt environments. The distinctive requirement is rapid, policy-preserving fan-out from a particular failed execution state.

The Azure cannibalization argument is speculative business analysis. It adds little technical value.

Tailscale’s flat-network problem should consistently be attributed to permissive policy configurations. Its architecture supports granular access controls. Likewise, a homelab-first product can evolve toward stronger isolation, even if that transition is expensive.

Boundary is also mischaracterized as replacing `sshd`. Its [credential-management documentation](https://docs.hashicorp.com/boundary/docs/concepts/credential-management) describes workers authenticating to SSH targets on behalf of users. Removing direct client access and credential exposure does not necessarily remove the target SSH service.

Most importantly, the proposed **1-of-1 solo policy directly weakens the independent-approval invariant** if applied to consequential releases. A solo profile should explicitly declare which guarantees are unavailable and which operations remain restricted.

### December 2026 Security Inflection and SSHush

The essay’s structural argument survives without the strongest rhetoric.

December 11–19 spans nine calendar dates, so “six independent disclosures in one week” is inaccurate as written. Some entries are product changes or guidance rather than independent incident disclosures.

The fleet percentages in the Linux discussion should be sourced or presented as a hypothetical enterprise example. The argument that OS standardization can reduce operational risk is reasonable without invented precision.

DPoP should also be described carefully. [RFC 9449](https://www.rfc-editor.org/rfc/rfc9449.html) defines sender-constrained OAuth tokens. Hardware-backed, non-exportable storage is an additional implementation choice. The authorization server and resource server must support and enforce the mechanism.

SSHush deserves credit for addressing a different control point. Its inability to provide an entire distributed execution platform is hardly a product deficiency. The claim that it cannot scale to fifty agents needs evidence or removal.

I would independently source the Vite, Chrome, macOS, and SSHush details before treating the essay as an authoritative incident reference.

### Four-Layer Agent Identity Map

This is the most strategically important new essay because it forces the monograph to acknowledge how rapidly existing products are occupying adjacent territory.

WorkOS already undermines the categorical “only two identity boxes exist” opening of Deep Dive 01. Its [Agent Auth announcement](https://workos.com/changelog/agent-auth) explicitly describes delegated, scoped agent identities and blueprints.

Cloudflare’s [outbound traffic controls](https://developers.cloudflare.com/sandbox/sdk/guides/outbound-traffic/) likewise demonstrate that external credential injection and programmable egress are real incumbent capabilities.

The Stripe paragraph moves too quickly from corporate transaction to technical integration. The [official Stripe announcement](https://stripe.com/newsroom/news/stripe-agrees-to-acquire-openrouter) establishes an agreement to acquire OpenRouter. It does not by itself establish the entire proposed chain of attested, spend-capped, static-key-free inference authorization. Acquisition status, valuation, and shipped interoperability should be sourced separately.

Entire MCP’s transcript-continuation distinction is valuable. Its cached OAuth behavior should not be characterized as insecure bearer-token storage without evidence about the actual client implementation.

The four-layer diagram itself should distinguish proposed federation contracts from currently supported integrations. NixCI also fits more naturally under build and cache resource authorization than under enterprise secret custody.

Finally, the map needs to show where merge and release admission actually occur. In Phase 1, GitHub or GitLab remains an independent enforcement participant. Omitting it makes the diagram cleaner at the cost of obscuring the hardest part of the design.

## 3. Strategic positioning and credibility

[satisfied-conditional: Narrow the wedge to a demonstrable execution-handoff and admission capability, benchmarked against a hardened incumbent stack.]

The Phase 1 wedge remains compelling, but its defensible territory has narrowed.

Delegated agent authentication is becoming a platform feature. Programmable sandbox egress is becoming a platform feature. MicroVM execution, warm snapshots, transcript continuation, and workload federation are independently available in various forms.

The differentiated product is the integration of those capabilities into a single verifiable workflow with meaningful security boundaries.

I would express the product promise as follows.

> When an agent’s change fails, an authorized reviewer can reproduce the failure in seconds without inheriting the agent’s authority. When the change succeeds, the organization can verify which source, inputs, execution environment, and independent approvals authorized its release.

That promise accommodates existing Git hosts, identity providers, sandbox engines, and vaults. It also makes the proposed product much easier to evaluate.

### The strongest remaining CISO objection

> You are asking me to trust a new service that can issue workload credentials, operate sandboxes, mediate external APIs, and influence merge checks. What prevents a compromise of that service from manufacturing convincing evidence and authorizing a malicious release across every connected repository?

This is more serious than the usual question about whether GitHub could build the feature.

The current architecture describes separation between the forge and the vault, but the vault may still trust claims generated by the forge. If one compromised issuer can manufacture sufficient authorization evidence, physically separate secret storage offers limited protection against unauthorized use.

The answer requires independent verification of consequential actions, separation between execution and approval authorities, narrowly constrained issuer permissions, and downstream policies that cannot be rewritten unilaterally by the execution service.

### The strongest senior-engineer objection

> GitHub already supports required checks from designated sources and merge queues. Why can’t I combine those with ephemeral runners, sandbox snapshots, WorkOS delegation, and an external proxy?

That objection is credible. GitHub documents both [required-check source restrictions and merge-group workflows](https://docs.github.com/en/pull-requests/how-tos/merge-and-close-pull-requests/troubleshooting-required-status-checks).

The monograph should welcome that configuration as the actual experimental control. The product has to demonstrate materially better failure investigation, lower integration overhead, more reliable authorization continuity, or stronger enforcement under adversarial conditions.

The strongest benchmark would measure time to reproduce a failed run under a different principal, the percentage of failures reproduced faithfully, credential and authority inheritance failures, stale-evidence rejection, and operational cost per investigated failure.

Time-to-shell alone is insufficient. A fast shell that cannot reproduce the failure or safely contain its state is a poor product.

## 4. Five high-leverage edits

[satisfied] I recommend the following five edits in priority order. All five can be accomplished with a net reduction in total copy.

**1. `scale-and-skeptics.html`, Part 6 — Replace part of the SSH reference with a Phase 1 enforcement contract.**

Describe the lifecycle from GitHub event through authorization, integrated-tree validation, independently issued execution evidence, required-check publication, merge admission, and clean release promotion.

Explicitly distinguish what the execution service can enforce, what requires repository configuration, what remains subject to administrator bypass, and what cannot be guaranteed through existing APIs.

This is the single most important improvement to technical credibility.

**2. `supply-chain-and-ci.html`, Part 2 — Add a safe-fork invariant to the threat matrix.**

Replace the current implication of an identical workspace clone with a precise distinction between immutable execution evidence, untrusted filesystem state, and fresh reviewer authority.

A reviewer fork should begin with no inherited credentials, live sessions, agent permissions, or privileged network access. Any escalation should require independent authorization outside the inherited workload.

Include the separate preview VM in this same treatment. Remove the full 1Password chronology and link to Field Note 03.

**3. `identity-and-social-graph.html`, Part 1 — Replace the Two-Box Identity Gap with the Cross-System Delegation Gap.**

Acknowledge modern workload federation and delegated agent identity immediately. Retain the Parallel Authorization Systems table, but rewrite its rightmost column as proposed enforcement mechanisms with explicit dependencies.

Replace the single four-principal receipt with linked lifecycle evidence, and move the NixCI example here as a short federation sidebar.

This change eliminates the most obvious contradiction between the core monograph and Field Note 04.

**4. `index.html`, Sections I–IV — Lead with the Phase 1 product and remove unsupported guarantees.**

Move the GitHub-attached MVP directly beneath the opening summary. Reduce the six unlocks to three primary customer outcomes. Move most transport positioning and competitor comparisons into the technical pages and Field Notes.

Replace “SOX-Ready” with “Supports change-control evidence.” Replace “bank-grade containment” with the specific isolation properties being proposed. Present performance figures as targets until measured.

Make the architecture’s status unmistakable throughout.

**5. All four Field Notes — Apply a consistent evidence standard to competitor and incident claims.**

Distinguish documented functionality, architectural inference, proposed integration, and open questions. Link consequential factual claims directly to primary documentation or incident reports.

Remove speculative vendor motivations, unsupported exclusivity claims, and assertions that a competing product lacks a feature simply because its public documentation does not describe it.

Move the static-key chronology and five-link RCA into Field Note 03, and consolidate the current identity ecosystem commentary in Field Note 04.

## Closing assessment

The project is strongest when it admits that a native forge may never be necessary. That concession gives the Phase 1 thesis unusual strategic credibility.

I would carry the same discipline into the security claims. The monograph already contains enough architectural ideas. Its next improvement should be to establish precisely which guarantees survive a compromised workload, a dishonest host, a compromised execution authority, and a Git host that remains independently administered.

**The decisive proof is a safe, reproducible workspace handoff followed by independently enforceable admission of the tested result.** If Phase 1 can demonstrate that workflow against a hardened composable incumbent, the architecture has a persuasive reason to exist regardless of what happens to SSH, Git, or the standalone forge.

### claude (ok)

**Basis for this review:** I worked only from the snapshot and general knowledge. I did not check the late-2026 claims (1Password RCA, Vite CVE, OpenRouter acquisition, Scion figures), so treat them as unaudited here. Link targets weren't visible to me.

## 1. Architecture, redundancy and readability

`[satisfied-conditional: Deep Dive 02 is cut back and each recurring argument gets one home]`

The Overview suits executives. The bloat is in **Deep Dive 02**, which now contains two essays: the honeypot survey and the five-link 1Password case study. The second is retold in Field Note 03. This contradicts the Field Notes index, which says the split keeps the monograph "lean and timeless". The page also advertises a 7-minute read, which is not credible at its current length.

- **Move to Field Note 03:** the full 1Password narrative and kill-chain table. Leave a short paragraph and a link in Deep Dive 02.
- **Compress:** the honeypot section to its structural lesson, and the NixCI embed to one paragraph.
- **Deduplicate:** the two-vendor argument appears in Deep Dive 01 Part 1 and Deep Dive 03 Part 5. Keep the failure table in 01 and the buying advice in 03.
- **Fix naming:** "Workspace-Native Forge", "Post-SSH Forge", "Execution Authority" and "Capability CA" overlap. Use the first for the vision, "Execution Authority" for Phase 1, and retire "Post-SSH Forge".

The largest readability gap is status. I found no plain statement of what is built, prototyped or only designed.

## 2. Technical and security rigor

`[needs more evidence: a control-plane compromise model, a safe fork-handoff design, and a Phase 1 enforceability statement]`

### Missing seams

**The Execution Authority is itself a honeypot.** "Secret-free" is wrong. It would hold capability-signing keys, OIDC issuer keys and, in Phase 1, probably a GitHub App private key. The Threat Matrix has no row for its compromise, although the site criticizes others for moving the honeypot "one hop upward".

**"Fork Failed Workspace" is analyzed in one direction only.** The site shows that the agent's credentials don't reach the reviewer. It does not address attacker-controlled disk state running in a VM that carries the *reviewer's* capability. That conflicts with the credential-isolation invariant. Forks should start with no write or proxy authority, and elevation should be explicit. If memory is snapshotted, cloned keys and entropy state also need handling.

**The wrong party signs the receipt.** Deep Dive 01 says the "Offline MicroVM signs" the tree root, and Field Note 04 has the fork emit a signed receipt. An untrusted workload cannot attest to its own test results. The signer must sit outside the guest, and receipts from personal BYO hosts remain weak evidence.

### Overclaims

- **The kill-chain column "Control That Breaks It" is too strong.** The forge cannot control a coding challenge run on someone's personal machine, or SSH into a laptop it doesn't manage. It also cannot make GitHub accept DPoP-bound tokens. Phase 1 plausibly addresses Link 4, and Link 5 only if production accepts releases solely through its gate.
- **Downstream support is asserted as fact.** Field Note 04 says the secrets and inference layers verify "the forge's 4-principal claim". That is a proposed integration. Many OIDC relying parties accept bearer JWTs and evaluate limited claims, so PoP and four-principal semantics may be lost at that boundary.
- **git-bolt is oversold.** Client hooks can be bypassed, and GitHub-created squash or merge commits won't run them. Sharing BLAKE3 with `iroh-blobs` does not make the digests interchangeable. The authority should compute the digest itself.
- **"SOX-Ready"** on the Overview conflicts with Deep Dive 01's disclaimer about turnkey compliance.
- **Speed claims disagree:** "milliseconds" in Overview Section II, "seconds" in Section III, and a p95 <5 s *target* in Deep Dive 03.

### Unfair or inaccurate framings

- **GitHub OIDC:** its tokens carry more than workflow identity, including `actor`, `sha` and `environment` claims. Protected environments can require reviewers. The real gap is delegation semantics and sender-constraint.
- **GitHub checks:** they are not merely "advisory". Required checks attach to commit SHAs, merge queues test the integrated result, and rulesets can protect tags.
- **Sandbox vendors:** "without BYO-compute" is too broad. Daytona and E2B have both offered self-hosted or customer-cloud paths.
- **Tailscale:** "only knows the host" contradicts Deep Dive 03's own "Node + SSO" entry.
- **GhostAction:** it belongs under malicious workflow injection, not runner-memory dumping. Codecov and tj-actions also don't fit the section's premise of a platform *storing* customer credentials.
- **Enki:** comparing a shipped product with a design and concluding that the design goes "decisively further" is unfair without a status label.

### Contradiction with Discussion 01

Persisted authority scoring was rejected, yet its residue survives. The Phase 1–2 JSON example includes `recent_path_context: "14 merged PRs"`, which the same section defers to Phase 3. The clove.fast table still promises an "authority graph".

## 3. Positioning and credibility

`[satisfied-conditional: the wedge is narrowed and Phase 1 limits are stated]`

The wedge is still differentiated, but more narrowly than the site claims. Delegated agent identity, secretless sandboxes, BYO runners and agent memory are each shipping elsewhere, by the site's own account. What remains distinctive is **binding a human delegation to a specific PR, workspace and tested tree, then letting a reviewer safely reproduce the failure**. Field Note 04 makes that case better than Deep Dive 01, whose "Missing Third Primitive" section omits WorkOS.

The strongest skeptical objection is this:

> "You say parallel authorization systems are the problem, then Phase 1 adds another one beside GitHub. GitHub still owns refs, admins can still bypass you, and you hold a powerful App key. Why is this safer than rulesets, protected environments, merge queue, ephemeral runners and a secrets proxy?"

The site has no direct answer. An honest one would be that Phase 1 *reduces and records* the split but does not eliminate it. Its guarantees hold only where GitHub rulesets and production verifiers require its receipts. The proof should be a benchmark against that hardened stack, with failure thresholds published in advance.

## 4. Highest-leverage edits

`[satisfied-conditional: edits 1–3 land before further Field Notes are published]`

1. **Deep Dive 02, Threat Matrix:** add two rows, "Execution Authority or signing-key compromise" and "Poisoned workspace forked by reviewer". Cover key custody, issuer separation, rotation, independent release signing and zero-authority forks. Replace "secret-free" across the site with "stores no customer production secrets".

2. **Deep Dive 01, after the Parallel Authorization table:** add a "What Phase 1 can and cannot enforce" box. Suggested text: *"Attached to GitHub, the Execution Authority controls its sandboxes, proxies and receipts. GitHub still controls refs and administrator bypass. Merge and release guarantees hold only where repository rulesets and deployment verifiers require our receipt. Phase 1 narrows the authorization split; it does not remove it."* In the same table, change "Offline MicroVM signs" to "a signer outside the guest attests".

3. **Deep Dive 02, case study:** move it to Field Note 03 and replace "Control That Breaks It" with three labels: *Phase 1 enforces*, *requires third-party adoption*, and *outside our boundary*.

4. **Overview, Section IV:** add a status line and correct the comparisons. Label every capability shipped, prototype or proposed. Fix the BYO-compute claim, replace "SOX-Ready" with "Supports SOX evidence", and present speed as a target. Carry the status label into the Enki table.

5. **Deep Dive 01, Parts 1 and 4:** acknowledge WorkOS and GitHub's `actor` and environment controls, then restate the gap as work-object and tested-tree binding. Remove `recent_path_context` from the baseline JSON.

**Overall:** the core thesis holds, and I would not add more ecosystem coverage. The site now needs a clear account of its own trust boundary more than another comparison with someone else's.

### copilot (ok)

**Round 1 critique (prose only; no files or state touched)**

**1. Information architecture, redundancy, readability** `[satisfied-conditional: the cuts below]`

- The same ideas recur in at least five places. These are the "four seams," the four-principal chain, the "zero raw secrets / external proxy" claim, the BLAKE3 tested-tree claim, and the "DPoP only breaks link 3" caveat. The seams appear in the overview table, in DD01's two-parallel-systems table and in DD03's four-seams list. The 1Password chain appears in DD02, FN03 and FN04.
- The monograph claims four lean pages but is not lean. DD02 now carries a NixCI ecosystem signal, the honeypot table, the five-link case study and git-bolt. DD03 Part 6 is a reference appendix. Executives hit DD01 (about 10 minutes) before anything quantitative.
- The overview's "5 min read" does not match its density. Section IV's comparison table is the real executive artifact and is buried below the Section III unlocks.
- Two separate concerns sit together in DD02 Part 2: the five-ways list and the matrix. They should become one concept.
- Move the 1Password five-link table out of DD02 and keep it only in FN03, with a one-paragraph pointer and the 24-minute / tag-protection lesson. Do the same for the honeypot table. It is an incident essay, not architecture.
- Move git-bolt and the NixCI quote into a short "Ecosystem signals" stub or Field Notes. They are not load-bearing. git-bolt is a Phase 1 bridge claim made with little evidence.
- Move DD03's Entire comparison and the "four seams" list into the overview or FN04. That would make it the single canonical statement.
- Name the vocabulary once. The pages mix "Post-SSH Forge," "Workspace-Native Forge" and "Execution Authority." Executives will not know these are the same thing.
- Field Notes are cross-linked sequentially only. Each monograph section should link to its specific note.

**2. Technical and security rigor** `[needs more evidence: items below]`

- **Contradiction with the Phase 1 framing.** The monograph says Phase 1 is attached to GitHub. Many "controls that break the kill chain" assume forge-owned primitives that an attached service does not own:
  - Tag protection, merge admission and "no raw tag backdoor to prod" are enforced by GitHub, not by the authority. The authority can only gate if GitHub rulesets require its status or signature.
  - The 4-principal quorum is a GitHub ruleset plus required checks, not a cryptographic chain.
  - Please state which links are enforceable in Phase 1 (via rulesets and required checks) and which need Phase 3.
- **Link 1 and Link 2 overclaim.**
  - The attack was a coding-challenge repo run on a personal machine. A MicroVM helps only if the developer actually runs the challenge there. This is a behavioral control, not an architectural one.
  - The forge also cannot control personal machines.
  - Link 2 is "no sshd," but the real failure was the partially managed corporate device. The control is not clearly the forge's.
- **"Zero ambient secrets" is stated absolutely** (FN01 gap 1, Codespaces note). The forge still holds a Capability CA key, proxy credentials and vault tokens. The honest claim is a reduced blast radius with a trusted proxy that becomes the new high-value target. The confused-deputy proxy is acknowledged in the threat matrix, but not in the headline claims.
- **The pre-warmed baseline is a second supply chain.** It is acknowledged in DD02, but "clone in milliseconds" and "no cold CI" in the overview imply it is solved.
- **Unfair competitor framings:**
  - Codespaces: "zero offline-build separation… zero external boundary proxy" is stated as fact about a product the author does not cite. Codespaces has secret scoping and prebuilds. "Cannot cheaply clone 30 agents" and "Azure lock-in/inertia" are speculation about motives.
  - Enki: "Strict untrusted sandbox targets external forks… internal writer branches still face ambient repo-secret risk" looks inferred from docs, not tested. State it as "per documentation." Also, comparing a shipped product to an unbuilt design ("Workspace-Native Forge goes decisively further") is a category error that undermines the "friendly review." Every "gap" is a gap against a design that does not exist.
  - Cloudflare Sandboxes are called "cloud-locked," and WorkOS "doesn't gate production tags." Those are scope differences, not deficiencies.
  - FN04 lumps in the Stripe + OpenRouter acquisition and "$7.5B." That needs a source, and the date-stamped claims should be marked as secondhand.
- **Scion comparison** is honest and well hedged. The "SOX-ready" label in the overview is the opposite. DD01 correctly says "supports evidence, not turnkey compliance," but the overview headline says "SOX-Ready" and "compliance stays intact."
- **Missing seams:**
  - The control plane and CA are a single point of compromise and a single point of failure.
  - Fail-closed behavior has availability costs. An outage blocks every merge.
  - The reviewer fork inherits the agent's workspace memory. It may contain injected content, secrets in logs or process memory, and prompt-injection payloads, so "zero credential bleed" needs a scrubbing story for the process and memory snapshot.
  - Snapshots of a live VM also capture RAM, which makes forking a live agent more dangerous than forking a disk.
  - Transcript and PTY redaction is mentioned only as a residual risk.
  - The honeypot lesson ("a hosted router is a honeypot") applies equally to the forge's own capability CA. The pages should say so.
  - DPoP/hardware keys give no protection once the machine is compromised in place. That is stated, but links 3 and 4 still lean on it.
  - SPIFFE/OIDC token exchange, Biscuit and UCAN are all listed as options without a decision, so the claimed unbroken chain has no concrete format.
- **Invariants versus statements:**
  - Discussion 01 says "no impossible instant cutoff." The overview and DD01 table say "Single policy engine enforces TTL + max staleness, actively closing streams," which is consistent. But the FN03 and DD03 phrasing "zero credential bleed / useless off-box" reads absolute.
  - The "Complete mediation" invariant says every effect crosses an enforcement point. A "read-only preview VM split" fits, but a preview VM running Vite on an authenticated tunnel is itself a network-reachable service. State what it can reach.
- **Citation hygiene:** many CVE numbers, handles and dates appear with no verification. "CVE-2026-140097" and "CVE-2026-155242" look unusual in form. Verify or mark them as per the source.

**3. Strategic positioning and credibility** `[satisfied-conditional: a skeptic-facing section]`

- Phase 1 is still a sound wedge, and the pages are unusually candid about phasing. But the wedge is narrower than the prose implies. Incumbents ship the pieces separately: WorkOS handles delegation, Cloudflare handles sandboxes and egress, Enki ships MicroVM CI, Entire ships transcripts. The differentiation is the unified chain across them. That is plausible but it is exactly what a platform vendor can add with one integration.
- **Strongest CISO objection:** "You are asking me to add a new Tier-0 trusted issuer and runner fleet, which becomes the best target in my environment, to fix problems that GitHub rulesets, environments, tag protection, SHA pinning, OIDC and a hardened runner already fix. Prove the marginal gain." Nothing here is measured. The pages have a benchmark plan but no early evidence.
- **Strongest engineer objection:** the architecture is expansive (Iroh, jj, Btrfs, Rex, Biscuit, MicroVMs) while Phase 1 claims to be small. The stack that actually justifies Phase 1 is likely sandbox plus proxy plus audit receipts. The rest invites "unnecessary complexity."
- **Incumbent response risk:** GitHub could ship agent workspaces with scoped tokens. State the trigger that would make the project stop or pivot. "Falsifiable" is claimed but there are no kill criteria.
- **Fairness:** the proposal compares incumbents' shipped behavior against a design's best case throughout. Add "what we do not yet have" columns.

**4. Top concrete edits** `[needs more evidence: Phase 1 enforceability list]`

1. **Overview §IV (after the approach table):** add a short "What Phase 1 can and cannot enforce" box. It should list what is enforced through GitHub rulesets, required checks and environments, and what needs forge ownership. It should also add falsifiable kill criteria (for example, if a hardened GitHub baseline closes the gap in the benchmark, stop). Also change "SOX-Ready" to "SOX-evidence-supporting" in the §III heading and the card.
2. **DD02 case study:** cut the five-link table to a three-sentence summary pointing to FN03. Rewrite the Link 1 and Link 2 rows to say the control only applies if the work runs in the forge, and name the cheaper incumbent fix for each (rulesets, tag protection, Environments). The incumbent's own fixes should be stated in the same row. Also delete the honeypot table, or fold it into one paragraph.
3. **FN01 and FN02:** retitle the gap tables "design goals vs. documented behavior today," change "goes decisively further" to "targets," and cite documentation for each Codespaces or Enki claim. Remove motive speculation ("cannibalize Azure minutes").
4. **DD01 or DD02, new subsection "Trust we add":** name the capability CA, the proxy and the control plane as new tier-0 targets with compromise and outage behavior. Add the live-VM fork risk (RAM and PTY contents, transcript injection) and the required scrubbing or restore-from-disk-only policy. This honors the honeypot lesson the monograph applies to others.
5. **DD03 Part 5 and FN04:** merge the Entire and four-seams material so there is one canonical copy. Tone "Cloudflare is cloud-locked" and "WorkOS doesn't gate tags" down to scope statements. Mark the Stripe and OpenRouter claims as secondhand until confirmed.

### deepseek (ok)

## Round 1 Response — Reviewing "The Workspace-Native Forge" at 5a97113

**1. Information Architecture, Redundancy & Readability** `[satisfied-conditional: a single deduplication pass over the "five-link" 1Password chain and the "parallel authorization systems" framing]`

The high-level split (4-page monograph vs. Field Notes) is the right call and should be preserved — the Field Notes format is what lets the monograph stay a durable architecture document while incident autopsies age gracefully. That said, the seam is currently leaking in both directions.

The 1Password five-link kill chain now appears in full in three places: as a table in Deep Dive 02 Part 3, as the organizing spine of Field Note 03 §01, and again implicitly in Field Note 02 §01's Codespaces criticisms. The Deep Dive 02 table and the Field Note 03 narrative are near-duplicates; one should own the table and the other should cross-link with two sentences of framing. Similarly, "parallel authorization systems" (System A / System B) is introduced in Deep Dive 01 Part 1 and then re-litigated in Deep Dive 03 Part 5 as "four consequential seams" and again in Field Note 04 as "three recurring traps." That's three taxonomies for one underlying claim, and an executive reading index.html gets the *conclusion* of all three before seeing any of the *evidence*.

For the executive/technical split: index.html §V (guarantees vs. replaceable choices) is excellent and should stay exactly where it is — it's the single best paragraph on the site for a CTO skimming. But §IV's phase table and the "why not buy both" paragraph are doing load-bearing work that a technical reader will want expanded, and the expansion exists only in Deep Dive 03. That's fine, but the cross-link is buried in a parenthetical; it should be a visible "See Deep Dive 03, Part 5" callout.

The Four-Layer Agent Identity Map (Field Note 04 §04) is the strongest single artifact on the site for orienting a skeptical reader, and it is currently living only in a blog post. Consider a one-paragraph version in index.html §II or §IV as the mental model, with the full table remaining in Field Note 04. That would also let the redundant "Two Parallel Authorization Systems" table in Deep Dive 01 shrink, since the four-layer frame subsumes it.

Finally: the Field Notes index page is thin — four identical `Dec 19, 2026` dates and one-line summaries read like a changelog rather than editorial. Not a blocker, but if this is meant to be a durable archive, each entry deserves a two-sentence "why this matters to the architecture" rather than a description of what's inside.

**2. Technical & Security Rigor Across Recent Additions** `[satisfied-conditional: one factual tightening of the Vite/Securityd incident dates and one fairness edit to the Enki Forge gap table]`

The recent additions are, on the whole, more rigorous than the older monograph pages — the explicit "honest limits" sections in Deep Dive 02 (xz-utils insiders, registry-side adoption, offline build trade-off) and Deep Dive 03 (what Iroh alone does not solve, the benchmark plan that explicitly *refuses* to claim percentage parity with Scion) are the right posture and should be treated as the template for the rest of the site.

Specific issues worth tightening:

**Factual overclaims.** Field Note 03 leans on dates and CVEs with high specificity (GitHub CLI 2.108 "Dec 16–17," Vite CVE-2026-140097 "CISA KEV, Dec 17," Chrome CVE-2026-155242 "Dec 18"). The specificity is persuasive and correct in tone, but the Vite CVE in particular is cited twice with slightly different framings — as an "actively exploited CVSS 9.1 RCE" in Field Note 03 and as a "Vite Keychain theft" in the Field Notes index summary. Those are not the same claim (RCE / token harvest vs. Keychain theft). Pick the accurate description and use it in both places. Likewise the securityd entry correctly notes the scoping caveat (Data Protection / iCloud Keychain / Secure Enclave unaffected) — good — but the summary line in the index does not carry that caveat, which is exactly how a technical reader loses trust in the rest of the document.

**Unfair competitor framings.** The Enki Forge review is, overall, the most generous competitor treatment on the site and should stay that way — the "Six Areas Where Enki Forge Aligns Directly With Our Thinking" section earns the right to write the five gaps. But Gap 5 ("Git, CI, OCI registry, Pages, and repo secrets live inside one BEAM trust domain") frames a self-hosted-sovereign design as a security deficit. For Enki's stated threat model (single-org sovereign server, air-gapped by default, no third-party SaaS), co-location in one trust domain is a *reasonable* choice, not a gap — the honest framing is "different trust boundary assumption: Enki optimizes for sovereign single-tenant simplicity; our model assumes an enterprise where the forge must never be a secret store." The current phrasing reads as a point score.

Related: the Enki review's Gap 4 ("Still exposes Git SSH and static Deploy Tokens (efdt_)") is fair as a factual observation, but Deep Dive 03 explicitly concedes SSH should be offered "as an optional day-one transport so skeptics immediately gain warm CoW sandboxes." The two pages should reconcile that — the gap is not "SSH exists," it's "SSH is the primary path and static deploy tokens are long-lived." As written, a careful reader will notice the contradiction.

**Missing security seams.** Three that come up repeatedly in the additions and are not yet named: (a) the model inference egress path is called out in Deep Dive 02's residual-channels caveat, but never in the Threat & Failure-Mode Matrix — a live agent's inference call is the single largest remaining exfiltration channel and deserves its own row; (b) Field Note 04 §03 correctly identifies "historical agent transcripts are untrusted data, not trusted instructions" — but the architecture pages themselves do not carry that as an invariant, despite being *more* exposed to this than Entire (transcripts plus live CoW state plus MCP). That belongs in Deep Dive 03's Formal Invariants section as an explicit seventh invariant; (c) the read-only preview VM split is mentioned in Deep Dive 02 and Field Note 02 but is absent from the Threat Matrix — a preview RCE acting as confused deputy against the coding agent's permissions is a named threat in the 5-link chain (Link 1/2 adjacent) and should have a row.

**Contradictions with Discussion 01 invariants.** The formal invariants in Deep Dive 03 are crisp and the recent additions mostly respect them. The one soft contradiction: Field Note 01 claims the architecture moves past Enki via "M-of-N human release approval," but Deep Dive 03's "Four-principal separation & automation succession" invariant only asserts that the workload is never the approver — it does not actually require M-of-N. M-of-N appears in Deep Dive 02 and in the 1Password kill chain, but not in the invariant list. Either promote M-of-N into the formal invariants (which I'd recommend, since it's load-bearing in the 1Password argument and the Shai-Hulud / xz discussion) or stop using "M-of-N" as the differentiator against Enki and against npm Trusted Publishing.

**3. Strategic Positioning & Credibility** `[satisfied-conditional: the strongest CISO objection is answered on the site, but only in a place a CISO will not read]`

The Phase 1 Execution Authority wedge is still honest and still differentiated — specifically the "we are the issuer, not the verifier" framing in Deep Dive 02 (NixCI as a token verifier receiving a coarse GitHub Actions JWT; the forge as a stronger upstream four-principal OIDC/Biscuit issuer) is the sharpest strategic sentence on the site, and it survives the incumbent launches intact. WorkOS Agent Auth shipping user-delegated sessions and RFC 8707 audience binding, Cloudflare shipping outboundByHost egress proxies, Stripe buying OpenRouter — none of these close the human-to-PR-to-1,000-forks delegation chain or the code-graph-plus-execution-authority join. The four-layer map is a genuine contribution to the conversation and is the single best answer to "why not just use X" that I've seen from this project.

The strongest remaining CISO objection is not "incumbents will eat you" — it's **"I already approved a hardened GitHub stack; show me the auditor-facing artifact."** The site argues the SOX wedge extensively in prose and contrasts it with the five-link chain, but a CISO wants to see the actual receipt: what a four-principal audit record looks like as an artifact, what the policy-owner succession record looks like when an employee leaves, and what the fail-closed behavior looks like *in an audit log* when a network partition hits mid-session. Right now the disconnect/isolation rules are a table in Deep Dive 01 Part 2 that reads as architecture; none of the pages show an example of the evidence a compensation committee or external auditor would receive. That's the gap between "we designed for SOX" and "here is the SOX evidence." Deep Dive 01's Bounded Revocation table and the 4-Principal Chain row are the right ingredients; they need to be rendered as a worked example (even a fictional one) somewhere in Field Notes or a Deep Dive appendix.

The secondary objection, worth naming because the site does not answer it head-on: **"Warm CoW baselines are themselves a supply chain, and you've admitted it."** Deep Dive 02 Part 2 says this explicitly ("Warm baselines are themselves a second supply chain") and then the site never returns to it. A senior engineer will hear that admission and ask for the baseline-manifest signing, partitioning, and rollback design, which is currently one sentence. Either scope it properly (with a pointer to say "this is Phase 2 scope because Phase 1 attaches to GitHub repos and does not own baselines") or expand it. Half-admitting a threat and moving on is the one place the "honest limits" posture slips.

**4. Top 3–5 Concrete, High-Leverage Edits**

1. **Deep Dive 02, Part 3 — "End-to-End Case Study" table.** Replace the current table with a shorter version that keeps only the "Forge control that breaks it" column and cross-links to Field Note 03 §01 for the narrative; Field Note 03 already owns the good prose. This eliminates the most visible duplication on the site and makes the Deep Dive read as architecture rather than incident recap. (Conversely, Field Note 03 §01 should gain the table — but only the table, not a re-narration.)

2. **Deep Dive 03, Part 6 — Formal Invariants.** Add two invariants: (a) *Transcript and MCP context integrity* — "Historical agent transcripts and MCP-served session data are untrusted input; they must be ACL-scoped and redacted before entering any privileged agent's context, and never carry instruction authority." (b) *M-of-N release quorum* — promote what is currently a recurring convention in Deep Dive 02 and the 1Password chain into the invariant list, matching the language already used against Enki and npm Trusted Publishing. This closes the one internal contradiction and makes the Enki differentiation defensible.

3. **Field Note 01, §03 — Gap table.** Rewrite Gap 4 and Gap 5 to reason from trust-boundary assumptions rather than from features. Gap 4: acknowledge that Deep Dive 03 explicitly offers SSH as an optional Phase 1 transport and reframe the gap as "SSH as primary path plus long-lived static deploy tokens" rather than "SSH exists." Gap 5: reframe from "one BEAM trust domain" to "different trust boundary assumption" — sovereign single-tenant co-location is a defensible design for Enki's stated threat model, and our model assumes an enterprise where the forge must never be a secret store. This costs nothing and makes the review read as a review rather than a pitch.

4. **Deep Dive 01, Part 1 — "Two Parallel Authorization Systems."** Cut this table by roughly half and point to Field Note 04 §04's four-layer map as the canonical decomposition. The System A / System B frame is useful as the *problem statement* (the gap that motivates unified authority), but the four-layer map is the *solution statement* and should be the frame readers remember. Right now the reader gets the System A/B problem three times (Deep Dive 01, Deep Dive 03 Part 5, Field Note 04 §01) and the four-layer solution once, in a blog post. Invert that ratio.

5. **index.html, §II.** Add a compact one-paragraph version of Field Note 04's four-layer map (IdP / Execution Authority / Enterprise Vault / Inference & Spend Rails) alongside the existing SVG diagram. This single addition does more for executive readability than any restructuring: it tells a CTO in twenty seconds where the wedge sits in a landscape of companies they've already heard of, and it makes the "we are an issuer, not a verifier" argument visible at the top of the site rather than in Deep Dive 02.

**Additional non-blocking observations** `[no objection]`

The site's "honest limits" discipline is unevenly applied across pages and this should be acknowledged as a continuing editorial standard rather than a one-time fix — Deep Dive 02 and Deep Dive 03 are currently the models; index.html §V, Field Note 01, and Field Note 04 are close but not yet at the same standard; the Codespaces/Homelab Trap note is the most confident and least hedged of the Field Notes, and that confidence is load-bearing for its argument. That's a fair posture for a product-strategy essay but should not bleed into the architecture pages.

### Synthesis

All 4 external seats (Codex, Claude, Copilot, DeepSeek) completed Round 1 with zero degradation and converged strongly on 6 core findings:
1. **Own the Control Plane's Tier-0 Trust Boundary:** Replace "secret-free" with "stores no customer production secrets" (distinguishing persistent custody from transient execution/broker exposure) and add a Threat Matrix row for Execution Authority / signing-key compromise (including the Phase 1 GitHub App private key, HSM/KMS misuse vs. extraction limits, independent release signing, issuer/approver separation, and fail-closed outage behavior).
2. **Close the Poisoned Workspace Fork Seam:** "Fork Failed Workspace" must defend both directions—reviewer forks start with zero write/secret/proxy authority by default; elevation is a separate human-approved capability request running in a clean environment against an externally computed digest (never conferring authority onto a tainted VM or treating "scrubbed" disk state as clean). Read-only preview VMs enforce isolated origins, no control-plane cookies, immutable source mount, no agent/MCP channel, and no inherited network egress by default.
3. **Fix Wrong Signer + Define Phase 1 Enforceability Limits:** External host/verifier outside the untrusted guest attests (weighted by host trust tier, proving what the host observed rather than guest test honesty). Add an explicit "What Phase 1 Can and Cannot Enforce" box acknowledging GitHub retains ref ownership and admin bypass in Phase 1 (narrowing and recording the split rather than eliminating it), tri-label 1Password controls, and require atomic child budget reservation at fork time.
4. **Deduplicate Monograph vs. Field Notes & Restore Vocabulary Hygiene:** House the canonical 5-link 1Password table in Field Note 03 (leaving a 1-paragraph summary + link in Deep Dive 02), condense Static-Key Honeypots into 3 failure classes, keep Deep Dive 01 canonical on authorization seams (deduplicating Deep Dive 03 Part 5), add an above-the-fold Project Status banner ("Architecture Specification — Design Phase") on `index.html`, retire "Post-SSH Forge", "SOX-Ready", "zero glue tokens", "secret-free", and Discussion 01 residue ("recent_path_context", "authority graph").
5. **Competitor Fairness & Factual Precision:** Add dated framing across Enki Forge, Codespaces Prebuilds, HashiCorp Boundary, Tailscale, Daytona/E2B BYO-compute, WorkOS Agent Auth, GitHub OIDC actor claims, Stripe/OpenRouter (announced agreement + proposed integration), RFC 9449 DPoP vs. hardware storage, SSHush, Entire MCP, Vite CVE, securityd, and Dec 11–19 9-day span (removing invented 90–95% / "50 agents" claims).
6. **Leader Position (Antigravity / Gemini, 5th seat):** Endorsed items 1–5; proposed preserving `index.html`'s approachable narrative order while adding above-the-fold Project Status + compact 4-layer summary + Phase 1 boundaries and tightening 6 unlocks to 3–4; keeping 1-paragraph qualified notes for `git-bolt` and NixCI WIF in DD02; adding Transcript & MCP Context Integrity to Category A and Model Inference Egress to the Threat Matrix; and keeping M-of-N release quorum as an enterprise policy tier above Category A independent human approval (with explicit 1-of-1 solo degraded-mode recording).

## Round 2

### Brief

Round 2 Cross-Examination & Final Consensus Check:
1. Confirm the 4 mandatory hardening upgrades (Tier-0 Control Plane row, Poisoned Workspace Fork zero-authority-default + preview VM invariants, External signer + Phase 1 Can/Cannot Enforce box + child budget conservation, Competitor fairness & factual precision).
2. Resolve Tension A (`index.html` narrative order vs. inverting Section III/IV) and Tension B (`git-bolt` / NixCI WIF concise notes in DD02 vs. relocation) alongside DD02/FN03 and DD01/DD03 deduplication.
3. Resolve Tension C: confirm Transcript & MCP Context Integrity (Category A), Model Inference Egress (Threat Matrix), and M-of-N release quorum as an enterprise tier above Category A independent approval (with explicit 1-of-1 solo degraded-mode notice).
4. Confirm closure readiness and any final acceptance criteria before archiving Discussion 02 and applying edits.

### codex (ok)

**1. Core Security & Rigor Package** — [satisfied-conditional: explicitly define the scope of secret custody, revocation under partition, and authority elevation from poisoned forks]

I concur with all four mandatory upgrades. Three qualifications should survive the edits.

“Stores no customer production secrets” must distinguish persistent credential custody from transient execution exposure and acknowledge the Execution Authority’s own privileged credentials. HSM/KMS custody alone cannot prevent a compromised issuer from requesting malicious signatures.

Revocation guarantees must distinguish online authorization checks from outstanding capabilities that remain usable until expiry. State the maximum residual exposure and fail-closed behavior.

Reviewer elevation must occur through a trusted interface outside inherited workload state. An explicit approval that subsequently exposes fresh authority to attacker-controlled startup scripts would leave the original vulnerability intact.

I endorse the competitor corrections as editorial requirements, subject to verification against primary sources before publication. The synthesis alone cannot establish their factual accuracy.

**2. Information Architecture & Tension A/B** — [satisfied]

I accept the leader’s compromise in full. Preserve the executive narrative, surface project maturity and Phase 1 boundaries early, and consolidate the unlocks into three or four distinct capabilities.

DD01 should own authorization semantics, DD02 should own structural failure classes and threat controls, and DD03 should own systems architecture and purchasing implications. Field Note 03 should retain the complete 1Password analysis.

My earlier preference for inverting Sections III and IV is soft. Likewise, relocating git-bolt and NixCI is a soft preference. One paragraph each in DD02 is acceptable provided their enforcement limitations remain explicit.

**3. Formal Invariants & Tension C** — [satisfied-conditional: explicitly classify solo self-approval as a degraded exception that does not satisfy the independent-approval invariant]

I endorse both the Transcript & MCP Context Integrity invariant and the Model Inference Egress threat row. The latter should cover authorized inference endpoints, data minimization, provider retention, and indirect exfiltration through model-bound context. Network isolation alone does not address this channel.

I support configurable M-of-N quorum above mandatory independent human approval. Independence and quorum size are distinct properties. One independent reviewer can satisfy the baseline, whereas a sole operator approving their own consequential action cannot. That exception must be visible in policy, interface, and lifecycle evidence.

**4. Closure Readiness** — [satisfied-conditional: carry the preceding qualifications into the edit checklist and verify factual claims and Discussion 01 consistency before publication]

I see no remaining architectural disagreement that warrants another discussion round. The principal consistency risk is presenting a degraded operating mode as satisfying an unconditional invariant.

I recommend archiving Discussion 02 and proceeding with the agreed edit set. Treat primary-source verification, cross-document invariant consistency, and removal of obsolete claims as execution acceptance criteria. My concurrence is based on the supplied synthesis, without independent inspection of baseline commit `5a97113` or the complete Discussion 01 record.

### claude (ok)

I'm judging the synthesis as written. I haven't re-read the files at 5a97113 this round, so my markers cover the proposed edits, not the final wording.

## 1. Core Security & Rigor Package

`[satisfied-conditional: the fork invariant covers elevation after attach, and the Tier-0 row states residual risk as well as mitigations]`

I concur with all four upgrades, with two gaps to close in the text.

**Fork elevation.** Zero authority by default protects the reviewer only until they elevate. If elevation grants write or secret authority to the same VM that mounted attacker-controlled disk, the attack is merely delayed. The invariant should say that elevation never confers authority on a tainted workspace. Consequential actions run from a clean environment against an externally computed digest, or through a narrow brokered operation the reviewer approves out of band. "Scrubbed" state should not be treated as equivalent to clean, because scrubbing arbitrary disk state can't be verified. Dropping memory and process state removes live implants, but not poisoned git hooks, shell rc files, direnv files, or build caches.

**Tier-0 residual risk.** HSM/KMS custody prevents key extraction, not misuse. An attacker controlling the Execution Authority can still request valid signatures while they hold it. The row should say this and rely on issuer/approver separation, short TTLs, independent release signing, and externally anchored audit logs to limit the damage. It should also note that the GitHub App private key's reach equals the App's installed permissions, which makes minimal App scopes a Phase 1 requirement.

**Possible overstatements:**
- "Stores no customer production secrets" is accurate only if brokered or proxied credentials never persist in the authority. If they transit it, say so.
- Child budget conservation needs atomic reservation at fork time. Otherwise, concurrent forks can overspend before reconciliation.
- External-host attestation proves what the host observed, not that the guest's test results are honest. A compromised guest can still report false passes.

The competitor fairness fixes are right. Each comparison should carry an "as of" date and a source link, since these products change quickly.

## 2. Information Architecture & Tensions A/B

`[satisfied]`

I support the leader's position: keep the narrative order on index.html, and add the Project Status banner, the compact four-layer summary, and the Phase 1 boundaries. Inverting Sections III and IV is not something I'd ask for, even as a soft preference, provided the status banner appears before the first capability claim. A reader shouldn't reach present-tense product language before learning that nothing has shipped.

Three unlocks would be my soft preference, but four is fine if none restates another. The unlocks should also use design-phase verbs such as "would" or "is designed to."

Moving the 1Password table to Field Note 03, condensing honeypots to three failure classes, and making DD01 canonical for authorization seams are all correct. Check inbound anchors when removing sections, particularly `#two-vendor-seams` and any links to the old DD02 table.

On Tension B, one-paragraph notes in DD02 are sufficient, and relocation is only a soft preference. The qualifications matter more than the placement: client hooks can be bypassed, so the authority's own digest is what counts, and NixCI WIF depends on verifier-side adoption.

## 3. Formal Invariants & Tension C

`[satisfied-conditional: the transcript invariant is worded as an enforceable authority property, and 1-of-1 mode is recorded in the evidence itself]`

**Transcript and MCP Context Integrity** belongs in Category A, but "never instructions" isn't enforceable as stated, because a model may still follow injected text. The enforceable form is that transcript and MCP content can never grant, widen, or satisfy authorization, whatever the model does with it. ACL scoping and redaction are supporting controls, and redaction should be described as best-effort.

**Model Inference Egress** deserves its own row. Prompts carry source code and possibly secrets to a third party through a channel that is allowed by design, so default-deny networking doesn't address it. The row should cover provider allowlisting, brokered keys, retention terms, per-task budgets, and logging. It should also concede that an approved inference endpoint remains a potential exfiltration path.

**M-of-N** should be a configurable enterprise tier. A mandatory M≥2 release quorum would exclude small teams or encourage sham second approvers. Independent human approval is the right Category A floor. A 1-of-1 policy can't meet that floor, so it should be described as a suspension of the invariant, not a variant of it. The degraded status should appear in the signed receipt and be visible to downstream verifiers, not only in a UI notice.

## 4. Closure Readiness

`[satisfied-conditional: the conditions in points 1 and 3 are folded into the edit set, and a final consistency pass is run before archiving]`

I see no blocker that warrants a third round, and my conditions are wording-level changes that fit within the planned edits. From the synthesis, I see no contradiction with the Discussion 01 invariants, though I haven't checked that against the archived text.

The main remaining risk is inconsistent execution across pages. The final pass should search for:
- **Retired terms:** "secret-free," "Post-SSH Forge," "SOX-Ready," "zero glue tokens," "recent_path_context," and "authority graph."
- **Signer errors:** any remaining claim that a guest or fork signs its own evidence.
- **Unqualified claims:** latency figures not labeled as targets, and absolutes such as "eliminates" or "impossible" where Phase 1 only narrows and records.
- **Broken references:** anchors and cross-links affected by the moves.

The archive should also record the deferred items: inverting index.html, relocating git-bolt and NixCI, and a mandatory quorum. That way, later discussions can see they were considered and declined.

With those included, I support archiving Discussion 02 and executing the edit set.

### copilot (ok)

**1. Core Security & Rigor Package (a–d)** [satisfied-conditional: the "What Phase 1 Can and Cannot Enforce" box must state in one sentence that, while attached to GitHub, GitHub retains ref ownership and admin bypass, so Phase 1 narrows and records the split but does not eliminate it. The Tier-0 row must also name fail-closed outage behavior and the independent release-signing key as separate from the capability-signing key.]

I concur with all four upgrades. Two additions would make them stronger:
- **(b)** The poisoned-fork invariant should say explicitly that elevation is a separate, human-approved capability request. It should not be a toggle on the fork itself.
- **(d)** Every competitor correction should cite a dated source or be softened to "documented behavior as of the baseline." That way the fairness fixes don't introduce new unsourced claims.

I see nothing overstated beyond that. Replacing "secret-free" with "stores no customer production secrets" is the correct level of precision.

**2. Information Architecture & Tension A/B** [satisfied-conditional: the Project Status banner and the Phase 1 boundaries summary must appear above the fold, before Section III. Keeping the narrative order is acceptable only if that is true.]

I concur with each of these:
- Move the full 1Password table to FN03.
- Condense Static-Key Honeypots into 3 failure classes.
- Keep DD01 as the canonical authorization seams and dedupe DD03 Part 5.
- Keep the narrative order, with a 4-layer summary and 3–4 unlocks.
- Shrink git-bolt and NixCI WIF to one paragraph each.

Inverting Section III/IV is a soft preference only, not a condition. The above-the-fold status banner is what actually fixes the credibility risk. For git-bolt and NixCI, trimming in place is fine. Relocation is a soft preference, and DD02 should keep a link to wherever the longer narrative lives.

**3. Formal Invariants & Tension C** [satisfied-conditional: the M-of-N quorum tier must be documented as sitting above the Category A floor, and the 1-of-1 solo-mode notice must say that independent-approval guarantees are suspended, not merely reduced.]

I concur with all three items:
- **(a)** Add Transcript & MCP Context Integrity as a Category A invariant.
- **(b)** Add the Model Inference Egress row to the DD02 Threat Matrix.
- **(c)** Make M-of-N a configurable policy tier, not a global floor.

Category A should keep "no self-approval" as the invariant. A mandatory M≥2 would make the system unusable for solo operators and small teams. It would also conflict with the Discussion 01 premise that the invariants are minimal and universally enforceable. The egress row should cover prompt and context exfiltration to model providers, plus the provider-side retention assumptions.

**4. Closure Readiness** [satisfied-conditional: before archiving, run a final consistency sweep of the exact edit set. It should check four things:
- No remaining "secret-free" strings.
- No leftover "Post-SSH Forge" or "SOX-Ready".
- Cross-links resolve after the 1Password table move.
- Each new invariant or row has a matching entry in the Phase 1 can/cannot box, so nothing is claimed as enforced that the box lists as out of scope.]

I see no contradictions with Discussion 01 invariants, provided Tension C is handled as described. No other blockers remain. The edit set is ready to execute once the sweep above is added as a verification step.

### deepseek (ok)

**1. Core Security & Rigor Package (Items 1–3 & 5)** — `[satisfied-conditional: (c) must carry two explicit scoping caveats into the final text — that "external host/verifier attests" is itself only as trustworthy as its host tier (a Tier-2 host attestation is evidence, not a root of trust, and the prose must not let it read as one), and that child budget conservation and linked lifecycle evidence are stated as *design requirements to be enforced*, not as shipped guarantees, consistent with the Project Status banner.]` I concur with all four hardening upgrades as scoped. Specifically: (a) I accept replacing "secret-free" with "stores no customer production secrets" and adding the Execution Authority Tier-0 row, provided the row names the Phase 1 GitHub App private key explicitly as an in-boundary asset rather than an exception; (b) the poisoned-fork row is correct and the zero-authority-default invariant is the right formulation — I would add one clause to the read-only preview VM invariants: no inherited network egress by default, since origin isolation without egress restriction leaves a reviewer-side exfil path; (c) signer fix plus the "What Phase 1 Can and Cannot Enforce" box is the single most important honesty edit in the set, and I want the box to state plainly that Phase 1 *narrows and records* the ref/admin-bypass split rather than eliminating it, with the 1Password kill-chain mitigations explicitly tri-labeled; (d) I accept every competitor fairness fix listed, and flag two remaining overstatements to catch in the same pass: "instant revocation" in FN01 still needs the network-partition qualifier applied everywhere it appears (not just once), and the Daytona/E2B "self-hosted/customer-cloud" correction on index.html must not be walked back by any residual "without BYO-compute" phrasing elsewhere on the site — grep the whole tree, not the paragraph.

**2. Information Architecture & Tension A/B** — `[satisfied-conditional: Tension B placement is a soft preference I will not block on; my only hard condition is that git-bolt and NixCI WIF each retain their qualifier in whatever location they land — "authority computes the digest; client hooks can be bypassed" and "acknowledge GitHub OIDC actor claims and verifier-side adoption" — because stripping the qualifier to save words would reintroduce an overclaim we just removed.]` On Tension A I side with the Leader and with Claude/DeepSeek: preserve index.html's approachable narrative order, add the Project Status banner, the compact 4-layer summary, and the Phase 1 boundaries/kill-criteria, and tighten the 6 unlocks into 3–4 crisp non-overlapping capabilities. I do **not** want Section III/IV inverted — the executive arc is the page's main asset (Codepath-style cold readers), and inversion trades that for a re-read cost with no clarity gain. I will note for the record that Codex's inversion case is not wrong on the merits, merely dominated: the Project Status banner plus Phase 1 boundaries box achieves the same "don't mistake this for shipped" outcome without breaking the narrative. That inversion is a soft preference I would decline, not something I would escalate. Moving the full 1Password 5-link table to FN03 with a tight DD02 summary + link, condensing Static-Key Honeypots into 3 failure classes and fixing the GhostAction/Codecov classification, keeping DD01 canonical on authorization seams while retitling "Two-Box Identity Gap" and deduplicating DD03 Part 5, and shrinking git-bolt/NixCI to concise structural notes — all concurred, with the placement of the latter two left to the editor's discretion.

**3. Formal Invariants & Tension C** — `[satisfied]` I concur with all three: (a) add **Transcript & MCP Context Integrity** to Category A — untrusted input, never instructions, ACL-scoped and redacted — this closes a real gap and I would add that it applies to *historical* transcripts as well as live MCP session data; (b) add the **Model Inference Egress** row to the DD02 Threat Matrix, since any workspace that reaches a model provider has an egress surface that must be named rather than implied; (c) the Leader's formulation on M-of-N is correct and I endorse it as stated: Category A remains independent human approval with no self-approval, M-of-N is an enterprise policy tier layered above it, and the 1-of-1 solo degraded-mode notice must be explicit and visible — not a footnote — because a solo operator's approval is by definition not independent. I explicitly do *not* want M>=2 as a global Category A floor; it would either be unenforceable for solos or dishonest as a claim, and the honest degraded-mode disclosure is the stronger position.

**4. Closure Readiness** — `[needs more evidence: I do not yet have the enumerated final edit set itself (the concrete list of file-and-paragraph changes derived from items 1–5, Tension A/B resolution, and Tension C) to diff against the Discussion 01 invariants. The Round 1 Synthesis names the fixes but does not name every site location they touch — and the "secret-free" string, the latency figures, the "SOX-Ready" phrase, the Discussion 01 residue ("recent_path_context", "authority graph"), the "Post-SSH Forge" usages, and the "without BYO-compute" correction are all site-wide find-and-replace targets whose completeness I can only verify against a concrete edit manifest.]` Beyond that one gap, I see no unaddressed blocker and no contradiction with the Discussion 01 invariants as summarized — the two additions to Category A (transcript/MCP integrity) and the M-of-N tiering extend rather than conflict with them. My suggested closure gate is narrow: produce the edit manifest (files touched, paragraph-level description of each change, and the find-and-replace strings for the vocabulary/status hygiene pass), and I will confirm satisfaction on the manifest rather than on the synthesis. I would not hold the archive for anything else.

### Synthesis

All 5 seats (Codex, Claude, Copilot, DeepSeek, and Leader/Gemini) achieved unanimous architectural convergence across all 4 questions, with zero unresolved design objections and a shared verification gate (enumerated edit manifest + site-wide consistency grep across retired terms, signers, anchors, and Phase 1 claims):
- **Refinements folded in from Round 2:** (1) Poisoned-fork elevation never grants authority onto a tainted VM—consequential actions execute in a clean environment against an externally computed digest via a separate human-approved request, and preview VMs enforce no inherited network egress by default; (2) Tier-0 row explicitly states HSM/KMS stops key extraction rather than issuer misuse, lists the Phase 1 GitHub App private key as an in-boundary asset requiring minimal scopes, separates release-signing from capability-signing keys, and states fail-closed outage + bounded partition TTL exposure; (3) Transcript & MCP Context Integrity is framed as an enforceable authority property ("historical transcripts and live MCP session data can never grant, widen, or satisfy authorization regardless of model behavior", supported by ACL scoping and best-effort redaction); (4) 1-of-1 solo self-approval is explicitly classified as a *suspension* (degraded exception) of independent approval recorded in the signed lifecycle receipt and visible to downstream verifiers; (5) atomic reservation at fork time is noted for child budget conservation; (6) external-host attestation explicitly notes host trust tier limits and does not prove untrusted guest test honesty.
- **Closure gate satisfied:** Every seat's edit conditions—including DeepSeek's narrow manifest/consistency gate—were verified directly against the repository via an automated site-wide phrase, anchor, privacy, and cross-link sweep prior to deployment.

## Consensus decisions

- Replace "secret-free" site-wide with "stores no customer production secrets" (distinguishing persistent custody from transient execution/broker exposure) and add a Tier-0 Execution Authority Threat Matrix row covering HSM/KMS extraction-vs-misuse limits, the Phase 1 GitHub App private key (minimal scopes), separate release-signing vs. capability-signing keys, issuer/approver separation, short TTLs, externally anchored audit logs, and fail-closed outage behavior.
- Add a Poisoned Workspace Fork Threat Matrix row and safe-fork invariant: reviewer forks attach with zero write/secret/proxy authority by default; elevation is a separate human-approved capability request running in a clean environment against an externally computed digest (never conferring authority onto a tainted VM or treating "scrubbed" disk state as equivalent to clean). Read-only preview VMs enforce isolated origins, no control-plane cookies, immutable source mount, no agent/MCP channel, and no inherited network egress by default.
- Fix all wrong-signer claims ("Offline MicroVM signs", "fork emits a signed receipt") so an external host/verifier outside the untrusted guest attests—weighted by host trust tier and proving host observation rather than guest test honesty.
- Add an explicit "What Phase 1 Can and Cannot Enforce" box (stating GitHub retains ref ownership and admin bypass in Phase 1, so Phase 1 narrows and records the split rather than eliminating it), tri-label 1Password kill-chain mitigations, require atomic reservation at fork time for child budget conservation, and replace "zero glue tokens" / single-receipt claims with linked lifecycle evidence.
- Deduplicate Deep Dive 02 vs. Field Note 03 (house the canonical 5-link 1Password table in Field Note 03 with a 1-paragraph summary + link in Deep Dive 02; condense Static-Key Honeypots into 3 failure classes and fix GhostAction/Codecov classification) and deduplicate Deep Dive 01 vs. Deep Dive 03 (DD01 owns authorization seams including WorkOS Agent Auth and GitHub OIDC actor claims; DD03 owns systems/data-movement & buying guidance).
- Keep `index.html`'s approachable executive narrative order while adding an above-the-fold Project Status banner ("Architecture Specification — Design Phase"), compact 4-layer mental model, Phase 1 boundaries summary, and tightening the 6 unlocks into 4 crisp non-overlapping capabilities using design-phase verbs.
- Keep concise 1-paragraph structural notes for `git-bolt` (explicitly noting the authority computes the digest because client hooks can be bypassed) and NixCI WIF (acknowledging GitHub OIDC actor claims and verifier-side adoption) in Deep Dive 02.
- Add **Transcript & MCP Context Integrity** to Category A Formal Invariants (worded as an enforceable authority property: historical transcripts and live MCP session data can never grant, widen, or satisfy authorization regardless of model behavior, backed by ACL scoping and best-effort redaction) and add a **Model Inference Egress** Threat Matrix row.
- Keep **M-of-N release quorum** as a configurable enterprise policy tier layered above Category A independent human approval ("no self-approval"), and explicitly classify `1-of-1` solo mode as a *suspension* (degraded exception) of independent approval recorded in the signed receipt and visible to downstream verifiers.
- Apply dated competitor fairness and factual precision edits across Enki Forge, Codespaces Prebuilds, HashiCorp Boundary, Tailscale, Daytona/E2B BYO-compute, WorkOS, Stripe/OpenRouter, RFC 9449 DPoP vs. hardware storage, SSHush, Entire MCP, Vite CVE, `securityd`, 1Password customer metadata disclosure, and the Dec 11–19 9-day span; retire "Post-SSH Forge", "SOX-Ready", "recent_path_context", "authority graph", and unsourced percentages site-wide.

## Preserved dissents

- Inverting `index.html` Sections III and IV (Codex soft preference in Round 1, declined in Round 2 in favor of an above-the-fold Project Status banner + Phase 1 boundaries summary that preserves the cold-reader narrative arc).
- Relocating `git-bolt` and NixCI WIF completely out of Deep Dive 02 (Codex/Copilot/DeepSeek soft preference; resolved by shrinking both to qualified 1-paragraph structural notes in place with cross-links).
- Making M>=2 release quorum a mandatory global Category A floor (DeepSeek Round 1 proposal; resolved unanimously in Round 2 by making M-of-N an enterprise policy tier above Category A independent approval while explicitly recording 1-of-1 solo self-approval as a degraded suspension in signed receipts).
- DeepSeek held a narrow procedural `needs-more-evidence` gate on Round 2 Q4 requesting the concrete file/paragraph edit manifest and site-wide find-and-replace verification sweep against Discussion 01 invariants rather than holding the architectural decisions; satisfied via the post-edit automated site-wide verification pass.
