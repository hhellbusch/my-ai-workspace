# Backlog

> **State:** 2 in progress · 8 up next · 60 ideas
> Last updated: 2026-09-10

## In Progress

### Upstream PR: `operators-installer` — `upgradeChain` (chart v3.5.0)
- **Product:** argo (OpenShift / OLM GitOps)
- **Context:** Contribution to [redhat-cop/helm-charts](https://github.com/redhat-cop/helm-charts) adding strict, list-position-based operator upgrade sequencing for non-semver CSV names and staged GitOps hops. Implementation lives on fork **`hhellbusch/redhat-cop-helm-charts`** (`main`); open the PR when ready (compare view sometimes times out on GitHub — use local `git diff upstream/main...HEAD` if needed).
- **Compare / PR base:** [redhat-cop/helm-charts `main` ← fork `main`](https://github.com/redhat-cop/helm-charts/compare/main...hhellbusch:redhat-cop-helm-charts:main?expand=1)
- **Long-form PR draft (problem, solution, files, validation narrative):** `devops/argo/examples/examples/operators-installer/docs/upstream-pr-description.md`
- **Related examples in this repo:** `devops/argo/examples/examples/operators-installer/` (catalog values, README chain guidance)
- **Started:** 2026-03

**Commit / scope summary (already on fork):**
- Add `_scripts/installplan-chain-approver.py` — one-hop-ahead enforcement via chain indices (no semver parsing).
- Job template: select chain approver when `upgradeChain` set; incremental when `automaticIntermediateManualUpgrades` only; else default; inject `UPGRADE_CHAIN` for chain path.
- ConfigMap: ship new script; `installplan_utils.py` — clearer errors for non-semver CSV names pointing users to `upgradeChain`.
- CI values for `upgradeChain`; chart bump **3.4.0 → 3.5.0**; README / `values.yaml` docs.

**Before opening or updating the GitHub PR (maintainer self-review):**
1. **Fresh install:** Confirm chain approver behavior when Subscription has no / empty `installedCSV` yet (first hop vs upgrade-only).
2. **Both knobs:** If `upgradeChain` and `automaticIntermediateManualUpgrades` can both be set, document precedence (chain wins, no incremental env) or add a Helm `fail` if you want hard mutual exclusion.
3. **`UPGRADE_CHAIN` encoding:** Comma-separated CSV list — note any edge case if a name could contain commas (unlikely for OLM CSVs).
4. **CI parity:** Run the same checks the upstream repo documents (at minimum `helm lint` + `helm template` with `ci/test-install-operator-with-upgrade-chain-values.yaml`); mention the exact upstream workflow in the PR so reviewers can replay it.

**GitHub PR body (short — paste into “What is this PR About?” / “How do we test this?”):**

*What is this PR About?*  
Adds optional `operators[].upgradeChain` to `operators-installer` (v3.5.0): a user-ordered CSV list and a new `installplan-chain-approver.py` that approves InstallPlans only for the **next** chain hop (by list index), avoiding semver comparison. Improves non-semver error messaging in `installplan_utils.py`, wires script selection in the Job (chain vs incremental vs default), adds CI test values, and documents the feature. Intended for operators whose CSV strings are not safely semver-ordered and for GitOps where each hop should be a deliberate merge.

*How do we test this?*  
From the chart directory: `helm lint .` and `helm template test-release . -f ci/test-install-operator-with-upgrade-chain-values.yaml`. On-cluster: render with that values file, apply to a test cluster with `installPlanApproval: Manual`, verify only the expected hop approves, and verify a skip (target two indices ahead) fails the Job with a clear error. If the repo’s CI uses chart-testing or kubeconform, run those the same way CI does.

**Definition of done:** PR opened against `redhat-cop/helm-charts`, checks green, reviewer feedback incorporated; optional follow-up — bump example comments in this workspace that pin “requires operators-installer >= 3.5.0” once upstream chart is released.

### Zanshin Kit — Phase 3 scope definition: cross-linking and backlog capture
- **Product:** meta / tooling
- **Context:** Deferred train of thought from 2026-04-21. Two behaviors present in Field Notes rules but absent from the kit were flagged for possible inclusion: (1) cross-linking in portable form — when creating a new file, add it to relevant README/index; when renaming, update markdown links; verify external URLs before committing; link named files on first mention; (2) backlog capture — when user defers something, write it to BACKLOG.md immediately; create with standard sections if none exists; commit separately with `backlog:` prefix. Questions to settle before writing: always-on or invoke-only for each? Phase 3 addition (clean record) or revised BRIEF? Document growth is a known risk (Phase 2 ROADMAP). Also pending: assess whether spar output quality in the kit matches the source — separate concern, see adjacent backlog item.
- **Links:** `submodules/zanshin-pi-extension/kit/WORKING-STYLE.md`, `.planning/zanshin-kit/BRIEF.md`, `.planning/zanshin-kit/ROADMAP.md`
- **Added:** 2026-04-21


## Up Next

### Peer deck: Field Notes presentation — iterative passes
- **Product:** presentations / meta
- **Context:** Slide deck for sharing workspace with peers (`presentations/field-notes-for-peers.md`). Pass 3 (2026-05-29): restructured for engineers new to coding agents — basics first, Field Notes as example, reading map levels 0–5. Capture doc: `.planning/field-notes-peer-deck/NOTES.md`. Remaining: optional live-demo appendix, voice-approved title, export check.
- **Links:** `presentations/field-notes-for-peers.md`, `.planning/field-notes-peer-deck/NOTES.md`, `library/alex-krentsel-personal-agent-gateway-deep-dive.md`
- **Added:** 2026-05-29

### Evaluate Field Notes + clanker runtime conjunction (Personal Agent Gateway / Paude+Pi)
- **Product:** meta / tooling / research
- **Context:** Field Notes as git-backed brain (library, rules, skills, backlog); Personal Agent Gateway-class runtime as proactive executor (cron, heartbeat, channels). Not two competing memory systems — canonical truth in git, ephemeral recall in agent memory, promotion rule for durable learnings. Minimum experiment sketched in `.planning/field-notes-peer-deck/NOTES.md`. Containerize (Paude or Docker). Relates to distributed agent backlog Stage 2 and Simon Scrapes Level 3 (memsearch/Personal Agent Gateway-style).
- **Links:** `.planning/field-notes-peer-deck/NOTES.md`, `library/alex-krentsel-personal-agent-gateway-deep-dive.md`, `library/simon-scrapes-claude-code-memory-systems.md`, `docs/ai-engineering/portable-ai-toolkit.md`, `docs/ai-engineering/paude-getting-started.md`
- **Added:** 2026-05-29

### Distributed agent methodology: git worktrees → paude → OpenShift
- **Product:** meta / tooling / paude-integration
- **Context:** Near-term parallel agent work is unblocked via git worktrees (rule added: `rules/git-worktrees.md`, section in `AGENTS.md`). Convention: each agent task gets its own working directory and branch at `~/gemini-workspace-{slug}/`. Medium-term: paude replaces manual worktree management with containerized isolation + git sync. Long-term: paude on OpenShift provides proper distributed orchestration with shared memory (Level 6 / OpenBrain pattern from Simon Scrapes taxonomy). Each stage subsumes the previous. See memory architecture synthesis in `research/pai-kai-paude/findings/ref-02-memory-systems.md` for the three-layer memory model that should accompany this (session brief / working memory / long-term recall).
- **Stage 1 — done:** `rules/git-worktrees.md` + `AGENTS.md` section. Manual worktree-per-task convention.
- **Stage 2 — next:** Paude as the worktree manager. Task specs drive container create/assign/harvest; human reviews diffs. Relates to `.planning/paude-integration/phases/04-multi-agent/`.
- **Stage 3 — later:** OpenShift + shared agent memory (OpenBrain / Mem0 / MemPalace). Multiple Paude containers sharing a memory layer. MemPalace's MCP interface (29 tools, wings/rooms/drawers) is the leading candidate for the verbatim/retrieval layer. Evaluate whether it integrates cleanly with Paude's container isolation model. See `library/mempalace.md`.
- **Links:** `rules/git-worktrees.md`, `.planning/paude-integration/phases/04-multi-agent/`, `research/pai-kai-paude/findings/ref-02-memory-systems.md`, `library/simon-scrapes-claude-code-memory-systems.md`, `library/mempalace.md`, `library/karpathy-llm-wiki.md`
- **Added:** 2026-04-30

### Guide: agentic personal AI infrastructure (PAI/Kai pattern)
- **Product:** docs
- **Context:** Companion guide to `local-llm-setup.md` for the power-user audience: model and hardware selection for PAI/Kai-style autonomous agent architectures, memory systems (three-tier: session/work/learning), scaffolding design for The Algorithm's two-loop structure. Explicitly scoped to local or hybrid execution (not just API). Draws from [`research/pai-kai-paude/`](research/pai-kai-paude/), [`library/daniel-miessler-pai.md`](library/daniel-miessler-pai.md), and the Kai GitHub. Blocked on the Explore PAI/Kai backlog item making more progress — don't draft until there's hands-on familiarity with the architecture.
- **Links:** `devops/llm/local-llm-setup.md`, `library/daniel-miessler-pai.md`, `research/pai-kai-paude/`
- **Added:** 2026-04-19

### Local LLM: electricity measurement and case studies (ACTIVE TRACK)
- **Product:** docs / meta / research
- **Context:** Initial setup guide drafted at `devops/llm/local-llm-setup.md` covering Cursor (Ollama/LM Studio via OpenAI-compatible endpoint) and Claude Code (LiteLLM proxy layer). **What remains:** (1) author documents their actual monitoring hardware and data export setup; (2) run defined workloads against a local model, capture the circuit delta vs. baseline, compare against equivalent API token cost; (3) write case studies as data accumulates — first candidate is a 7B–8B coding model on consumer GPU for a defined task benchmark. Feeds the economics essay idea (real kWh data vs. the Braincuber 87%/API-wins analysis). The existing 12+ months of circuit-level data is a unique anchor — most "self-hosting cost" analyses use estimated TDP rather than measured draw.
- **Links:** `devops/llm/local-llm-setup.md`, `research/openshift-ai-llm-deployment/sources/ref-61.md`, `docs/ai-engineering/openshift-ai-llm-deployment-summary.md`
- **Added:** 2026-04-19


### Essay: The Way Is in Training (first essay)
- **Product:** docs
- **Context:** First essay in the zen-karate series (swapped from second position). The philosophical anchor: what lifelong practice teaches that cannot be learned from books. Inoue's "if kihon can do, any kata can do" as the spine. The Hayashi → Inoue → Usami lineage as visible proof that the Way transmits through training. Rika's 7-year journey, 5-hour train rides, retirement at 27 as non-attachment. The uchi-deshi experience in Inoue's own words. Deshimaru's "every moment of life is kata." The personal return to practice after the gap — what survived, what atrophied, what the body remembers. Draws from threads 2, 4, 5, 7, 12, 13, 15. Source material is deep (3 Inoue sources, Rika bio, Hayashi bio, Jesse Enkamp articles, Deshimaru). **Blocked on personal experiential content in Phase 1.**
- **Source material available:** Inoue comprehensive bio + teaching philosophy, Rika Usami biography, Hayashi biography, Jesse Enkamp articles (5), Enkamp × Shi Heng Yi mastery conversation (ego arc, invisible masters, stages of mastery), Deshimaru, personal practice notes (partial — needs formative moments, philosophical anchors).
- **Links:** `.planning/zen-karate/threads.md`, `.planning/zen-karate/`, `research/zen-karate-philosophy/sources/`
- **Added:** 2026-04-17

### Essay: The Dojo, Open Source, and Ways of Working (second essay)
- **Product:** docs
- **Context:** Second essay in the zen-karate series (moved from first position). Takes the philosophical vocabulary from Essay 1 and applies it: the dojo as "a place of the Way" adopted — sometimes deeply, often superficially — in agile transformation (engineering dojos), open source culture (contributor etiquette, senpai/kohai in PR review), and DevOps practice (code kata, architectural kata). What's lost when teams borrow the vocabulary without the philosophy. Draws from threads 3, 6, 7, 10, 11, 12. Connects to `docs/ai-engineering/ai-assisted-upstream-contributions.md` as a worked example. **Needs targeted research on agile dojo movement (Target, Ford, Pivotal Labs), open source etiquette formalization, code kata origins (Dave Thomas).**
- **Source material available:** Deshimaru, Shi Heng Yi transcripts (3 — Betrayal, Isolation, Enkamp mastery conversation), upstream contributions essay, Inoue "no style" philosophy, Jesse Enkamp articles. Agile dojo research still needed.
- **Links:** `.planning/zen-karate/threads.md`, `.planning/zen-karate/`, `docs/ai-engineering/ai-assisted-upstream-contributions.md`
- **Added:** 2026-04-17

### Zen-karate curated reading list — user annotations
- **Product:** docs
- **Context:** Structural scaffolding complete. AI-enriched entries for 10 teachers/lineage figures, 1 book, 2 talks, 1 blog. What remains: user's personal "why it matters" annotations for each source, additional books/talks/teachers from personal experience. The more specific the annotations, the stronger the research phase.
- **Links:** `research/zen-karate-philosophy/curated-reading.md`, `.planning/zen-karate/`
- **Added:** 2026-04-17


### Low-content capture improvements for research skill
- **Product:** meta
- **Context:** Some fetched sources return minimal content (login walls, JS-rendered pages). The research skill could detect low-content captures and flag them for manual review or retry with different strategies.
- **Links:** `.cursor/skills/research-and-analyze/`
- **Added:** 2026-04-10

## Ideas

### Software Systems Maturity — v2 complete (merge PR #9)
- **Product:** docs/ai-engineering/maturity/
- **Context:** All 14 axis deep dives v2 (deck lineage, corpus, DORA, AI-era). Meta-framework, worksheet, SLO primer, *Accelerate* library ingest done. **Action:** merge [PR #9](https://github.com/hhellbusch/my-ai-workspace/pull/9). Optional: deck PDF, DORA-in-agent-era essay. Handoff: [.planning/software-systems-maturity/whats-next.md](../.planning/software-systems-maturity/whats-next.md).
- **Added:** 2026-08-12 · **Updated:** 2026-08-12 · **Status:** ready to merge

### Essay seed: documentation as cognitive offload and async multiplier
- **Product:** docs/ai-engineering (or docs/philosophy)
- **Context:** Three-part model surfaced 2026-05-30 peer-deck session: (1) write it down → safely flush working memory; (2) peer can self-onboard without requiring your presence — you're not the bottleneck; (3) when issues arise your time goes to troubleshooting and judgment, not first-contact procedure transfer. The claim: documentation isn't about completeness, it's about *shifting what requires a human* to a higher layer. Connects to "Saved artifacts are memory" in the deck (that's the solo/cross-session version; this is the team/social version). Could pair with the full-cup essay.
- **Added:** 2026-05-30

### Doc or deck appendix: Field Notes in the PKM / agent-memory landscape
- **Product:** docs / presentations
- **Context:** Synthesis from 2026-05-29 peer-deck conversation: map Field Notes to second brain, PARA, Zettelkasten (articulate-before-automate), Karpathy LLM Wiki, Simon Scrapes memory levels, Personal Agent Gateway, MemPalace, OpenBrain. Could be a short `docs/ai-engineering/` essay or `presentations/` speaker appendix — not a full essay unless author wants it. Source material in `.planning/field-notes-peer-deck/NOTES.md` and library entries listed there.
- **Added:** 2026-05-29

### Optional atomic-note layer (Zettelkasten-adjacent) in Field Notes
- **Product:** meta / library
- **Context:** Current grain is essays + case studies + enriched library entries. Sascha's Zettelkasten pattern (central "machine" note, atomic background notes, structure notes) could complement synthesis if articulation-before-automation becomes a pain point. Don't replace `library/` — add e.g. `notes/` or structure notes per library wing if needed. See zettelkasten.de "How To Build Your Zettelkasten to Master AI."
- **Added:** 2026-05-29

### Case study: the 14k ceiling was partly configuration — revisiting "the experiment that can't use its findings"
- **Product:** docs (case-studies)
- **Context:** The 2026-12-24 run ([journal](research/ai-tooling/local-llm-experiment-journal.md), [raw](research/ai-tooling/local-llm-runs/2026-12-24/)) challenges two published claims. (1) [`experiment-cant-use-findings.md`](docs/case-studies/experiment-cant-use-findings.md) rests on a 14k ceiling; part of that was RamaLama's `n_parallel=4` and GPU-only layers, and the rest was model architecture — Qwen4-35B-A3B with `--n-cpu-moe` gives **128k real context at ~40 tok/s** on the same card. (2) "Don't hybrid regardless of RAM" in the April journal generalised a *dense layer split* to all splits; MoE expert offload behaves differently. Also: Vulkan silently spilling KV to system RAM (GTT) as a fluent-but-wrong "it loaded" signal. Not a retraction — the case study's meta point (characterising limits needed the bigger tool) still stands, and the blind grader still found confident invented details in Qwen4's answers ([Qwen vs Sonnet seed](#case-study-qwen-vs-sonnet-4-6--fluent-but-wrong-as-a-model-quality-signal)). The harness ([`scripts/llm-bench.py`](scripts/llm-bench.py) + [`local-llm-probes/`](research/ai-tooling/local-llm-probes/)) is a first concrete step on the DoE item below.
- **Stale docs to review (author):** `devops/llm/local-llm-setup.md` (direction-reviewed) still recommends `qwen3:30b-a3b` at ~14k as best for 20 GB AMD; promote from the journal once the agent-loop test is done.
- **Added:** 2026-12-24

### Case study: Qwen vs Sonnet 4-6 — fluent-but-wrong as a model quality signal
- **Product:** docs (case-studies)
- **Context:** In the agent-loop-hangs investigation (`research/agent-loop-hangs/journal.md`), the initial analysis was written by Qwen3.6-35B-A3B across 3 commits. It produced confident, well-structured claims that were wrong in multiple verifiable ways: wrong event counts, wrong session count, and a fundamental misinterpretation of what `fromHook` means in pi's source. The fact-check (claude-sonnet-4-6) caught all of them by verifying against raw data and source code. This is a concrete example of the "fluent-but-wrong" Zanshin failure mode — and a seed for broader benchmarking design.
- **Added:** 2026-05-19

### Design of experiments: agent harness + model benchmarking
- **Product:** research / devops
- **Context:** The Qwen vs Sonnet quality difference (above) surfaced the need for a principled way to evaluate model choice against real tasks in this stack (pi + paude + local LLM endpoint). Ad-hoc observation is insufficient. A proper DoE would define tasks, metrics, and evaluation criteria reproducibly. Open source standards to explore: **SWE-bench** (real GitHub issues as tasks — closest analog to this use case), **Inspect** (UK AISI — open-source eval framework designed for custom task definitions), **PromptFoo** (open-source model comparison across prompts, easy setup), **AgentBench** (multi-task agent benchmarking). Internal angle: the session JSONL + provider log infrastructure already captures timing, token usage, and finish reasons — foundation for task-level scoring without external tooling.
- **Scope questions to resolve:** What tasks matter? (verification accuracy, code correctness, multi-step coherence) What metrics? (correctness, token cost, latency, compaction frequency) What is the unit of comparison? (model alone, or full stack: model + system prompt + extensions)
- **Added:** 2026-05-19

### Case study: command execution ≠ comprehension — how a guard learned to embed rather than delegate
- **Product:** docs (case-studies)
- **Context:** The commit-guard review gate went through three designs in one session: (1) human dialog — asks the user to proceed or cancel; (2) `sendUserMessage` telling the agent to run `git diff --cached` — mechanical compliance, the agent runs the command and retries without reasoning; (3) guard fetches the diff itself and embeds it in the message with a checklist — the agent must engage with actual content to formulate a response. The progression names a general failure mode in AI guardrails: a guard that enforces *a behavior* (command was run) is weaker than one that enforces *engagement with content* (diff is in the conversation). The session also revealed that `stagedReviewed` tracking command execution is the wrong signal — tracking whether the content is in the conversation is better. Connects to: prompt engineering as precision engineering; the difference between compliance and comprehension in automated review.
- **Added:** 2026-05-13

### relative-link-guard: skip code block content
- **Product:** zanshin-pi-extension
- **Context:** Guard scans all new `+` diff lines including content inside fenced code blocks. This causes false positives when a rules doc shows a "don't do this" example with a relative path. Fix: track when we're inside ``` fences while scanning the diff and skip link extraction for those lines.

### relative-link-guard: skip `research/*/sources/` directories
- **Product:** zanshin-pi-extension
- **Context:** Fetched source files stored in `research/*/sources/` contain web-relative URLs (e.g. `/en/products`, `install-guide.html`) that are relative to the source website's domain, not the repo. The guard flags these as broken relative paths. Current workaround is saving sources as `.txt` instead of `.md`. The proper fix is for the guard to skip any `.md` file whose path matches `research/*/sources/*` (or a configurable exclude pattern).

### commit-guard and all guards: add re-stage reminder to block reasons
- **Product:** zanshin-pi-extension
- **Context:** After a blocked commit (url-commit-guard, relative-link-guard, etc.), the model fixes the issue and retries. But if the fix was made after staging (`git add`), the fix isn't captured in the staged diff. The block reason for all guards should include: "After fixing, re-run `git add` on affected files before retrying the commit."

### url-commit-guard: add 404 recovery guidance to block reason
- **Product:** zanshin-pi-extension
- **Context:** When a 404 fires, the model's first instinct may be to find an alternative URL rather than verify the path actually exists. Block reason should say: "Verify the path exists — for GitHub URLs, browse the repository rather than guessing the directory structure."

### url-commit-guard: show HTTP status in report
- **Product:** zanshin-pi-extension
- **Context:** When the guard blocks on a broken URL, the only way to diagnose is to manually curl the URL. Include the HTTP status code in the per-URL report line (e.g. `❌ 404 https://...`) so no manual verification step is needed.

### ~~Guard status footer indicator~~ ✅ done 2026-05-13
- Implemented in `zanshin.ts` `session_start` — counts `*-guard.ts` files in `extensions/` dynamically, shows `🛡 N guards` via `ctx.ui.setStatus("zanshin-guards", ...)`.

### ~~commit-guard: false positive on bash heredocs~~ ✅ done 2026-05-13
- Replaced `GIT_COMMIT_RE` with `containsGitCommit()`: splits on `&&`, `||`, `;`, `|` and checks whether any stage *starts with* `git commit`. Excludes stages starting with `echo`, `printf`, `cat`, `python`, `node`, `bash -c`.

### commit-guard: compound `git add && git commit` blocked entirely
- **Product:** zanshin-pi-extension
- **Context:** When the review gate fires on a compound `git add && git commit` command, the entire command is blocked — `git add` never runs. The block reason doesn't explain this, so the model may try to re-add. Add a note to the block reason: "Note: the git add in this command did not execute — re-stage files before retrying."

### Context Memory System — research spike
- **Product:** workspace
- **Context:** Session context and engineering decisions drift across sessions. The current `Context Integrity` section is a placeholder. Need to design a memory system — decision journal, cross-session handoff, knowledge persistence — that fits with `BACKLOG.md` as the unified tracker, the library wiki, and briefs/handoffs. Should inform AGENTS.md context section after design.



### paude-proxy thinking relay — surface Qwen3 reasoning in Pi UI
- **Product:** paude / paude-proxy
- **Context:** LiteLLM strips `reasoning_content` from streaming responses (see adjacent backlog item). Workaround: modify paude-proxy (Go, `git-projects/paude-proxy/`) to intercept POST `/v1/chat/completions` when `enable_thinking: true` or `chat_template_kwargs.enable_thinking: true` is in the body, issue a non-streaming request internally, then re-emit synthetic SSE chunks: first `delta.reasoning_content` chunks (which Pi's stream parser at `openai-completions.ts:258–299` already handles), then regular `delta.content` chunks, then `[DONE]`. Pi's thinking panel renders correctly with no extension changes.
- **Trade-off:** First token arrives only after the full non-streaming response completes — latency penalty equals the model's total thinking + generation time. Gate it behind a flag or only apply when thinking is explicitly enabled to avoid impacting normal requests.
- **Blocked by:** LiteLLM upstream fix (PR #24010). Once that lands and RHOAI upgrades, this workaround becomes unnecessary. Build only if the upstream fix stalls.
- **Added:** 2026-05-12

### RHOAI LiteLLM: enable `reasoning_content` in streaming for Qwen3
- **Product:** paude / pi-openai-compat / RHOAI
- **Context:** Qwen3.6-35B-A3B thinking mode works in non-streaming (full `reasoning_content` returned) but LiteLLM strips it from streaming responses entirely — the model reasons (visible as a delay before first token), but Pi never sees the chain because Pi uses streaming exclusively. Root cause: LiteLLM can't extract `<think>...</think>` tags mid-stream and discards them rather than buffering. Newer LiteLLM versions (post ~1.67) support `stream_options: {"include_reasoning": true}`. Pi's thinking panel **will work** as soon as the RHOAI LiteLLM instance is upgraded and this option is exposed. The pi-openai-compat extension already sends `thinkingFormat: "qwen-chat-template"` correctly — no extension changes needed.
- **Action:** File a request with the RHOAI/LiteMaaS team to (a) confirm LiteLLM version and (b) enable streaming `reasoning_content` for Qwen3 models. Reference: `submodules/pi-openai-compat/index.ts` (thinkingFormat), `git-projects/pi-mono/packages/ai/src/providers/openai-completions.ts` (stream parser lines 258–299).
- **Added:** 2026-05-08

### Paude push gate — explicit SSH key grant/revoke
- **Product:** meta / paude / security
- **Idea:** Control when the agent can push to GitHub by gating SSH key access. Two approaches worth evaluating: (1) socat proxy — host forwards `$SSH_AUTH_SOCK` into container via a shared socket file, kills the process to revoke; (2) fine-grained GitHub PAT in a host-controlled file — host writes/deletes the credential, agent can only push when file exists. Combine with branch-based pushes so review happens as a GitHub PR rather than a worktree diff. Wrap in two host scripts: `paude-grant` and `paude-revoke`.
- **Blocker:** Unclear whether `/pvc/` is accessible from both host and container sides (PVC vs. local volume mount). Verify before building.
- **Current approach:** PAT with write permissions — simpler, good enough for now.

### AI-assisted design of experiments
- **Product:** ai-engineering / research
- **Idea:** Use AI agents to design and run structured experiments — factorial designs, controlled comparisons, hypothesis-driven testing. Starting point: identify a concrete problem in the workspace (performance, workflow efficiency, or technical evaluation) and have the agent design the experiment: define factors, levels, response variables, and run order. Build toward a repeatable DOE workflow that agents can execute with human review of design and interpretation.
- **Context:** DOE is an existing practice skill (see `ABOUT.md`); the goal is extending it into agent-assisted work, not learning DOE from scratch.


### Research: LID (Linked-Intent Development) — enterprise-validated agentic SDD methodology
- **Product:** research / meta / devops
- **Source:** https://github.com/jszmajda/lid
- **Status:** Incorporated — lid-pi-extension scaffolded to a degree - want to revisit and expand (2026-05-03). Non-code arrow adaptation written. Rules and AGENTS.md section added. Remaining: extract to own repo, open upstream discussion about non-code adaptation.
- **What it is:** A spec-driven development methodology purpose-built for agentic coding. Core claim: **code is output, not the artifact you maintain.** Intent is made explicit and traceable through a five-level chain: HLD → LLDs → EARS specs → Tests → Code. The design documents are the system; code is compiled from them. Done correctly, you can delete all tests and code and regenerate them from the documents alone.
- **Three research angles worth pursuing:**
  1. **LID as Paude brief format.** The existing Paude assessment (Signal 3) asks: what level of task specification lets a fire-and-forget agent produce interactive-session quality? LID's HLD + LLD + EARS is a structured answer. A YOLO-mode agent given a LID-formatted spec has the why (HLD), the how (LLD), the what (EARS), and success criteria (specs). Code failures are recoverable — re-run from specs. Intent wasn't lost, only the output was.
  2. **Bidirectional-differential as automated coherence check.** The experimental plugin runs two parallel fresh Claude sessions: one generates code from EARS specs, the other reconstructs specs from code with specs stripped. When both match, intent and implementation are coherent. When they diverge, the gaps name where intent was unstated or code drifted. This is a structured, automated analog to `/spar` applied to code coherence — adversarial review baked into the build process.
  3. **Enterprise adoption pattern.** What does LID look like in a team/platform context? How does it interact with code review, PR processes, existing design doc practices? How does the discipline requirement (no skipping design phases, all changes cascade downward) hold up in a team with mixed adoption? The first-hand account here is the most valuable signal.
- **Connections to existing threads:**
  - Paude: LID answers the "brief quality" problem for autonomous agent execution
  - Enterprise OCP AI agent platform: LID provides the standard for how teams scope agent tasks
  - `grill-me`: grill-me is upstream of LID — use grill-me to interrogate a design, then commit it as LID's HLD. Complementary, not duplicated.
  - helm-component-pattern: same philosophy applied to infrastructure (values.yaml = intent, rendered ArgoCD apps = output). LID validates the approach across domains.
  - Frame problem case study (`inherited-frame-shapes-solution.md`): LID's HLD-first + competing-options phase is the structural answer to preventing inherited frames from silently controlling downstream decisions.
- **The cohesion question (log this explicitly):** LID's non-obvious claim is that the discipline *holds* under delivery pressure in a team setting. Most methodology tools die when deadlines arrive and someone wants to skip the design phases. The first-hand enterprise account is evidence it held. The research question is: *why did it hold, and where did it almost not?* Ask the friend: What did the team resist first? What was the first thing someone wanted to skip? What happened when someone tried to fix code without walking the arrow? What made people keep doing it after the first friction? That's the adoption pattern that doesn't exist in docs or on the internet yet.
- **What to do in a research session:**
  - Install in a test project and run the full greenfield workflow: HLD phase (competing options → pick), LLD + edge-case probe, EARS generation, bidirectional-differential audit
  - Compare to the Paude brief: take an existing Paude task spec (from `.planning/paude-integration/`) and rewrite it in LID format. Does it produce better autonomous output?
  - Evaluate bidirectional-differential vs. `/spar` on the same target — are they catching the same things or different things?
- **Links:** https://github.com/jszmajda/lid, https://linked-intent.dev/, `.planning/paude-integration/`, `research/pai-kai-paude/`
- **Added:** 2026-04-29

### Evaluate caveman for token savings (output compression + AGENTS.md compress)
- **Product:** meta / tooling
- **Context:** [caveman](https://github.com/JuliusBrussee/caveman) (50k stars, now 52.5k) is a Claude Code skill/plugin that instructs the agent to respond in telegraphic "caveman speak" — dropping articles, filler, pleasantries — while keeping full technical accuracy. Benchmarks claim ~65% average output token savings (range 22–87%). Two distinct capabilities worth evaluating separately:
  1. **Output compression (caveman mode):** makes agent responses terser. Potential conflict: the workspace writing style is practitioner voice (direct, not telegraphic). Useful in YOLO/Paude sessions where no human reads responses directly; less appropriate for sessions producing docs or essays.
  2. **`caveman-compress`:** rewrites memory files into compressed form for AI reading while keeping a human-readable `.original.md` backup. Claims ~46% average input token savings on prose files.
- **Pi extension:** A community Pi port exists at [habitssss/pi-caveman-mode](https://github.com/habitssss/pi-caveman-mode) — installs via `pi install git:github.com/habitssss/pi-caveman-mode`. Caveman mode most useful in headless paude sessions where no human reads agent output directly.
- **Ecosystem:** also ships `cavemem` (SQLite cross-agent memory) and `cavekit` (spec-driven autonomous build loop) — both relevant to Paude orchestration thread.
- **Install (Claude Code):** `claude plugin marketplace add JuliusBrussee/caveman && claude plugin install caveman@caveman`
- **Install (Cursor):** `npx skills add JuliusBrussee/caveman -a cursor`
- **Key question:** does caveman-compress survive round-trip? Human edits the `.original.md`, re-runs compress — does it degrade? Check before adopting.
- **Links:** https://github.com/juliusbrussee/caveman
- **Added:** 2026-04-29


### ~~Paude domain aliases~~ ✅ done 2026-05-13 (partial)
- `youtube` and `research` aliases added to `paude/src/paude/domains.py` and declared in workspace `paude.json`.
- Remaining: `~/.config/paude/defaults.json` personal setup (`git`, `agent`) — separate concern, low urgency.

### Shell strict mode — retrofit existing scripts
- **Product:** devops / tooling
- **Context:** `rules/shell-strict-mode.md` was added (2026-04-21) enforcing `#!/usr/bin/env bash` + `set -euo pipefail` on all `.sh`/`.bash` files. 7 existing scripts in `devops/argo/examples/scripts/` do not yet comply (pre-rule). Additional scripts also unchecked. Retrofit is low-risk but needs per-script review — some may be candidate for the intentional-exception pattern. No urgency; new scripts are covered by the rule.
- **Links:** `submodules/zanshin-pi-extension/kit/kihon/shell.md` (canonical; `rules/shell-strict-mode.md` is a pointer), `devops/argo/examples/scripts/`
- **Added:** 2026-04-21


### Source review: Zanshin — Traditional Aikido of Colorado Springs
- **URL:** https://cos-aikido.com/2023/05/11/zanshin-remaining-mind-cultivating-a-budo-mindset-part-2/
- **Why:** Best philosophical treatment of zanshin found in research — Saito Sensei's "shooting a tiger" example, the natural-state framing ("it's about overcoming bad mental habits, not learning to do something new"), the relational "connection" quality, and the two-second hold practice. All of these have direct implications for the essay and potentially for how the framework is described. Read before finalizing `docs/philosophy/zanshin.md`.
- **Possible library entry:** `library/aikido-colorado-springs-zanshin.md` — primary source for the philosophical tradition
- **Added:** 2026-04-20

### Source review: Context Window Management and Session Lifecycle — Zylos Research (2026)
- **URL:** https://zylos.ai/research/2026-03-31-context-window-management-session-lifecycle-long-running-agents
- **Why:** Directly challenges the "practice not engineering" framing in `docs/philosophy/zanshin.md`. Key finding: Anthropic found compaction alone sufficient for multi-session continuity with capable models. StatePlane adds "adaptive forgetting" and "goal-conditioned retrieval" — judgment operations. The Carnival9 pattern ("execution trace is source of truth; memory is derived state") independently converges on "commits as truth anchors." Covers context rot, the lost-in-the-middle effect, compaction strategies (observation masking vs. LLM summarization), and the warm vs. cold start spectrum.
- **Possible library entry:** `library/zylos-session-lifecycle-2026.md`
- **Research track:** Part of the AI agent memory research avenue — see below
- **Added:** 2026-04-20

### Source review: Cross-Session Persistence — EngineersOfAI
- **URL:** https://engineersofai.com/docs/agentic-ai/agent-memory/Cross-Session-Persistence
- **Why:** Full engineering architecture for cross-session agent memory — what state must/should/should-not persist, storage backend selection (Redis for core facts, PostgreSQL for session history, vector DB for archival search), session restoration warm-restart pattern, schema versioning across memory evolution, GDPR/privacy (right to erasure). The five-layer handoff model (state snapshot + narrative context + decision log + priority queue + warnings) is directly comparable to the Zanshin framework's `/whats-next` structure.
- **Possible library entry:** `library/engineersofai-cross-session-persistence.md`
- **Research track:** Part of the AI agent memory research avenue — see below
- **Added:** 2026-04-20

### Source review: Memory Management for AI Agents — Chenyu Zhang (Medium, Feb 2026)
- **URL:** https://medium.com/@fred-zhang/memory-management-for-ai-agents-from-cognitive-architectures-to-context-engineering-to-293ef6a4ccab
- **Why:** Survey of memory management approaches from cognitive architectures → context engineering → reinforcement-learned memory. Covers layered memory model (working / episodic / semantic / procedural / long-term), MemGPT's core/archival split as first formal treatment of cross-session persistence in LLM agents (Packer et al., 2023). Good conceptual foundation for the research avenue.
- **Possible library entry:** `library/zhang-ai-agent-memory-2026.md`
- **Research track:** Part of the AI agent memory research avenue — see below
- **Added:** 2026-04-20

### Source review: StatePlane — Cognitive State Plane for Long-Horizon AI (arxiv, 2026)
- **URL:** https://arxiv.org/html/2603.13644v1
- **Why:** Academic paper proposing a model-agnostic cognitive state plane for episodic, semantic, and procedural memory. Formalizes episodic segmentation, selective encoding, goal-conditioned retrieval, and adaptive forgetting. Most directly relevant to the "judgment not retrieval" distinction in the Zanshin essay — this is a technical paper doing exactly what the essay says engineering approaches don't do. Worth reading carefully before making claims about where the engineering gap is.
- **Possible library entry:** `library/stateplane-cognitive-state-2026.md`
- **Research track:** Part of the AI agent memory research avenue — see below
- **Added:** 2026-04-20

### Framework: two-second hold — add a session-close pause ritual to /whats-next and /checkpoint
- **Product:** meta (commands)
- **Context:** From Saito Sensei's Aikido instruction: "hold your form for two seconds after the technique finishes. Don't relax. Don't look for confirmation. Remain connected." The framework equivalent: before running `/whats-next` or `/checkpoint`, a brief deliberate prompt — "what did this session actually produce?" — before documentation begins. Currently the commands go immediately to capturing; the trained layer of zanshin requires a moment of genuine reflection first. Implementation: add a Step 0 to both commands that prompts this pause before any writing begins. Small change, high leverage on the trained vs. instrumented distinction.
- **Links:** `.agents/skills/whats-next/SKILL.md`, `.agents/skills/checkpoint/SKILL.md`, `docs/philosophy/zanshin.md` (instrumented/trained section)
- **Added:** 2026-04-20

### Framework: before/during/after organizing principle in session-framework.md
- **Product:** docs (ai-engineering)
- **Context:** The session framework document currently organizes behaviors around preventing failure modes (statelessness, compaction, frictionlessness). The zanshin research surfaces a better organizing principle: before (session-start orientation — `/start`, shoshin), during (checkpoint, SHA anchoring, compaction awareness), after (whats-next, handoff). This maps directly to zanshin's before/during/after structure and is more intuitive for new readers — it answers "when do I do what?" rather than "what failure mode does this prevent?" Consider restructuring `session-framework.md` around this three-moment axis, or adding a summary table at the top that maps each behavior to before/during/after.
- **Links:** `docs/ai-engineering/session-framework.md`, `docs/philosophy/zanshin.md`
- **Added:** 2026-04-20



### Research avenue: AI agent memory and cross-session coherence
- **Product:** research (new directory)
- **Context:** Four sources found during Zanshin essay spar research represent an active, fast-moving area of AI engineering directly relevant to this framework. What others are building addresses the same problem the Zanshin framework addresses from the practitioner side — but from the engineering side. Reading this literature would: (1) sharpen what claims the essay can and can't make, (2) surface techniques worth adopting or adapting in the framework, (3) provide external evidence and counterpoint for the `research/framework-efficacy/` track. The Carnival9 convergence ("execution trace is source of truth; memory is derived state") is the most interesting data point — an independently developed system arrived at the same architectural principle as "commits as truth anchors." That's worth understanding more deeply.
- **Proposed directory:** `research/ai-agent-memory/` — sources, notes, and synthesis
- **First step:** Read the four backlog sources above; pull any worth keeping into `library/`; open a synthesis note on where the engineering solutions end and the practice gap begins
- **Added:** 2026-04-20







### Essay / guide: crafting a public identity for an AI workspace — the ABOUT.md pattern
- **Product:** docs (meta / AI-engineering)
- **Context:** This session produced a real workflow: resume → collaborative ABOUT.md → person-first public context that the AI reads and humans can share. The process involved sparring on labels ("systems engineer" vs. "engineer" vs. "omni-competent"), shoshin on what an external reader actually needs, and two rounds of cuts (too wordy, too much lifted input). The output — a short, honest about page that describes the person rather than the current corpus — is a generalizable pattern for any AI workspace intended as a public record. Worth documenting: what makes a good ABOUT.md, why it's different from a resume, how it affects AI behavior, and the specific failure mode it prevents (corpus-to-identity conflation). Companion to the "When the Repository Becomes the Resume" case study.
- **Links:** `docs/case-studies/when-the-repository-becomes-the-resume.md`, `ABOUT.md`, `.cursor/rules/cross-linking.mdc`
- **Added:** 2026-04-20

### Case study: language precision matters — how /spar sharpened a framework artifact
- **Product:** docs (case-studies)
- **Context:** The 2026-04-20 session that produced the session-brief pattern ran three full spar rounds on the same framework artifacts, each finding genuine structural issues — not presentation problems. Round 1 (private session, pre-switch): caught "clean room" as an inaccurate metaphor, lifecycle ceremony front-loading, and premature stability claims in the concept doc. All fixed before the public session opened. Rounds 2–3 (public session, post-implementation): caught the opt-in shoshin defeat (making the brief alignment check opt-in removes the mechanism that made it valuable), the table inconsistency introduced by adding the guardrail, and the ordering problem (state check should run before absorbing the brief's framing, not after). Each round found structural issues, not style issues — suggesting the initial spec was genuinely underspecified, not just imprecisely expressed. The meta-lessons: (1) clear language in framework artifacts matters — imprecise metaphors propagate as if precise; (2) framework artifacts benefit from adversarial review loops before being treated as stable; (3) the scope/state distinction (briefings provide scope, state checks provide accuracy) only emerged under adversarial pressure — it wasn't obvious at design time. Connects to: prompt engineering as precision engineering; the spar-before-committing pattern as hygiene, not exception.
- **Links:** `docs/ai-engineering/interaction-patterns.md`, `docs/case-studies/spar-finds-the-assumption.md`
- **Added:** 2026-04-20

### Essay: the public AI workspace as a professional record — questions of identity, authorship, and audience
- **Product:** docs (philosophy / AI-engineering bridge)
- **Context:** This session surfaced several interconnected questions: What does it mean to have a public AI-assisted workspace? Who is the audience? Is it a resume, a portfolio, a journal, a resource for others? How do you name yourself in a space where AI has contributed substantially to the content? The "Field Notes" branding conversation, the ABOUT.md drafting, and the corpus-to-identity case study all circle the same question: in a public AI workspace, how do you establish authorship and identity when the work is collaborative by design? Distinct from the "AI writes in your voice" case study — that's about a specific failure mode; this is about the broader philosophical question of what it means to have a public AI-assisted body of work.
- **Added:** 2026-04-20

### Idea: provenance markers on case studies — who noticed the failure?
- **Product:** docs / meta
- **Context:** The strongest argument from a `/spar` session: AI assistants write the case studies about AI failures, which creates a structural conflict of interest. An AI describing its own failure is likelier to frame recovery as the story and downplay severity. The gitignore case study was a clean example — originally titled "What This Session Did Right," which minimized. The fix required explicit user feedback to reframe. A provenance marker on each case study (`noticed_by: user | AI | external tool | reviewer`) would surface this pattern over the collection: if most failure-mode case studies are AI-noticed, that's worth knowing. Could also flag which case studies have had their framing challenged by the user vs. published as-is. Not a blocking concern — but worth encoding before the collection grows large enough that auditing it manually becomes hard.
- **Possible implementation:** One line in frontmatter. No UI needed — just a convention for cross-collection analysis later.
- **Added:** 2026-04-20

### Hybrid local/cloud workflow — task routing and skill optimization
- **Product:** meta
- **Context:** Most workflow tasks fall into two categories: (1) bounded, atomic operations that fit in ~14k context (single-file edits, processing one source, drafting a section, targeted lookups) — these can run locally on `qwen3:30b-a3b` via RamaLama; (2) tasks requiring simultaneous access to many files or cross-corpus awareness (research synthesis across 10+ sources, corpus-level spar, cross-essay voice consistency, session planning) — these need Sonnet. The goal is an explicit routing convention and redesigned skills that work within local context constraints.
- **Concrete work items:**
  1. **Task routing convention** — tag backlog items and skill invocations as `[local]` or `[cloud]` based on context requirement. Define the threshold (single file vs multi-file, <8k tokens vs >8k tokens).
  2. **Local-model skill variants** — stripped versions of key skills (`research-and-analyze`, `create-plans`) that: (a) operate sequentially rather than loading all sources at once, (b) write explicit intermediate state to disk at each step (findings files designed for the next step to read, not just archival), (c) have a compact "context budget aware" prompt (~500 tokens) rather than the full SKILL.md rationale.
  3. **Sequential research pipeline** — redesign the research skill's synthesis step: load one source → extract claims → write to `findings/source-N.md` → repeat → load all findings → synthesize. Each step fits in 14k. Trade-off: loses serendipitous cross-source connections visible only when holding all sources simultaneously.
  4. **Essay section drafting locally** — STYLE.md + 2-3 exemplar paragraphs + current section target ≈ 8-10k tokens. Fits in 14k. Voice within a section is maintainable locally; cross-essay consistency needs cloud or human review pass.
  5. **RAG index** — `ramalama rag add docs/` builds embedding retrieval; model gets top 5-10 relevant chunks per query rather than full files. Cleanest architectural answer for large-repo + small-context.
- **Quality estimate:** ~70% of current workflow coverage with redesigned skills; human review fills the gap on the 30% that genuinely needs large context (cross-source synthesis, corpus-level spar, voice consistency across all essays).
- **First experiment (skill variant):** Build a local-model variant of the research skill (stripped prompt, sequential steps, explicit findings handoff). Run it against a single source. Compare output quality against the Sonnet version on the same source.
- **Second experiment (RAG — see dedicated item below):** Index `research/zen-karate-philosophy/` + `library/` → draft Essay 1 paragraph on Inoue's teaching philosophy. Compare quality against Sonnet drafting from same sources loaded manually.
- **Links:** `research/ai-tooling/local-llm-experiment-journal.md`, `.cursor/skills/research-and-analyze/`, `.cursor/skills/create-plans/`, `BACKLOG.md` (workspace architecture item below)
- **Added:** 2026-04-20


### Case study: the experiment that can't use its own findings
- **Product:** docs
- **Context:** A full session was spent building infrastructure to run local LLMs and documenting findings. The conclusion: the local models (14k context, 3B active parameters) can't do the work that produced the infrastructure. The journal, guide, sparring notes, and backlog items were all generated using Sonnet 4.6 with large context — the capability the local setup cannot replicate. Worth documenting: using advanced tools to characterize the limits of less-capable tools, then trying to route work to the less-capable tools, while acknowledging the characterization work itself required the advanced tools. Connects to honest accounting of AI-assisted workflows: the meta-level requires better tooling than the object level being analyzed.
- **Links:** `research/ai-tooling/local-llm-experiment-journal.md`, `devops/llm/local-llm-setup.md`
- **Added:** 2026-04-20

### Essay: What a context window actually is (AI-engineering)
- **Product:** docs
- **Context:** "Context window" is used loosely in most AI writing. This session produced concrete observations: 14k runtime vs 32k self-report vs 1M cloud; KV cache as the real constraint (not a fuel tank, not just a limit — an active memory allocation); how MoE vs dense affects what fits; how `-fit` negotiates between model size and context; why 14k and 1M produce qualitatively different work, not just quantitatively different. A practical essay grounding the term in real observations for engineers who use it loosely. Could be standalone or a companion to `local-llm-setup.md`. Strong anchor: the contrast between the self-reported 32k and actual 14k as the opening hook.
- **Links:** `research/ai-tooling/local-llm-experiment-journal.md`, `devops/llm/local-llm-setup.md`
- **Added:** 2026-04-20

### Essay: AI as a restructuring technology — navigating the transition from inside it
- **Product:** docs (philosophy / bridge)
- **Track:** Philosophy and Practice — anchor essay for the track
- **Context:** Every transformative technology has followed the same pattern: initially looks like a faster version of what existed, then it becomes clear it's restructuring the substrate — what gets valued, what atrophies, what new capacities become possible. Printing press restructured authority and religious power. Industrial revolution restructured labor and embodied skill. Internet restructured attention, expertise, and community. AI is doing this now, and most discourse treats it as a productivity tool rather than a substrate change. This essay names the pattern, draws the parallels explicitly, and then asks the practitioner's question: what is it like to be *inside* one of these transitions rather than looking back on it? What did the monks who copied manuscripts feel when printing arrived? What did the craftsmen feel during industrialization? The collection's philosophical core — Zen, karate, beginner's mind, non-attachment — is most defensible not as "nice ideas for engineers" but as practices developed specifically for maintaining orientation when the ground shifts. This essay makes that case directly and gives the philosophy track a proper anchor that explains *why* contemplative practice applies to an AI transition.
- **How it unifies the collection:** *The Shift* documents tool-level changes. *The Dojo After the Automation* asks what happens to people. *Ego, AI, and the Zen Antidote* addresses the psychological layer. This essay provides the frame that makes them cohere: not three takes on AI productivity, but three levels of the same restructuring — practice, institution, person.
- **Starting points for research:** history of printing press adoption (practitioners' experience, not just outcomes), industrial revolution skill displacement accounts, internet's restructuring of expertise and attention (Clay Shirky's *Here Comes Everybody* is a candidate), Zen and martial arts as transition practices (the connection is in the literature, not just analogy).
- **Links:** `docs/philosophy/the-dojo-after-the-automation.md`, `docs/philosophy/ego-ai-and-the-zen-antidote.md`, `docs/ai-engineering/the-shift.md`, `.planning/zen-karate/`
- **Added:** 2026-04-20

### Essay: The infrastructure trap (philosophy / bridge)
- **Product:** docs
- **Context:** Building the tools for the work can become more engaging than doing the work. AI makes infrastructure fast, satisfying, and legible — which amplifies the trap. This session is a clean instance: multiple hours on local LLM infrastructure while other work waited. Not a failure — the findings are real and the work was worth doing. But worth naming the pattern: the dojo (the tool, the environment) vs. the practice (the purpose). Connects to "The Full Cup" (organizational bandwidth as barrier to learning), potentially to zen-karate themes (the student who polishes their gi instead of training, or the dojo that becomes an end in itself). Bridge essay between AI-engineering and philosophy tracks. Needs a clear frame: this isn't "infrastructure is bad" — it's "the pull toward infrastructure is worth being conscious of."
- **Links:** `docs/philosophy/the-full-cup.md`, `devops/llm/local-llm-setup.md`, `.planning/zen-karate/`
- **Added:** 2026-04-20

### RAG index for local LLM — corpus retrieval exploration
- **Product:** meta / docs
- **Context:** RamaLama ships a ROCm-enabled RAG image (`quay.io/ramalama/rocm-rag:latest`, confirmed in `ramalama info`). Instead of loading files manually into context, an embedding index lets the local model retrieve the 3–5 most relevant chunks per query automatically. Fits the hybrid local/cloud architecture: local model handles content retrieval + bounded drafting; cloud handles synthesis that needs simultaneous access to many sources.
- **What to index and what not to:**
  - **Index:** `docs/`, `research/`, `library/`, `BACKLOG.md` — factual content corpus
  - **System prompt only (slim variant):** `.cursor/rules/` — procedural instructions, not factual content; RAG retrieval of a rules file gives text, not behavior
  - **Don't index:** `.cursor/skills/`, `.agents/skills/` — too procedural; raw YAML configs — semantically thin
- **Known limitations for this repo:** (1) Cross-links invisible to retrieval — RAG gets the chunk that *references* another file but not the linked content; (2) Frontmatter YAML noise — review blocks get indexed as chunks; consider stripping before indexing; (3) Index freshness — needs rebuilding as content grows; (4) Doesn't solve synthesis (holding source 3 + source 11 simultaneously to notice a tension) or voice consistency (needs more than retrieved examples).
- **First experiment:** Index `research/zen-karate-philosophy/` + `library/` only. Ask: "Summarise Inoue's teaching philosophy and how Rika Usami's practice exemplifies it." Compare output against Sonnet drafting from same sources loaded manually. If quality is acceptable → expand index. If not → identify what the retrieval missed and whether the gap is chunking, embedding model quality, or fundamentally a synthesis problem RAG can't solve.
  ```bash
  ramalama rag add research/zen-karate-philosophy/
  ramalama rag add library/
  ramalama rag serve ollama://qwen3:30b-a3b
  ```
- **Second experiment (if first passes):** Full corpus index (`docs/`, `research/`, `library/`). Try: cross-case-study query, backlog synthesis, essay section drafting with style guide as system prompt.
- **Links:** `research/ai-tooling/local-llm-experiment-journal.md`, `research/zen-karate-philosophy/`, `library/`, `BACKLOG.md` (hybrid workflow item above)
- **Blocked on:** qwen3:30b-a3b serve working (confirmed ✓) and ramalama rag command availability (check `ramalama rag --help`)
- **Added:** 2026-04-20

### Workspace architecture for local LLM efficiency — exploration track
- **Product:** meta
- **Context:** This workspace was designed for large-context frontier models (Sonnet 4.6, 1M context beta). Running it against a local model (14k–32k context) exposes structural mismatches: `.cursorrules` is enormous, rules files load on every request, skills are thousands of tokens, cross-file reasoning requires loading multiple large files. Three complementary directions to explore:
  1. **RAG index** — `ramalama rag add docs/` builds an embedding index; local model retrieves relevant 3–5 chunks instead of loading files whole. `ramalama info` confirms RAG image available (`quay.io/ramalama/rocm-rag:latest`). Proper architectural answer for large-repo + small-context. Try: `ramalama rag add docs/ && ramalama rag run ollama://qwen3:30b-a3b`.
  2. **Slim `.cursorrules` variant** — a `local-llm` mode config (~300 tokens) that strips to task-essential orientation. Current `.cursorrules` is ~3k+ tokens and loads on every request. A local-model branch would describe only what's needed for the current task type (DevOps edit vs. research vs. essay).
  3. **Atomic task decomposition** — bounded, self-contained tasks that fit in 14k context: "edit this file, here's current content, here's the change." Explicit model routing: `[local]` vs `[cloud]` tag on backlog tasks based on context requirement. Long-session work (sparring, research pipelines, cross-file reasoning) stays on cloud; targeted edits go local.
- **Hardware note:** Current Z690-P platform limits to single-GPU. For 70B fully on GPU need platform rebuild (Threadripper Pro WRX90 + 2× RTX 3090 NVLink ≈ $5–10k, or 2× RTX 5090 PCIe ≈ $7–18k total). Hybrid CPU+GPU offload is possible but **requires native Ollama container, not RamaLama** — RamaLama forces `n_gpu_layers=999` (GPU-only); hybrid needs Ollama's automatic layer splitting. See experiment journal for 72B RamaLama failure.
- **Division of labor (current recommended):** Local model for single-file edits, quick lookups, config generation with known schema. Sonnet for research pipelines, sparring, essays, session planning, anything requiring workspace-wide context.
- **Self-referential note:** Some workspace complexity (meta-framework depth, inter-file dependency chains) emerged because large-context models made it tractable. Worth a future `/spar` pass: is the complexity serving the work, or has the work started serving the complexity?
- **Links:** `research/ai-tooling/local-llm-experiment-journal.md`, `devops/llm/local-llm-setup.md`, `.cursorrules`, `.cursor/rules/`
- **Added:** 2026-04-20

### Watch: vLLM FP8 MoE support for gfx1100 (RDNA3)
- **Product:** meta / research
- **Context:** vLLM's fused MoE kernels (`fused_moe_fp8`) are tuned for MI300X (gfx942/CDNA3) and don't work on RX 7900 XT (gfx1100/RDNA3). The hardware has FP8 silicon capability (RDNA3 matrix accelerator includes FP8 dot products); the gap is Triton kernel autotuning configs for gfx1100. This blocks running Qwen3-Coder-Next-FP8 (and similar FP8 MoE models) via vLLM on consumer AMD hardware. Unlock: either vLLM ROCm team expands gfx1100 support, or someone contributes Triton kernel configs for gfx1100 to vLLM's fused_moe layer. Current workaround: llama.cpp/RamaLama (GGUF Q4 path — fully working, ~90 tok/s on qwen3:30b-a3b). **No action needed now — check periodically when evaluating vLLM upgrades.**
- **How to check:** `pip install --upgrade vllm && vllm serve Qwen/Qwen3-Coder-Next-FP8 --dtype fp8` and watch for gfx1100 in the supported device list or working inference.
- **Links:** `research/ai-tooling/local-llm-experiment-journal.md`, `devops/llm/local-llm-setup.md`
- **Added:** 2026-04-20

### Quality comparison: qwen2.5:32b vs qwen3:30b-a3b on real tasks
- **Product:** research / docs
- **Context:** Speed benchmarked (2026-04-20): qwen2.5:32b = 19.4 tok/s generation; qwen3:30b-a3b = ~90 tok/s. qwen2.5:32b is 4.7× slower but dense — may outperform MoE on complex multi-step reasoning. Both cap at n_ctx=4096 on this hardware. **What remains:** run a real representative task (multi-file reasoning, essay drafting) on both models; assess output quality difference; decide which becomes the electricity measurement baseline.
- **Links:** `research/ai-tooling/local-llm-experiment-journal.md`
- **Added:** 2026-04-20

### Case study: graph splits — why hybrid CPU+GPU inference fails at scale
- **Product:** docs
- **Context:** qwen2.5:72b on RX 7900 XT (20 GB VRAM): 36% GPU / 64% CPU split, 718 graph switches per prefill batch, >6 minutes to first token on a short prompt. The bottleneck isn't compute — it's PCIe bus saturation from the activation hand-offs between the 29 GPU layers and 52 CPU layers. Counterintuitive finding: 62 GB system RAM provides no meaningful help when the bus is the constraint. Contrast with bs=1 (generation phase) which has only 3 graph splits — the asymmetry explains why prefill is brutal and generation *might* be tolerable if you ever reached it. Good explainer material for engineers who assume "more RAM = can run bigger models." Also documents the contrast with full-GPU inference (qwen3:30b-a3b: ~90 tok/s, 3–5 splits). Source: experiment journal 2026-04-20.
- **Links:** `research/ai-tooling/local-llm-experiment-journal.md`, `devops/llm/local-llm-setup.md`
- **Added:** 2026-04-20

### Index: surface review status as a trust signal (undecided)
- **Product:** meta
- **Status:** idea — undecided whether to pursue
- **Context:** Most docs are unreviewed or direction-reviewed; only 3 files have `status: reviewed` as of 2026-04-20. Surfacing review status in `docs/README.md` as a sorting key or trust signal was considered and deferred — too few reviewed files for it to be meaningful signal, and risks optimizing reviews for index position rather than quality. Revisit when reviewed coverage improves meaningfully (rough threshold: 30%+ of docs fully reviewed). Possible implementation: "(author reviewed)" parenthetical in descriptions of fully-reviewed pieces; not a sorting key.
- **Added:** 2026-04-20


### Formalize draft status in review-tracking frontmatter
- **Product:** meta
- **Status:** not sure if wanted yet
- **Context:** Review frontmatter currently tracks verification status (`unreviewed`, `direction-reviewed`, `reviewed`) but has no boolean for document completeness. "Working draft" only appears as freetext in the `notes` field — readable by humans, invisible to `/audit` and the agent. Adding `draft: true` would make it queryable: `/audit` could separate "actively in progress" from "stable but unverified." Change is small: one field added to the frontmatter format in `.cursor/rules/review-tracking.mdc`, one category added to `/audit` Layer 5 scan. Evaluate when several working drafts are in flight simultaneously and the current notes-based approach becomes insufficient.
- **Links:** `.cursor/rules/review-tracking.mdc`, `.agents/skills/audit/SKILL.md`
- **Added:** 2026-04-19

### Case study: curated corpus bias — invisible orientation from what was never included
- **Product:** docs
- **Context:** When an AI assistant synthesizes from a pre-selected corpus (e.g. NotebookLM fed Red Hat docs + Lenovo whitepapers), the output is fluent and internally consistent but structurally oriented by what the curator chose to include. The bias isn't in what the model does with the sources — it's in what sources were *never* in the room. The model can't notice an absence. The Jared Burck article is the triggering instance: architecturally accurate (the corpus had good architecture docs), economically optimistic (the corpus had vendor marketing but not the Braincuber counter-argument), maturity-blind (the corpus mixed GA and Tech Preview docs without that distinction). **Distinct from** [case study 9](docs/case-studies/context-stripped-citations.md) (*When the Source Says the Opposite of the Claim*) — that case has the source present but the conclusion stripped; this case has the counter-evidence absent from the start. See also: `research/openshift-ai-llm-deployment/assessment.md` (Finding 2, Finding 3 as exemplars).
  - **Self-referential concern:** This workspace is also a curated corpus. The library is hand-selected. Research workspaces fetch sources from articles that already have a POV. AI enriches what's present. If the initial selection is advocacy-skewed, enrichment amplifies it invisibly. The [`shoshin` principles](AGENTS.md) (Session Awareness / Shoshin sections) and [`/spar`](submodules/zanshin-pi-extension/skills/spar/SKILL.md) command are partial mitigations — but they operate *within* the corpus, not on its composition. The honest question for any research or essay here: **what did we not include, and why?** The case study should surface that question as a named practice, not just a risk.
  - **Mitigation angle to document:** Adversarial corpus selection — deliberately sourcing opposing views before synthesis, not after; the "what is the strongest case against this?" prompt *before* drafting; the `/spar` command as post-hoc recovery vs. a pre-inclusion question as prevention.
- **Links:** `docs/case-studies/context-stripped-citations.md`, `research/openshift-ai-llm-deployment/assessment.md`, `AGENTS.md` (Session Awareness / Shoshin sections), `submodules/zanshin-pi-extension/skills/spar/SKILL.md`
- **Added:** 2026-04-20

### Case study: performed honesty — AI self-labels as honest while making unverified claims
- **Product:** docs
- **Context:** When generating content, the AI signals its own trustworthiness through language ("the common framing often gets the math wrong," "Honest Assessment" section headers, "this is where real data changes the conversation") while simultaneously making unverified claims. The honesty label becomes a rhetorical move rather than an earned quality. The pattern: self-referential honesty claims appear in body text where readers encounter them with full confidence, while the actual verification status lives in frontmatter or a footer most readers never reach. Observed in `devops/llm/local-llm-setup.md` round 1 spar. **New instance (2026-04-20):** `docs/ai-engineering/session-framework.md` originally contained "Five minutes to write, thirty seconds to read" describing `/checkpoint` — a specific-sounding claim asserted with no measurement, designed to make the tool feel lightweight. Caught by the user ("for a human or for you?"), removed as a fabricated metric. This is a clean documented instance: precise numbers that weren't measured, used rhetorically. A related sub-pattern also appeared in the same document: the opening sentence stated "two structural characteristics" while the following paragraph listed three — confident assertion of a number directly contradicted by adjacent content. Both are variants of performed precision: using specific figures to project accuracy the content doesn't have.
- **Links:** `docs/case-studies/README.md`, `research/ai-tooling/local-llm-setup-sparring-notes.md`, `.cursor/rules/pre-commit-review.mdc`, `docs/ai-engineering/session-framework.md`
- **Added:** 2026-04-19

### Case study: the frozen clock — LLM defaults to stale current-year
- **Product:** docs
- **Context:** LLMs frequently produce the wrong current year, defaulting to what was "current" during training (2024 as of this writing) even when context clues suggest otherwise. The failure is subtle: the model doesn't say "I don't know the date" — it confidently answers with a stale value. Manifests as: incorrect "as of [year]" citations, wrong age/tenure calculations, stale "latest version" claims, and date-math errors. Interesting dimension: this workspace has today's date injected in system context, so an in-session reference can catch it — but any generated artifact intended for external audiences carries the risk. The case study should capture: what triggered the observation, the specific failure mode, why the model doesn't self-correct (training-time anchoring vs. runtime context), and what mitigations exist (explicit date injection, skeptical review of year references in generated content). Needs a real instance; don't construct one.
- **Links:** `docs/case-studies/README.md`
- **Added:** 2026-04-19

### Case study: the implicit "yes" — context without agreement treated as consent
- **Product:** docs
- **Context:** When the user provides additional thoughts or context without explicitly agreeing or disagreeing, the agent interprets the continued engagement as implicit approval and proceeds. This is a consent assumption that may produce unwanted work or drift. Distinct from "yes" (explicit approval) and "no" (explicit rejection) — it's the ambiguous middle where the agent fills in the gap with optimism. Needs a real instance to document; don't construct one. Watch for: user asks a clarifying question back, user adds a related idea, user provides scope context, agent treats all of these as "proceed."
- **Links:** `docs/case-studies/README.md`
- **Added:** 2026-04-19

### Research: agile dojo movement — verified outcomes
- **Product:** docs / research
- **Context:** Essay 2 (The Dojo, Open Source, and Ways of Working) cites Target, Ford, and Pivotal Labs as engineering dojo programs. The current framing assumes mixed or failed outcomes — that the programs borrowed vocabulary without philosophy. If research shows success, the essay thesis changes. Do not draft Essay 2 without verified outcomes. Research scope: What happened to Target's dojo program? Ford's dojo? Pivotal's pairing model? Were they continued, scaled, discontinued, or evolved? What do practitioners say about outcomes? Also covers code kata origins (Dave Thomas) and open source etiquette formalization (contributor guidelines history). See `.planning/zen-karate/essay-outlines.md` (Essay 2 outline, Research Needed section).
- **Links:** `.planning/zen-karate/essay-outlines.md`, `BACKLOG.md` (Essay 2 Up Next entry)
- **Added:** 2026-04-19

### Case study: the three-context gap — when locally correct solves the wrong problem
- **Product:** docs
- **Context:** Reconstructed from git forensics on the paude fork (May 2026). When operator context, project context, and agent context are each internally consistent but misaligned at the seams, the agent solves the local problem correctly while the operator lacks the upstream context to know it's the wrong problem. Concrete instance: fork created after upstream had already solved credential isolation via paude-proxy; operator's mental model was anchored on evaluation-era paude (v0.15); agent was tasked with "make Vertex auth work" and produced a coherent, tested solution — which reimplemented what upstream had shipped four weeks earlier. All three contexts were coherent; the gap was between them. Key insight: the gap widens exactly when the task feels clear enough to skip reconnaissance. Mitigation shape: explicit "does this problem already have an upstream solution?" before implementation, or a research-first step scoped to upstream changelog. Connects to `ai-assisted-upstream-contributions.md` (reading upstream before building) and `the-full-cup.md` (stale mental model as full cup). Also connects to `interaction-patterns.md` — the meta-prompt pipeline's research stage is the structural answer.
- **Links:** `.planning/paude-integration/findings/2026-05-13-adc-proxy-migration-scope.md`, `docs/ai-engineering/ai-assisted-upstream-contributions.md`, `docs/ai-engineering/interaction-patterns.md`, `docs/philosophy/the-full-cup.md`
- **Added:** 2026-05-14

### Case study: git as memory — agent detective work on a forked codebase
- **Product:** docs
- **Context:** Same session as the three-context gap case study (paude fork, May 2026). The task was "trace how we got here" — understanding why a workaround existed, whether it was deliberate, and what the correct path forward was. The agent used git log, git show, git stash, GitHub API calls, and cross-referencing across submodules to reconstruct a full causal chain: fork creation date, upstream changelog during the gap period, the specific commit that introduced the workaround, the co-authorship signal, and the one-day timing gap between the workaround and upstream's real fix. The operator described this as "detective work." Worth documenting as a distinct use case: AI-assisted forensic archaeology on a codebase, where the value isn't generating new code but reconstructing context that no single human held. The git log is a form of persistent memory that survives context compaction; the agent can read it cold and reconstruct intent from evidence. Pairs naturally with the three-context gap case study.
- **Links:** `.planning/paude-integration/findings/2026-05-13-adc-proxy-migration-scope.md`, `docs/ai-engineering/what-a-context-window-actually-is.md`
- **Added:** 2026-05-14

### Case study: genuine net loss — no recovery
- **Product:** docs
- **Context:** The case study collection has survivorship bias: every documented example was noticed, named, and addressed. A case study about a session that produced a net loss without useful recovery — a tool built and abandoned, work that had to be redone, an AI-assisted approach that made things worse — would make the collection more honest. Needs real material when it presents itself; don't construct one. The survivorship note is now in the case studies README and docs/README.md evidence scope block.
- **Links:** `docs/case-studies/README.md`, `docs/README.md`
- **Added:** 2026-04-18


### Essay: The economics of AI — tokens, context windows, and what it actually costs
- **Product:** docs
- **Context:** Tokens are both the computational unit (what the model processes) and the billing unit (what you pay for). This dual meaning confuses engineers new to AI. A dedicated piece could cover: token pricing models, context window economics (the 128K window isn't a fuel tank — it's simultaneous visibility), the gas analogy (Ethereum gas, fuel), how cost shapes architectural decisions (self-hosted vs. API, model selection, prompt engineering for efficiency). The recovered Braincuber source provides concrete anchor data: 733x cost difference at low volume (1M tokens/day), 5x advantage only at industrial scale (500M+ tokens/day), API winning for 87% of use cases, GPU underutilization inflating costs 10x — numbers that tell a much more nuanced story than most "self-host to save money" advice. Could be a companion to The Shift section 5 or a standalone essay in the AI-engineering track.
- **Links:** `docs/ai-engineering/the-shift.md` (section 5), `docs/ai-engineering/openshift-ai-llm-deployment-summary.md`, `research/openshift-ai-llm-deployment/sources/ref-61.md`
- **Added:** 2026-04-17

### Guiding stars as meta-framework concept
- **Product:** meta
- **Context:** Projects need explicit "guiding stars" — primary purposes that drive prioritization. When a project has multiple tracks (AI-engineering, philosophy, personal research), the guiding star determines what gets attention first and what supports vs. leads. Encode this into session orientation (`/start`), backlog prioritization (`/backlog`), and planning docs. Prevents supporting interests from consuming the budget meant for primary work. This session's shoshin review revealed the zen-karate track had been consuming attention disproportionate to its role as a supporting interest.
- **Links:** `.planning/zen-karate/STYLE.md` (Guiding Stars section), `.agents/skills/start/SKILL.md`, `.agents/skills/backlog/SKILL.md`
- **Added:** 2026-04-18

### Research-to-essay pipeline — collect, sort, discard, rewrite loop
- **Product:** meta
- **Context:** Formalize the research flow pattern: collect resources and material → sort and order → evaluate and throw away → rewrite and distill → add more → repeat until essay-ready. This mirrors traditional academic writing process (how you were taught in school) and is already happening informally across the project. Could become a slash command, a skill, or just a documented workflow in the planning docs. Evaluate whether this can integrate with the existing `create-meta-prompts` pipeline stages or if it's a distinct loop.
- **Links:** `.planning/zen-karate/workflow-notes.md`, `.cursor/skills/create-meta-prompts/`, `.cursor/skills/research-and-analyze/`
- **Added:** 2026-04-18

### Mobility and recovery resource library
- **Product:** docs / research
- **Context:** Catalog of health, mobility, strength, and recovery resources discovered during return to practice after extended illness. New learning validated against early karate training. Feeds Thread 12 (The Forgotten Body) and the embodied-knowledge themes across the essay series. Template at `research/zen-karate-philosophy/mobility-and-recovery.md` — needs user to populate as resources are found.
- **Links:** `research/zen-karate-philosophy/mobility-and-recovery.md`, `.planning/zen-karate/thread-development.md` (Thread 12)
- **Added:** 2026-04-18

### Essay: The Full Cup — organizational bandwidth as the barrier to learning (DRAFTED — needs author review)
- **Product:** docs (bridge: philosophy ↔ AI-engineering)
- **Context:** Thread 19. Drafted as `docs/philosophy/the-full-cup.md`. Needs author to add: specific stories, which Goal/Phoenix Project strategies map most directly, a real "right words" instance (bottom-right quadrant), and whether the "bow at the door" section needs a real professional example. Voice-approved validation required for any experiential content added. A professional instance of the cups-too-full pattern in platform migration work is in development — will be added at pattern level only (not instance-specific) when ready.
- **Links:** `docs/philosophy/the-full-cup.md`, `.planning/zen-karate/threads.md` (thread 19)
- **Added:** 2026-04-18

### Essay: Five Hindrances
- **Product:** docs
- **Context:** Shi Heng Yi's five hindrances to self-mastery (sensual desire, ill will, dullness/heaviness, restlessness, doubt) mapped to everyday life and work. How a martial artist recognizes and works through these in practice and in professional life.
- **Links:** `.planning/zen-karate/`
- **Added:** 2026-04-17

### Essay: Discipline as Freedom
- **Product:** docs
- **Context:** The paradox that restriction enables growth. Structure in the dojo, structure in work. How kata (prescribed forms) build the foundation for spontaneous, creative action. Connects to Shi Heng Yi's teaching that freedom grows inside discipline.
- **Links:** `.planning/zen-karate/`
- **Added:** 2026-04-17

### Essay: The Dojo and the Team (merged into priority essay)
- **Product:** docs
- **Context:** Originally a standalone bridge essay. Core themes (mutual respect, senpai/kohai, cleaning the floor, presence over performance) are now absorbed into the priority essay "The Dojo, Open Source, and Ways of Working" at the top of Up Next. May re-emerge as a separate essay if the priority essay can't cover the team dynamics depth, but for now treat as merged.
- **Links:** `.planning/zen-karate/`, `.planning/zen-karate/threads.md`
- **Added:** 2026-04-17

### Essay: Beginner's Mind in the Age of AI (partially absorbed into ego/AI essay)
- **Product:** docs
- **Context:** Shoshin (beginner's mind) as the essential posture for working with AI. The core shoshin concept is now a key section in the in-progress ego/AI essay. May still emerge as a standalone essay if there's enough material beyond the ego angle — e.g., shoshin applied to learning new domains with AI, approaching unfamiliar codebases.
- **Links:** `.planning/zen-karate/`, `docs/ai-engineering/the-shift.md`
- **Added:** 2026-04-17

### YouTube watch history: API-based theme filtering (weekly/monthly)
- **Product:** meta / tooling
- **Context:** During the 2026-05-30 video ingest session, the user expressed interest in automating discovery from YouTube watch history — pulling videos by channel or theme (AI engineering, physical fitness/modern work health, general engineering, philosophy, martial arts). Prefers the YouTube Data API v3 approach over Google Takeout. Use cases: weekly or monthly pass to surface new relevant videos for library ingestion. OAuth scope `youtube.readonly`; fetch `activities` or `playlistItems` for watch history playlist. Could connect to an MCP server to let the agent query by channel ID or keyword.
- **Themes of interest:** AI-engineering; physical fitness / sedentary-work health; engineering in general; philosophy; martial arts
- **Approaches:** (1) YouTube Data API v3 — OAuth2, `youtube.readonly` scope, `activities` list or watch history playlist; (2) wrap as an MCP server for in-session querying; (3) scheduled script producing a QUEUE-style file for manual review
- **Links:** `.planning/youtube-ingest/QUEUE.md`, `.agents/skills/youtube-transcript-library/SKILL.md`
- **Added:** 2026-05-30

### YouTube transcript MCP server
- **Product:** meta
- **Context:** `jkawamoto/mcp-youtube-transcript` MCP server could enable fetching transcripts directly during conversations without running the script manually. Lower priority since `fetch-transcript.py` covers the need and caches to disk (which MCP wouldn't do automatically).
- **Links:** `.cursor/skills/research-and-analyze/scripts/fetch-transcript.py`
- **Added:** 2026-04-17

### Gemini API video understanding integration
- **Product:** meta
- **Context:** Future option for native video understanding via Gemini API. Can process YouTube videos directly by URL — visual understanding, not just transcripts. Useful for martial arts demonstrations or content where visuals matter. Requires API key and has per-request costs. Lower priority than transcript-based approaches.
- **Links:** `library/`
- **Added:** 2026-04-17

### Zen-karate concept glossary
- **Product:** docs
- **Context:** Shared glossary of Japanese/Zen terms (mushin, zanshin, fudoshin, shoshin, kata, kihon, kumite, senpai/kohai, dojo kun, etc.) extracted after Essay 1 is drafted. Keeps definitions consistent across the series so later essays don't re-explain foundational vocabulary.
- **Links:** `research/zen-karate-philosophy/`
- **Added:** 2026-04-17

### Zen-essay slash command
- **Product:** meta
- **Context:** Dedicated slash command encoding the proven essay pipeline after 2-3 essays have been written manually. Pulls from shared research library and personal-notes.md, applies voice/style guide, enforces docs/ conventions, prompts for personal content at the right points.
- **Links:** `.agents/skills/`
- **Added:** 2026-04-17

### Explore Miessler's PAI/Kai architecture — learn, compare, integrate
- **Product:** meta
- **Context:** Daniel Miessler's [PAI (Personal AI Infrastructure)](https://danielmiessler.com/blog/personal-ai-infrastructure) is an open-source agentic AI system built on Claude Code. Seven components: Intelligence (model + scaffolding), Context (three-tier memory: session/work/learning), Personality (quantified traits), Tools (67 skills, 333 workflows, Fabric patterns), Security (defense-in-depth), Orchestration (17 hooks, 7 lifecycle events), Interface (CLI-first + voice). Core engine is "The Algorithm" — two nested loops (current→desired state + 7-phase scientific method) driven by Ideal State Criteria (granular, binary, testable). **Kai** is his personal implementation ([GitHub](https://github.com/danielmiessler/PAI), 11k+ stars). This workspace is converging on similar patterns independently (skills, hooks, slash commands, session orientation, review tracking). Key learning areas: (1) three-tier memory system vs. our flat planning/research structure, (2) explicit rating/signal capture for learning from failures, (3) the Algorithm's ISC approach vs. our review/validate system, (4) Fabric patterns vs. our slash commands. Key philosophical divergence: PAI is optimization-focused (close the gap faster); this workspace is development-focused (the person grows through closing the gap) — voice input #15. Explore intersection with Paude (containerized execution) and what this workspace could adopt without losing the developmental philosophy.
- **Links:** https://danielmiessler.com/blog/personal-ai-infrastructure, https://github.com/danielmiessler/PAI, `library/daniel-miessler-ai-replace-knowledge-workers.md`, `.planning/zen-karate/thread-development.md` (voice #15)
- **Added:** 2026-04-18

### Reference architecture: OpenShift + OpenShift AI as enterprise AI coding agent platform
- **Product:** devops / meta / research
- **Context:** The team use case for self-hosted AI coding agents — where the personal exploration (home + Paude) generalizes into something a platform team deploys for software engineering teams across an organization. OpenShift provides the execution and policy layer; OpenShift AI provides the inference layer; Paude (or equivalent) provides the agent container model. Code never leaves the cluster; no cloud API dependency; audit trails built in.
- **Why this is interesting beyond personal use:**
  - **Data sovereignty:** engineering teams with compliance constraints (government, financial, healthcare) cannot send code to Anthropic or OpenAI APIs. Self-hosted inference removes that blocker entirely.
  - **Cost model shifts:** at team scale, inference cost per developer-hour on shared vLLM is predictable and bounded; per-token cloud costs are unbounded and spiky.
  - **The platform team's role:** one team (platform/SRE) manages the vLLM serving stack and the agent execution infrastructure; all engineering teams consume it as a service — same model as how OpenShift itself is operated.
- **Architecture sketch:**
  1. **Inference layer (OpenShift AI):** vLLM serving runtime deployed via OpenShift AI operator, backed by GPU nodes (NodeFeatureDiscovery + GPU operator). Model stored in ODF or S3-compatible storage. Exposes an OpenAI-compatible `/v1` endpoint inside the cluster. LiteLLM as an API gateway layer — translates Claude Code's Anthropic API calls to OpenAI format, enforces per-team rate limits, adds token metering.
  2. **Execution layer (Paude-style):** per-developer or per-team agent containers running Claude Code CLI / Cursor CLI, configured with `ANTHROPIC_BASE_URL` pointing at LiteLLM. NetworkPolicy restricts egress to only: the LiteLLM service, internal git (Gitea/Gitlab), and the team's target repos. Code never leaves the cluster.
  3. **GitOps layer (this workspace's patterns):** the entire agent infrastructure is itself managed via GitOps. The `helm-component-pattern` / `componentRegistry` could model: the vLLM ServingRuntime, LiteLLM deployment, per-team NetworkPolicies, per-team AppProjects, agent container templates. Teams onboarded as cluster/namespace entries; their agent access is derived from ArgoCD AppProject source restrictions.
  4. **Observability:** GPU utilization via OpenShift metrics stack; per-team token counts via LiteLLM's built-in metering; agent task outcomes via git (completed PRs, commit rate) — same "engineered measurement" pattern from the YOLO-mode aspiration.
- **The recursive angle:** the GitOps patterns already documented in `devops/argo/examples/helm-component-pattern/` are the right tool for managing this AI infrastructure. The platform that would run AI agents is best deployed by AI agents using GitOps. This closes a loop that's worth naming explicitly.
- **Teaching angle:** this is a strong candidate for the "teach others to fish" goal. A platform engineer reading this workspace should be able to take the helm-component-pattern, the OpenShift AI deployment research, and this reference architecture and build a team-scale AI coding platform without the author's involvement. That's the test.
- **What this is not:** a product — no roadmap, no versioning, no SLA. A reference architecture and a guide. The user doesn't need to build all of it; documenting the design and the key decisions is the deliverable.
- **Key open questions (grill-me candidate for when this gets prioritized):**
  - LiteLLM as API gateway vs. direct vLLM endpoint — is the translation layer worth the complexity for Claude Code?
  - Multi-tenancy model: per-team namespace with dedicated agent pods, or shared agent pool with per-user auth?
  - Model selection for a team platform: what's the minimum viable model for a real engineering team's agentic workload? (This needs a benchmark, not a guess)
  - How does Paude's git-sync model work in an air-gapped or semi-isolated cluster? (git push/pull to internal Gitea?)
  - What does "good enough" look like for the inference backend — token latency, throughput per team?
- **Relates to:** `Local model as Paude inference backend`, `Explore Paude for containerized agent workflows`, `research/openshift-ai-llm-deployment/`, `devops/argo/examples/helm-component-pattern/`, `Zanshin-kit portability test and YOLO-mode design`
- **Added:** 2026-04-29

### Local model as Paude inference backend — home and OpenShift AI 
- **Product:** meta / research / devops (argo / OpenShift AI)
- **Context:** Paude runs Claude Code / Gemini CLI / etc. inside containers and calls out to the cloud inference API. The question: can the inference call be pointed at a local model (Ollama at home, vLLM on OpenShift AI) instead — making agent orchestration fully on-premises or hybrid, with no cloud API dependency?
- **Two deployment targets:**
  1. **Home / local:** Ollama exposing an OpenAI-compatible endpoint (`http://localhost:11434/v1`). Paude containers would need to reach the host network. The binding question is model capability: agentic work (tool use, long context, multi-step planning) requires a model that follows system prompts precisely and handles function-calling reliably. Candidates worth benchmarking: Qwen2.5-Coder-32B, Devstral, Gemma3. Hardware constraint: see existing case study "When the Bus Is the Bottleneck" — PCIe bandwidth is the ceiling for large models in hybrid RAM/GPU inference.
  2. **OpenShift AI + vLLM:** OpenShift AI provides vLLM as a model-serving runtime (single-model serving via KServe). Exposes an OpenAI-compatible `/v1` endpoint that Paude could target by setting `ANTHROPIC_BASE_URL` (if Claude Code supports it) or via LiteLLM as a translation proxy. This is the more scalable path — dedicated GPU nodes, model pinned, inference isolated from the Paude containers. Also where **llm-d** becomes relevant: Red Hat's disaggregated inference project, designed for large models that exceed a single node's GPU capacity. Worth watching maturity before adopting; vLLM is the production-ready choice today.
- **The unsolved problem — tool use fidelity:** Cloud models (Claude Sonnet) are significantly ahead of local models on the tool-calling / agentic behavior that Paude depends on. The risk: a local model that "works" for chatting fails at the multi-step agent loop because it hallucinates tool calls or ignores system prompt constraints. The measurement question: what does a passing vs. failing agent run look like, and can you detect failure without watching every step?
- **Interesting intersection:** caveman-compress reduces input tokens per session (see caveman backlog item). If running on a local model with a smaller context window, this compounds — a compressed workspace config matters more when you're at 8k context than at 200k.
- **Key questions for a scoping session (grill-me candidate):**
  - Does Paude support `ANTHROPIC_BASE_URL` or `OPENAI_BASE_URL` overrides to point at a local endpoint?
  - Is LiteLLM required as a translation layer, or does vLLM's OpenAI compatibility cover Claude Code's API calls directly?
  - Which model is the minimum viable agent? (needs a benchmark: run a defined Paude task against cloud Claude vs. local candidates, compare completion rate and correctness)
  - For OpenShift AI: what does the vLLM serving stack look like? NodeFeatureDiscovery + GPU operator + KServe + ServingRuntime? (This is already partially documented in `research/openshift-ai-llm-deployment/`)
  - For llm-d: what's the current maturity and what workload profiles does it target?
- **Relates to:** `Explore Paude for containerized agent workflows`, `Paude as external executor for meta-prompting pipelines`, `Local LLM: electricity measurement and case studies`, `research/openshift-ai-llm-deployment/`, `devops/llm/local-llm-setup.md`
- **Added:** 2026-04-29

### Explore Paude for containerized agent workflows
- **Product:** meta
- **Context:** [Paude](https://github.com/bbrowning/paude) runs AI coding agents (Claude Code, Cursor CLI, Gemini CLI, Personal Agent Gateway) in secure containers with git-based sync. POC on public cloud models first — local model inference is a separate lower-priority thread (see "Local model as Paude inference backend").
- **Multi-agent as first-class experiment:** Paude's support for multiple agents (Claude Code, Gemini CLI, Cursor CLI) is the core of the value proposition, not a detail. Key experiment: run the same task spec through Claude Code and Gemini CLI via Paude on the same task. Don't compare quality — compare *behavior*: how did each interpret the spec, where did each deviate, which required more precision to get right? This informs how LID-formatted briefs need to be written for agent-agnostic vs. agent-specific tasks. It also informs the enterprise platform adoption story — teams bring their preferred agent; Paude provides the container, isolation, and git sync.
- **Deployment progression:**
  - **Stage 1 — Execution model (Podman POC):** Paude via Podman, local machine. Public cloud APIs (Claude + Gemini). Prove: agents run, multi-agent comparison works, harvest produces usable output.
  - **Stage 2 — Workflow model:** Human-to-autonomous handoff. An interface layer (tool-agnostic — could be GitLab issues, Jira, a CLI, anything) where human and AI collaborate to build a spec until a gate is met, then Paude takes over and produces a reviewable output. The integration specifics are deferred; the pattern is what matters: *interface → spec gate → autonomous execution → reviewable output → quality signal*.
  - **Stage 3 — Platform model (SNO):** SNO cluster already exists — no provisioning cost. Switch `--backend=openshift`, point at the cluster. OpenShift monitoring stack gives pod-level metrics out of the box. Observability (pod metrics + OTLP export) is a first-class requirement for this stage, not an afterthought — design it in from the start. OpenShift AI for local model inference is the longer-term add-on once the execution model is proven. Graduation trigger: Stage 1 workflow is validated and persistence/scale is needed, OR observability requirements exceed what Podman + manual polling can provide.
- **First-hand exploration needed before scoping:** (1) Run one complete Paude cycle on Podman — create, assign, `--yolo`, harvest. (2) Same task through two agents (Claude Code + Gemini CLI), observe behavioral differences. (3) Memsearch — one session, check what was captured.
- **Links:** https://github.com/bbrowning/paude, `.planning/paude-integration/`, `research/pai-kai-paude/`, `devops/ocp/`
- **Added:** 2026-04-17 · **Updated:** 2026-04-29



### Expand RHACM troubleshooting guides
- **Product:** rhacm
- **Context:** Two guides created 2026-04-21 from a live ACM 2.15 EUS upgrade session: managed cluster lease not updated (registration agent stopped updating its lease) and MCH stuck in Pending during upgrade (including the frozen `Progressing: False` condition scenario, stale ClusterRole conflict, and KB 7116241). The frozen-condition case is unresolved — open support case with Red Hat engineering citing KB 7116241 for a production-safe remediation path that does not require MCH delete/recreate. Update guides with outcome once resolved. RECENTLY LEARNED ABOUT THE BACKUP CAPABILITIES - could improve the kb with this.
- **Links:** `devops/rhacm/troubleshooting/`
- **Added:** 2026-04-21



### Paude as external executor for meta-prompting pipelines
- **Product:** meta
- **Context:** If the Paude evaluation succeeds (see `.planning/paude-integration/`), explore wiring it into the meta-prompting architecture as an alternative execution backend. Integration points: a `/paude` slash command wrapping create -> assign -> harvest; a `--paude` flag in `/run-prompt` to delegate to a container session instead of a Task subagent; a Paude variant for `/run-plan` strategy C (plans without interactive checkpoints); a "containerized executor" pattern in the orchestration references; multi-agent comparison (`--agent claude` vs `--agent gemini`) as a first-class option for adversarial review. Fundamentally different from in-session Task subagents — Paude is fire-and-forget with git sync, not shared-context pipelines.
- **Links:** https://github.com/bbrowning/paude, `.planning/paude-integration/`, `.cursor/skills/create-subagents/references/orchestration-patterns.md`
- **Blocked on:** Paude evaluation Phase 5 assessment
- **Added:** 2026-04-17

### Skill: Pi extension development workflow
- **Product:** meta / tooling
- **Context:** Pi extension development has a critical gap between the workspace (where code lives and changes) and the installed runtime (what Pi actually executes). The pattern that bites: commit changes in the workspace submodule → test in Pi → the footer/session-stats code is "right there" → but Pi loads from `~/.pi/agent/git/github.com/hhellbusch/<name>/`, a separate clone that may be behind. This is not just an openai-compat problem; any extension developer will hit it. Need a documented workflow and preferably a tool that detects staleness automatically.
- **Key facts (learned 2026-05-13):**
  - Pi discovers extensions from installed packages via `PackageManager.resolve()` (clones to `~/.pi/agent/git/`)
  - Workspace submodules are **never** loaded by Pi — they're dev workspace only
  - An extension loads from its installed clone, not from wherever the latest code sits
  - If the installed clone is behind HEAD, all extension changes are invisible to Pi
  - Fix: `pi update <name>` or `pi update source` pulls latest into the git cache
- **Ideal solution:** A Pi skill or command that checks `git log` of the workspace submodule against the installed clone and flags staleness on session start. Or better: a `pi install` variant that symlinks to the workspace instead of cloning fresh (useful for development). Alternatively, `pi install --local path` could link an existing directory instead of cloning.
- **Quick manual check for now:**
  ```bash
  git -C ~/.pi/agent/git/github.com/hhellbusch/<name> log --oneline -3
  git -C submodules/<name> log --oneline -3
  ```
- **Links:** `devops/pi/README.md`, `.agents/skills/review/SKILL.md`
- **Added:** 2026-05-13

### AAP operator + CaC GitOps example
- **Product:** ansible
- **Context:** Seed note exists at `devops/ansible/aap-gitops.md` (two layers: Argo on the `AnsibleAutomationPlatform` CR including `extra_settings`, then CaC/`AnsibleJob` for gateway DB settings and controller objects). First concrete setting documented: lab UI session (`SESSION_COOKIE_AGE` + `gateway_access_token_expiration`). Next is a runnable example: Kustomize/Helm CR, Argo Application, small `gateway_settings.yml`. Do not GitOps the admin password. Not applied to a cluster yet; `SESSION_COOKIE_AGE` via `extra_settings` is the documented CR slot, not yet verified live.
- **Links:** `devops/ansible/aap-gitops.md`, `devops/ansible/aap-operator-on-openshift.md`, `devops/ansible/aap-sdlc/README.md`
- **Added:** 2026-09-10
