# Cross-Video Map: Theo Browne (t3.gg), 2026-10-26 to 2026-12-24

*(All 34 transcripts in `/tmp/theo/corpus.md`, cited as `[title @ mm:ss]`.)*

---

## 1. Per-Video One-Liners

- **2026-10-26 — These 3 skills changed my life**: Turns repeated habits into 3 composable markdown skills (`sol-loop`, `full-send`, `full-stop`); skill descriptions should be pure trigger phrases (never `disable-model-invocation`) so skills stack cleanly `[0:25, 4:00, 25:17]`.
- **2026-10-27 — the hard truth about token spend**: Naive $/M-token math is off by ~20x because cache reads/writes dominate (>90% of spend, ~$0.41/M effective on Opus 5.5); intelligence cost at fixed capability is dropping 10x–100x/yr `[6:05, 7:05, 13:08]`.
- **2026-10-28 — How To Give Claude Unlimited Usage**: Long-horizon autonomous runs work when framed like RLVR—pick tedious tasks, build programmatic or LLM-judge verification loops, unblock compute (Boat.dev snapshots), and repeatedly ask agents what is bottlenecking them `[11:18, 17:26, 26:24, 32:03]`.
- **2026-10-29 — T3 Code broke me**: T3 Code is an open-source multi-harness UI with Orchestrator V2 (cross-harness subagents/threads via MCP), WebSocket remote fleet (`T3 Connect`), and an inbox-zero sidebar (`working` / `settle` / `snooze` / auto-settle on merge) `[4:50, 10:03, 15:41]`.
- **2026-10-30 — My last video about ai harnesses**: Defines LLM + Harness = Agent, with T3 Code as an ADE (Agentic Development Environment) above harnesses; harnesses barely matter now (3–5% gap) because labs train models on their own harnesses `[18:29, 43:18, 46:53]`.
- **2026-11-02 — Anthropic can't stop winning**: news (Claude Ultra $200 drops 5-hr limit for verified accounts; Agent SDK had a 1.8x 5-hr burn penalty vs CLI, fixed by changing `Claude Code entry point`) `[0:14, 11:48, 13:39]`.
- **2026-11-03 — Agents Sucked At UI (Until Today)**: Hill-climbs UI polish to 9.5–10/10 using a multi-model `council` skill comparing screenshots against competitor apps, and uses real failure logs to build an eval that cut T3 Code MCP context by 52–78% `[6:17, 14:32, 28:38, 29:35]`.
- **2026-11-03 — OpenAI is getting desperate**: Compares $200 subscriptions on real tasks: OpenAI doubled Pro limits ($4.3k API value vs Claude's $12k), narrowing per-review count (290 Sol vs 205 Opus), but Opus 5.5 still wins blind preference (65–80%) `[4:22, 11:50, 12:16]`.
- **2026-11-05 — I can't believe Pewdiepie made this**: Logs all personal requests/responses (500B tokens = 6GB compressed in ClickHouse) for auditing/evals; mocks local Qwen 3 27B for coding; warns abliterated models are dangerous; notes OpenAI encrypts subagent prompts `[8:40, 11:22, 19:17, 25:45]`.
- **2026-11-06 — How Claude Fixes It's Own Code**: Reviews Anthropic's code-review flow; argues agents review better than humans, fixes belong in codebase → static analysis → prose (CLAUDE.md) last, and review loops must converge (round caps + scoring) `[6:54, 17:42, 27:31, 29:42]`.
- **2026-11-09 — Coding Isn't About Code Anymore**: Engineers are now "gardeners" tending platforms, CI checks ("wooden stakes"), and pruning slop weeds (deleted 250k LOC / half of T3 Code's unit tests with zero regressions) so agents can ship 400+ PRs/day `[1:24, 32:41, 37:59, 43:30]`.
- **2026-11-10 — Nobody Is Competing With Anthropic**: Fable 5.2 is faster (~106 TPS, likely smaller), cheaper ($8/$40), and SOTA on benchmarks/science, but "spiky" and loses to Opus 5.5 on daily-driver value (50% sub cap; never use Max effort) `[5:29, 10:12, 11:26, 28:35]`.
- **2026-11-11 — Progress?**: Gemini 4 Carbon halves Argon's hallucinations (36%→18%) and surprisingly excels at cybersecurity/incident response without refusals, but is still too slow, buggy, and poorly cached for daily coding `[4:31, 5:15, 8:09, 22:25]`.
- **2026-11-13 — I think I figured it out**: Only Opus 5.5 ("Alan", meticulous teacher's pet for provable/verifiable work) and Fable 5.2 ("Brad", creative mentor that unblocks and ships) matter; Claude subs beat open-weight APIs on budget `[0:53, 2:50, 21:17, 32:28, 35:45]`.
- **2026-11-13 — It’s so much worse than I thought…**: Audits real multi-turn usage showing Gemini 4 Carbon is 5x+ slower due to 11s+ TTFT per step, broken caching (30% miss), and re-reading files 8–16x—"Friends, don't let friends use Gemini" `[0:42, 6:59, 13:03, 18:58]`.
- **2026-11-16 — Stop Searching For the Perfect Model**: Don't route tasks to different models; use one default model to build and invoke `council` (3 different model families) on hairy changes so independent training weights catch blind spots `[0:00, 5:49, 7:25, 24:09]`.
- **2026-11-18 — Astra 6.2 Is Unusable**: Despite topping benchmarks, GPT-6.2 Astra is unusable for dev work—no concept of knowledge gaps, unparsable outputs ("speaks in tongues"), loops without progress on multifaceted goals, and regresses to "Bellweather" `[0:56, 36:20, 38:01, 39:43, 33:19]`.
- **2026-11-19 — I'm gonna miss coding**: Hand-coding is dead ("artisan Italian shoemakers"); web devs adapted fastest because of constant framework churn; curiosity + prompting replaces manual syntax `[0:13, 8:19, 11:17, 15:37]`.
- **2026-11-20 — Where was Google hiding this?**: Gemini 4 Neon is a generational leap in **coherency** (new frontier > raw capability), beating Astra/Opus/Fable on TS Rust perf (5.95x smaller, 20x warm speedup in 10 hrs) and prose; promoted out of jester status `[0:40, 15:11, 19:11, 31:11]`.
- **2026-11-22 — If you like Open Models, I'm sorry**: Open-weight models are 0.5% of T3 Code turns, cheated on public benchmarks (DeepSWE→MaxBench), and face an insurmountable widening gap from GPU power scaling, anti-distillation, and RSI `[12:23, 14:44, 18:32, 35:38]`.
- **2026-12-01 — So about Antigravity...**: news (viral Google account ban wasn't Antigravity; Google updated ToS to explicitly bless calling AGY from other harnesses and isolate AGY bans from Google accounts) `[8:38, 11:59]`.
- **2026-12-05 — Your prompts should feel delusional**: Bold/delusional prompts ("cut load data 80%", "purge 50% of tests") ship real wins when backed by measurement; even unmergeable 36k-line exploratory PRs serve as proof-of-possibility references for clean 300-line extractions `[0:18, 3:48, 16:32]`.
- **2026-12-08 — GPT-6.2 Is Destroying Your Codebase**: GPT-6.2 Sol/Astra over-report vague "plausible" nits, triggering 61k-line/$1,200 review death loops with agreeable models like Neon; rips 6.2 Sol out of Council `[3:59, 4:21, 9:55]`.
- **2026-12-09 — I think I'm addicted to Neon**: Neon now writes >50% of his merged T3 Code LOC (87k vs Fable 30k, Opus 13k), dominating performance shaving (69% wire byte cut in 3 hrs, 424k LOC test purge); keep context clean and reviews external to avoid early stopping `[2:41, 4:50, 6:46, 9:27]`.
- **2026-12-10 — Google Fixed Your Antigravity Sub (Kinda)**: Google's 3rd-party harness pilot (Pi, OpenCode, Hermes, Amp, OpenClaw) caps quota at a $200/mo bucket (1/50th of Gemini Ultra's ~$10.4k value); all labs strictly enforce 1-user-per-sub ToS `[0:42, 4:22, 12:29, 15:32]`.
- **2026-12-11 — holy sh*t, they're back**: GPT-6.3 Astra ("should be GPT-7") becomes his new default (90%+ of threads): 2x faster task completion than Opus 5.5, token-efficient, SOTA UI/SVG/3D/game-engine porting, and high merge trust; keeps Neon for relentless perf `[0:00, 7:15, 13:01, 20:37, 21:14]`.
- **2026-12-15 — This Might Change Computers Forever**: Live demo of OpenAI Skydive (macOS ChatGPT voice computer use, 10x faster, powered by Terra): solves QWOP, ARC-AGI, CAPTCHAs, and drives T3 Code by voice, but drains weekly Pro limits fast `[2:39, 12:35, 13:15, 15:00]`.
- **2026-12-16 — The Last Model Tier List of 2026 (I hope)**: Ranks by daily utility: **S**: GPT-6.3 Astra; **A+**: Gemini 4 Neon; **A**: Opus 5.5, Fable 5.2; **C**: Sonnet 5.5 (title gen only); **D ("dated")**: 6.2 Sol, Haiku 5.5, 6.1 Terra, 6 Luna, Muse Wonderful; **G**: Grok 4.7, Gemini 4 Carbon `[4:58, 12:29, 19:24, 24:11]`.
- **2026-12-17 — My New Favorite Skill Is Effortless**: Introduces `catchup` skill to eliminate recontextualization on stale threads—checks live git/GitHub to either auto-close/cleanup/settle ("drop") or rebase + give a 15-second ELI5; distinguishes global `AGENTS.md` (empty/prefs) from skills (scripts) `[8:33, 10:12, 12:25, 16:48]`.
- **2026-12-19 — /swarm is amazing (kinda)**: Swarms only fit "unbound parallelism" (many small independent tasks); earn them via self-verification + multi-machine CPU/RAM; spawn same-family workers, review cross-family with `pr-sweep` (separate Win vs Shipping Risk); use workflows, never persona roles `[2:22, 7:32, 11:14, 15:18, 22:29]`.
- **2026-12-20 — Everything I Hate About T3 Code**: Critiques T3 Code's gaps: weak local voice, messy thread groups, no team-shared threads (1-user sub ToS), decentralized settings drift, no native computer use yet, App Store delays, GitHub API rate-limit ceiling, and no native cloud sandboxes (use always-on box + SSH to Boat.dev) `[3:34, 9:35, 14:42, 21:46, 36:11, 45:18]`.
- **2026-12-21 — It finally happened...**: Hand-coding is over (even Primeagen switched); pre-AI strengths (speed, domain knowledge) are commoditized—agency, persistence, and Larry Wall's laziness/impatience/hubris win in a winner-take-all market `[1:00, 7:03, 14:30, 21:59]`.
- **2026-12-22 — Opus is back on top?**: Opus 5.6 High becomes his new default: beats Neon on perf (TS Rust 4.5x faster, V8→Rattle) and beats Astra on long-horizon focus/creativity, but regressed on copy/info hierarchy and speed; nuking his `CLAUDE.md` dramatically improved it `[16:06, 23:37, 35:42, 39:15, 40:50]`.
- **2026-12-24 — If you have a Claude sub, watch this**: How to burn 2x holiday Claude limits productively: inbox-zero triage, bold/long prompts without `/goal`, indefinite history retention to mine failure evals and context compression, bulk PR/issue pruning, and slop audits `[1:46, 18:27, 24:21, 34:18, 37:23]`.

---

## 2. Recurring Themes & Evolution

1. **Default Model Whiplash (4 Reversals in 2 Months)**
   - **Oct 26 – Nov 16**: Opus 5.5 is the undisputed daily driver ("everything else is cope" `[I think I figured it out @ 0:53]`); Gemini is "the jester" `[Agents Sucked At UI (Until Today) @ 9:43]` and unusable (`"Friends, don't let friends use Gemini"` `[It’s so much worse than I thought… @ 18:58]`).
   - **Nov 20 – Dec 9 (Reversal 1)**: Gemini 4 Neon drops → `"This might be my favorite model right now"` `[Where was Google hiding this? @ 0:40]`, promoted out of jester status `[15:11]`, writes >50% of his merged T3 Code LOC `[I think I'm addicted to Neon @ 0:43, 2:41]`.
   - **Dec 11 – Dec 16 (Reversal 2)**: GPT-6.3 Astra drops → `"This is now my default model"` (90%+ of threads) `[holy sh*t, they're back @ 7:15]`, S-tier above Neon (A+) and Opus 5.5/Fable 5.2 (A) `[The Last Model Tier List of 2026 (I hope) @ 4:58, 24:11]`.
   - **Dec 22 (Reversal 3)**: Opus 5.6 drops → `"I'm moving to Opus 56 High"` `[Opus is back on top? @ 40:50]` because it surpasses Neon on perf and beats Astra on long-horizon focus, even though Astra is faster and nicer to talk to.

2. **Coherency as the New Frontier (and the OpenAI/Anthropic Flip)**
   - **Oct–Nov**: Anthropic = pleasant collaborator; OpenAI = thorough "Rottweiler" `[These 3 skills changed my life @ 6:29]` that degrades into unparsable jargon (`"speaks in tongues"` `[Astra 6.2 Is Unusable @ 38:01]`).
   - **Nov 20**: Coins **Capability vs. Coherency**: `"the new frontier is not the capability frontier. The new frontier is coherency"` `[Where was Google hiding this? @ 31:11]` (pioneered by Muse Wonderful, perfected by Neon).
   - **Dec 22**: `"It feels like OpenAI and Anthropic almost flipped here"`—6.3 Astra is now the better communicator/cleaner 3D/UI implementer, while Opus 5.6 regressed in copy/info hierarchy (`"your yes is in work"`) but pushes raw capability further `[Opus is back on top? @ 13:10, 39:15]`.

3. **Automated Code Review: From `sol-loop` to `council` to `pr-sweep` (and Dropping GPT-6.2 Sol)**
   - **Oct 26**: Praises `sol-loop` (GPT-6.1 Sol reviewing Opus) for preventing GitHub review loops `[These 3 skills changed my life @ 6:29]`.
   - **Nov 3 – Nov 16**: Generalizes to `council` (3 different model families scoring 1–10) `[Agents Sucked At UI (Until Today) @ 6:58; Stop Searching For the Perfect Model @ 5:49]`.
   - **Nov 6 – Dec 8 (Reversal)**: Discovers uncapped agent-to-agent review death loops (PRs exploding from 581→61,000 lines, 1k→10k lines, 4-day 80k-line loop) `[How Claude Fixes It's Own Code @ 27:54; GPT-6.2 Is Destroying Your Codebase @ 0:28, 4:21]`. Rips GPT-6.2 Sol out of Council and rewrites `sol-loop` to stop using 6.2 Sol `[GPT-6.2 Is Destroying Your Codebase @ 9:55; The Last Model Tier List of 2026 (I hope) @ 7:21]`.
   - **Dec 19**: Adds `pr-sweep` for swarms—3-family panel rating **Win** and **Shipping Risk** separately, auto-merging only unanimous low-risk diffs `[/swarm is amazing (kinda) @ 15:18]`.

4. **`/goal` Loops: From Footgun to Model-Specific Crutch to Unnecessary**
   - **Oct 28 – Nov 3**: Calls `/goal` `"a foot gun"` `[How To Give Claude Unlimited Usage @ 13:58]` and `"the quickest way to burn a bunch of tokens and get nothing"` `[Agents Sucked At UI (Until Today) @ 5:19]`, yet uses it for Skate 3 Bench, TS Rust, and UI hill-climbing.
   - **Dec 5**: Finds `/goal` useful specifically for Gemini (`"likes to stop a bit more than it should"`) and OpenAI, less so for Anthropic `[Your prompts should feel delusional @ 12:11]`.
   - **Dec 24**: Drops it as a token-maxing tool: `"people who use goal heavily aren't making bold enough prompts"` `[If you have a Claude sub, watch this @ 18:27]`.

5. **Context & Instruction Files: Progressive Minimalism**
   - **Oct 26**: Hand-edit skills; keep descriptions as triggers `[These 3 skills changed my life @ 4:00]`.
   - **Nov 6**: Explicitly rejects Anthropic's advice to patch review misses in `CLAUDE.md`/`REVIEW.md`: fix **codebase → static analysis/linters → prose last** `[How Claude Fixes It's Own Code @ 17:42, 39:21]`.
   - **Dec 17 – Dec 22**: Escalates to `"your agent MD and Claude MD Global should be near empty if not empty"` `[My New Favorite Skill Is Effortless @ 16:48]`; deleting his `CLAUDE.md` style/preference rules dramatically improved Opus 5.6 `[Opus is back on top? @ 23:37, 24:20]`.

6. **Attention Protection, Gardening, and Safety Nets**
   - Consistent intensification across the whole window: `"all threads should be working or gone"` `[These 3 skills changed my life @ 12:54]`; `"The agent shouldn't bother you until the code is ready to merge"` `[Stop Searching For the Perfect Model @ 24:09]`; engineers are `"gardeners"` pruning slop weeds and staking CI checks `[Coding Isn't About Code Anymore @ 1:24, 37:59, 41:05]`; safety nets (6-hour nightly, feature flags, 1-step rollbacks) beat slowing down `[How Claude Fixes It's Own Code @ 14:44, 26:20; /swarm is amazing (kinda) @ 25:09]`.

7. **Economics: Subscription Subsidies vs. Open/Local Models**
   - Consistent thesis: API prices are 95%-margin inflated while $200 subs yield $4.3k–$15k/mo ($28k during 2x holiday), making Claude subs cheaper even on a tight budget `[I think I figured it out @ 2:50; Google Fixed Your Antigravity Sub (Kinda) @ 4:22, 5:27]`.
   - Hardens against open/local models: Qwen 3 27B mocked `[I can't believe Pewdiepie made this @ 8:40]`; open-weight = 0.5% of T3 Code turns; public benchmark cheating + GPU scaling + anti-distillation + RSI mean open models won't catch up `[If you like Open Models, I'm sorry @ 12:23, 14:44, 35:38]`.

8. **Harnesses Don't Matter**
   - **Reversal of prior stance**: Admits he previously made a big video on running Codex subs in Claude Code, now says the gap is 3–5% and `"washes out"` because models are RL-trained on their own harnesses; focus moves up to ADEs orchestrating native harnesses `[My last video about ai harnesses @ 43:18, 44:06; Google Fixed Your Antigravity Sub (Kinda) @ 7:34]`.

---

## 3. Model Selection

| Task Type | Preferred Model(s) | Why | Date / Citation |
|---|---|---|---|
| **Daily-driver coding (Oct–Nov)** | **Opus 5.5 (High)** | `"goated"` balance of focus, value ($14.6k/mo on $200 sub), and thoroughness; `"teacher's pet"` / `"Alan"` for provable tasks. | 2026-10-26 `[These 3 skills changed my life @ 6:16]`; 2026-11-13 `[I think I figured it out @ 7:39, 35:45]` |
| **Daily-driver coding (Dec 11–21)** | **GPT-6.3 Astra** | 2x faster end-to-end completion than Opus 5.5, token-efficient, coherent, highest merge trust; S-tier. | 2026-12-11 `[holy sh*t, they're back @ 7:15, 13:01, 21:14]`; 2026-12-16 `[The Last Model Tier List of 2026 (I hope) @ 4:58]` |
| **Daily-driver coding (Dec 22+)** | **Opus 5.6 (High)** | Surpasses Neon on perf, beats Astra on long-horizon focus/hard problems; 2x holiday limits. (Avoid Max; bad at copy/info hierarchy.) | 2026-12-22 `[Opus is back on top? @ 16:06, 36:23, 40:50]` |
| **Unblocking stuck threads / creative & unprovable architecture** | **Fable 5.2 (High/X-High)** | `"Brad"` / stoner genius; challenges premises, finds novel solutions, willing to let nits slide and say `"fuck it, ship"`. Never use Max (scores worse). | 2026-11-10 `[Nobody Is Competing With Anthropic @ 11:26]`; 2026-11-13 `[I think I figured it out @ 32:28, 35:45, 38:57]`; 2026-12-16 `[The Last Model Tier List of 2026 (I hope) @ 28:43]` |
| **Relentless performance optimization & code/test purging** | **Gemini 4 Neon** (later surpassed on compilers by **Opus 5.6**) | Refuses to tap out on perf hills: TS Rust 5.95x smaller/20x warm speedup in 10h; 69% wire-byte cut in 3h; 86% mobile wake speedup; 424k LOC deleted. Opus 5.6 later beat it on TS Rust (4.5x faster). | 2026-11-20 `[Where was Google hiding this? @ 19:11]`; 2026-12-09 `[I think I'm addicted to Neon @ 3:21, 9:27, 11:17]`; 2026-12-22 `[Opus is back on top? @ 16:06]` |
| **Code review & codebase analysis** | **GPT-6.1 Sol** (Oct–Nov) → **Council: 6.3 Astra + Fable 5.2 + Neon** (Dec). **Avoid GPT-6.2 Sol/Astra.** | 6.1 Sol = cheap thorough `"Rottweiler"` (0 false claims, $4.19). 6.2 Sol/Astra over-report vague `"plausible"` nits causing 61k-line death loops. Neon is great *as* a reviewer for Astra (too agreeable *when* reviewed). | 2026-10-26 `[These 3 skills changed my life @ 6:29]`; 2026-11-10 `[Nobody Is Competing With Anthropic @ 20:15]`; 2026-12-08 `[GPT-6.2 Is Destroying Your Codebase @ 3:59, 9:55]`; 2026-12-16 `[The Last Model Tier List of 2026 (I hope) @ 23:18]` |
| **UI / Frontend / SVG / Vectors** | **GPT-6.3 Astra** + **Opus 5.6** (bounced off each other); **Fable 5.2** *only* with Anthropic design skill | 6.3 Astra = generational leap in SVGs/vectors/layouts even without design skill; Opus 5.6 = unique scroll/vertical UX & creativity; Fable 5.2 = Tailwind slop without design skill. | 2026-11-10 `[Nobody Is Competing With Anthropic @ 32:24]`; 2026-12-11 `[holy sh*t, they're back @ 8:09]`; 2026-12-22 `[Opus is back on top? @ 10:25, 11:08]` |
| **3D / Game dev** | **Opus 5.6** (creative/sound/orchestration) + **GPT-6.3 Astra** (3D assets/consistency/engine ports/audio-in-video) | 6.3 Astra ported games to Godot/Unreal in 40–60m and processes video audio; Opus 5.6 made 120fps WebGPU/Unreal game with great sound but poor human anatomy. Neon & Carbon are bad at 3D. | 2026-11-20 `[Where was Google hiding this? @ 25:20]`; 2026-12-11 `[holy sh*t, they're back @ 14:32]`; 2026-12-22 `[Opus is back on top? @ 9:15, 34:47]` |
| **Prose / Blog-style plans / Explainers** | **Gemini 4 Neon** (and **Muse Wonderful** for tone) | Natural cadence, readable, follows `"ignore skill style guide"` instructions. Avoid Opus 5.6 (terrible copy) and 6.2 Astra (unparsable). | 2026-11-20 `[Where was Google hiding this? @ 8:38, 22:31]`; 2026-12-16 `[The Last Model Tier List of 2026 (I hope) @ 9:48]`; 2026-12-22 `[Opus is back on top? @ 37:24]` |
| **Computer use** | **GPT-6.3 Astra** / **Skydive (6.1 Terra)** / **Gemini 4 Neon** | OpenAI models batch actions and fly through UIs; Skydive is 10x faster voice computer use; Neon is neck-and-neck on browser/Kua use. | 2026-11-18 `[Astra 6.2 Is Unusable @ 16:53]`; 2026-11-20 `[Where was Google hiding this? @ 6:25]`; 2026-12-15 `[This Might Change Computers Forever @ 2:39, 15:48]` |
| **Cybersecurity / Incident response** | **Mythos 5.2** (gated) or **Gemini 4 Carbon** | Fable/Opus/OpenAI refuse or downgrade to Opus 4.8 on security reports; Carbon answered cleanly with the right architectural fix. | 2026-11-11 `[Progress? @ 19:20, 22:25, 24:25]` |
| **Fast title generation** | **Sonnet 5.5 (Low/Medium)** | <2s latency, $5/1k titles, good Claude tone. Never pick Sonnet in model picker—on High/Max it burns 285k tokens/task ($10), costing more than Opus. | 2026-11-13 `[I think I figured it out @ 10:02]`; 2026-12-16 `[The Last Model Tier List of 2026 (I hope) @ 12:43, 14:40]` |
| **Bulk pattern-matching / file scanning** | **Haiku 5.5** (or smart model writing code + Jev) | Good for non-programmatic bulk scans (e.g., identifying deletable tests); `"Don't use Haiku to write code, please."` | 2026-11-13 `[I think I figured it out @ 11:18]`; 2026-12-05 `[Your prompts should feel delusional @ 3:48]`; 2026-12-16 `[The Last Model Tier List of 2026 (I hope) @ 17:00]` |
| **Windows dev / deep log audits / exploration** | **Opus 5.5 (X-High)** | `"turn every stone"` diligence when double/triple checking matters. | 2026-11-13 `[I think I figured it out @ 13:13]` |
| **Open-weight / Local models** | **None for real coding** (best: Kimi K3.1 Pro; cheapest: GLM 5.3 Flash / DeepSeek V4.1 Flash) | 0.5% of T3 Code turns; cheated on public benches; lack long-horizon subagent coherence. Mocks Qwen 3 27B local (`"if your brain is that rotted"`). Warns abliterated models are `"pseudo access to a schizophrenic"`. | 2026-11-05 `[I can't believe Pewdiepie made this @ 8:40, 26:38]`; 2026-11-22 `[If you like Open Models, I'm sorry @ 7:55, 12:23, 14:44]` |

**Universal effort-level rule**: Never use `Max` reasoning effort for code—it forces overthinking and scores *worse* on benchmarks while burning tokens; default to `High` (or `Medium` → bump to `High`/`X-High`) `[Nobody Is Competing With Anthropic @ 11:26; I think I figured it out @ 7:39, 8:24; Opus is back on top? @ 36:23]`.

---

## 4. Orchestration

### How He Splits Work
- **Same-family execution, cross-family review**:
  - In swarms, the commanding model should spawn workers from its **own model family** (`"Opus command Opus, Fable command Fable, Astra command Astra"`) because labs RL-train models to orchestrate themselves `[/swarm is amazing (kinda) @ 11:14]`.
  - Bring in **different model families only for review/verification** because same-family models (e.g., Opus/Sonnet/Haiku 5.5) are distilled from the same base model (`"asking the same person at different times of the day"`) `[Stop Searching For the Perfect Model @ 5:49]`.
- **Exploratory slop PR → clean extraction**: Run a bold 12-hour Neon perf exploration (e.g., 36k-line PR proving an 86% mobile wake speedup), don't merge it, and hand it to Fable as proof-of-possibility to extract a clean 300-line PR (68% speedup) `[Your prompts should feel delusional @ 16:32; I think I'm addicted to Neon @ 12:18]`.
- **Parallelism, worktrees & remote compute**:
  - Spawn a dedicated git worktree per thread by default `[T3 Code broke me @ 29:16]`.
  - Offload execution off your laptop onto an always-on fleet (~20 Linux/Mac/Windows machines) + ephemeral sandboxes (**Boat.dev** snapshots: clone/build once, snapshot, fan out—cut gate time from 70 min to 6 min) `[How To Give Claude Unlimited Usage @ 29:09; Everything I Hate About T3 Code @ 45:18]`. **CPU/RAM is the bottleneck, not GPUs** `[/swarm is amazing (kinda) @ 5:57]`.
  - When hitting limits or stuck, switch harnesses/models mid-thread with context handoff `[T3 Code broke me @ 27:21; I think I'm addicted to Neon @ 10:19]`.

### Core Composable Loops
- **`sol-loop`**: 3-round budget (5 max only for security/data loss); round 1 full, later rounds diff-only; stop early on nits; decline nits/docs; 1 reviewer at a time (no nested subagents); push back against scope creep; append verdict to PR description `[These 3 skills changed my life @ 4:50–7:29]`. *(Updated Dec to drop GPT-6.2 Sol `[The Last Model Tier List of 2026 (I hope) @ 7:21]`.)*
- **`full-send`**: End-to-end autonomous flow: *finish change → prove it (direct observed evidence, repro fail→pass, CI, UI run/video) → file PR → babysit PR (native watcher, unwatch if stopping) → merge gates → merge → auto-settle*. Explicitly grants permission to merge and `--force-with-lease` after rebase. Must use harness's question tool if blocked (`AskUserQuestion`, `request_user_input`). 27/32 merged hands-free `[These 3 skills changed my life @ 15:36–19:10]`.
- **`full-stop`**: Identical to `full-send` except **never merge**—iterates, verifies, fixes CI/bot/human comments, and only surfaces when merge-ready or hard-blocked. His most-used skill `[These 3 skills changed my life @ 21:15–22:14]`.
- **`council`**: Delegates read-only review to 3 model families (e.g., `full stop with council 9.5`) scoring 1–10 per round; logs score progression in PR `[Agents Sucked At UI (Until Today) @ 6:58; Stop Searching For the Perfect Model @ 8:26]`. Tip: hide the target score from subagents to avoid score inflation `[Agents Sucked At UI (Until Today) @ 20:12]`.
- **`pr-sweep`**: Bulk triage for swarm-generated PRs (e.g., 138 PRs landed from one performance swarm). 3-model panel (6.3 Astra + Fable 5.2 + Neon) scores **Win (H/M/L)** and **Shipping Risk (L/M/H)** separately (`"Green CI and bot approvals alone do not make a PR low risk"`); auto-merges only unanimous low-risk PRs `[/swarm is amazing (kinda) @ 15:18–17:59, 21:14]`.
- **`catchup`**: Checks live `origin`/GitHub → **Drop** (if merged/obsolete/superseded by teammate: close PR, comment on teammate's PR, clean up processes by recorded handle, settle thread) OR **Continue** (rebase/modernize + 15-second ELI5 with 1 concrete next step) `[My New Favorite Skill Is Effortless @ 9:09–13:37]`.
- **`takeover` & `modernize`**: Take over external PRs (continue or rewrite using as reference while preserving author credit); rebase/close stale PRs `[These 3 skills changed my life @ 22:55–24:37]`.

### What He Says Fails
- **Task-based model routing**: `"if you're trying to set up a swarm that very carefully uses neon for certain performance work... you're still thinking like it's 2025"` `[/swarm is amazing (kinda) @ 10:44; Stop Searching For the Perfect Model @ 0:00]`.
- **Cross-family commanding**: Having Fable command Astra or Astra command Neon produces bad code `[/swarm is amazing (kinda) @ 11:26]`.
- **Persona/role subagents**: `"A workflow is do one, then two, then three. A role is you are the design engineer... a great way to feel more important than you are"` `[/swarm is amazing (kinda) @ 22:29]`.
- **Fixed worker counts / swarming the wrong tasks**: Swarms fail on single complex bugs, planning, or initial 3D builds; only use for `"unbound parallelism"` (many small independent wins) `[/swarm is amazing (kinda) @ 2:22, 21:42]`.
- **Swarming without self-verification**: `"You have to earn the right to swarms... If your PRs don't have video evidence of the change the agent made, get there first"` `[/swarm is amazing (kinda) @ 7:32]`.
- **Uncapped review loops**: Causes 50+ rounds, 600 subagents, and 500→61,000-line PR bloat `[How Claude Fixes It's Own Code @ 27:54; Stop Searching For the Perfect Model @ 21:05; GPT-6.2 Is Destroying Your Codebase @ 4:21]`.
- **Watching live reasoning traces**: Opus's traces are sandbagged/garbage and provoke bad human steers `[Stop Searching For the Perfect Model @ 24:09]`.
- **Interjecting into long-running Neon threads**: Extra context causes early stopping; keep reviews in an external thread `[I think I'm addicted to Neon @ 6:46]`.

---

## 5. Skills / AGENTS.md / Context

### What He Puts In vs. Refuses to Put In
- **Global `AGENTS.md` / `CLAUDE.md`**: Think of it as global env vars / background prefs. `"Generally speaking, nowadays especially, your agent MD and Claude MD Global should be near empty if not empty"` `[My New Favorite Skill Is Effortless @ 16:48]`. He deleted ADHD/tone/formatting/UI/computer-use rules from his `CLAUDE.md` (leaving only who he is and PR structure) and Opus 5.6 immediately got `"way better"` `[Opus is back on top? @ 23:37–24:20]`.
- **Repo `AGENTS.md` / `REVIEW.md`**: Refuses to dump every agent mistake into prose. Hierarchy for fixing recurring agent errors: **1) Fix codebase architecture** (make the right thing easy) → **2) Static analysis / linters / CI checks** → **3) Prose (`AGENTS.md` / `REVIEW.md` / skills) last** `[How Claude Fixes It's Own Code @ 17:42, 39:21]`. Only updates repo `AGENTS.md` when the repo itself changes `[40:20]`.
- **Skills**: `"Skills are scripts"`—explicit on-demand workflows (`full-stop`, `catchup`, `council`, `pr-sweep`, `takeover`, `leaving-pr-comments`, `file-upload`), **never** general preferences or swarm-role definitions `[My New Favorite Skill Is Effortless @ 17:00; /swarm is amazing (kinda) @ 22:29]`.
- **Skill descriptions**: Purely triggers, NOT descriptions of what the skill does (e.g., `"use when the user says Soul Loop"`, `"trigger this if the user says catch up or catch me up"`) `[These 3 skills changed my life @ 4:00, 15:36; My New Favorite Skill Is Effortless @ 8:52]`.
- **Refuses `disable-model-invocation` (manual `/skill`)**: Breaks stacking multiple skills in Claude Code, doesn't work with voice-to-text (`"full stop takeover soul loop"`), and **duplicates your entire prompt in context** as an argument to the skill `[These 3 skills changed my life @ 25:17–28:17; My New Favorite Skill Is Effortless @ 18:55]`.

### How He Writes, Maintains & Optimizes Them
- **Extract from repetition**: Only turn behaviors you repeat into skills; audit and delete unused ones `[These 3 skills changed my life @ 0:25, 3:11; My New Favorite Skill Is Effortless @ 0:00, 8:19]`.
- **Write/edit by hand**: Letting agents edit skills creates bloated slop (`"You can tell that Opus wrote this"`) `[These 3 skills changed my life @ 3:11, 4:51, 7:29]`.
- **Debug via `"Why did you do that?"`**: When an agent misbehaves, ask why, then patch the skill—e.g., explicit merge/`--force-with-lease` permission for OpenAI models, `"Ask only when you can't continue alone"` gate, `"use the harness's question tool"`, `"strictly by the recorded handle"` cleanup so it doesn't kill live T3 Code instances `[These 3 skills changed my life @ 15:36–18:08; My New Favorite Skill Is Effortless @ 11:22]`.
- **Centralized `fleet` repo**: Single git repo syncing skills/MCPs/auth across machines, split into folders: universal, Claude-only, machine-specific; also published public subset as **T-Stack** `[These 3 skills changed my life @ 2:22; Agents Sucked At UI (Until Today) @ 6:30; My New Favorite Skill Is Effortless @ 0:00]`.
- **History → Evals → Context Compression**: Override 30-day history truncation to keep history indefinitely; mine real agent failure traces into evals, iterate descriptions until 100% pass, then hill-climb *deleting* text without losing score (cut T3 Code MCP context by 52%, 78% with tool search on) `[Agents Sucked At UI (Until Today) @ 27:24–29:50; If you have a Claude sub, watch this @ 24:21, 34:18–35:44]`.

---

## 6. Harnesses

- **Taxonomy**: **LLM** (generates text) + **Harness** (tools, agent loop, context management) = **Agent**; **Interface / ADE** sits on top `[My last video about ai harnesses @ 13:50, 18:29, 46:53]`. Harnesses are now an implementation detail because labs train models on their own harnesses `[43:18; Google Fixed Your Antigravity Sub (Kinda) @ 7:34]`.
- **Claude Code (CLI / Desktop / Agent SDK)**:
  - *Strengths*: Rich built-in tools (subagents, skills, read/edit/bash), massive $200 Ultra sub value ($12k–$15k/mo + $200/mo API credit), 1-hour default cache TTL on subs `[My last video about ai harnesses @ 18:56; Google Fixed Your Antigravity Sub (Kinda) @ 11:08; If you have a Claude sub, watch this @ 12:07]`.
  - *Weaknesses*: Desktop app was `"vibe coded garbage"` (key-doubling bug, cluttered sidebar, cloud-locked Projects); manual `/skill` duplicates prompts and can't stack; Agent SDK had 1.8x 5-hr limit burn vs CLI until entry-point fix; Anthropic enforces Claude Code system prompt on subs `[These 3 skills changed my life @ 7:48, 25:38; Anthropic can't stop winning @ 11:48; Nobody Is Competing With Anthropic @ 41:50; /swarm is amazing (kinda) @ 8:29]`.
- **Codex (CLI / App / AppServer)**:
  - *Strengths*: Only lab allowing subs officially in 3rd-party harnesses; built-in computer use & audio plugin; WebSocket inference for low latency; frequent resets (52 resets Apr–Oct); Skydive voice computer use in macOS ChatGPT app `[These 3 skills changed my life @ 8:50; OpenAI is getting desperate @ 10:49; Google Fixed Your Antigravity Sub (Kinda) @ 9:28; This Might Change Computers Forever @ 2:39]`.
  - *Weaknesses*: Official app UI degraded/unclear; system prompt historically lobotomized models; encrypts subagent prompts on server (can't inspect); lower $200 sub value ($4.3k–$4.5k) `[My last video about ai harnesses @ 39:22; I can't believe Pewdiepie made this @ 19:17; OpenAI is getting desperate @ 5:15]`.
- **T3 Code (ADE, not a harness)**:
  - *Strengths*: Open-source, wraps native harnesses (Claude, Codex, Antigravity, Cursor, Grok, OpenCode, Muse, Pi, ACP registry) without violating ToS; T3 Code MCP (data plane) enables cross-harness orchestration & mid-thread harness switching; WebSocket remote fleet + T3 Connect (3 free devices) + mobile app; inbox sidebar + PR viewer/monitoring + HTML artifacts `[T3 Code broke me @ 4:50, 10:03, 21:45, 27:21; My last video about ai harnesses @ 21:05]`.
  - *Weaknesses*: No native cloud sandboxes (ToS blocks cloning sub auth), decentralized settings drift across machines, no built-in computer use yet (Kua/Ardia CLI workaround), weak local voice input, thread groups still jank, no team-shared threads under 1-user sub ToS, GitHub rate limits & App Store review delays `[Everything I Hate About T3 Code @ 3:34–46:45]`.
- **pi (and Oh My Pi)**:
  - `"Pi has basically no tools included. It's basically just bash"` `[My last video about ai harnesses @ 18:56]`; natively supported in T3 Code `[T3 Code broke me @ 4:50]`. Dismisses harness zealotry (`"congrats on your 3% win"`) `[My last video about ai harnesses @ 38:45, 45:18]`. Warns `pi-antigravity` auth shims caused Google bans; Google's Dec 10 official Pi integration is handicapped by a $200/mo quota bucket `[So about Antigravity... @ 4:58; Google Fixed Your Antigravity Sub (Kinda) @ 0:42, 15:32]`.
- **Antigravity (AGY)**:
  - App is `"garbage"`, CLI leaks email, ignores global `AGENTS.md` standard; however DeepMind actively fixed ACP bindings and updated ToS (Dec 1) to officially bless calling AGY from other harnesses without risking Google account bans `[Progress? @ 13:16, 16:00; GPT-6.2 Is Destroying Your Codebase @ 5:19; So about Antigravity... @ 11:59]`.
- **Cursor & OpenCode**:
  - Cursor (now SpaceX AI): app improved after Lauren joined, but $200 Cursor = $200 usage vs $12k+ on lab subs; BugBot still emits outdated copy-paste fix prompts `[the hard truth about token spend @ 10:40; How Claude Fixes It's Own Code @ 21:12; Google Fixed Your Antigravity Sub (Kinda) @ 6:54]`.
  - OpenCode: easier to build than T3 Code (single harness), uses Claude Agent SDK under the hood, major driver of open-weight usage, limited to Google's $200 pilot bucket `[My last video about ai harnesses @ 44:56; Anthropic can't stop winning @ 12:52; Google Fixed Your Antigravity Sub (Kinda) @ 0:42]`.
- **Portability reality**: Skills/plugins don't automatically carry across harnesses (Claude skills won't show up in Codex; Antigravity ignores global `AGENTS.md`). Portable capabilities belong either in a synced repo (`fleet`) or an MCP server (data plane) rather than harness-specific tool binaries `[My last video about ai harnesses @ 21:05, 40:45; GPT-6.2 Is Destroying Your Codebase @ 5:19]`.

---

## 7. Top 10 Most Actionable Practices for `zanshin-kit` (Ranked)

1. **Make skill descriptions pure trigger phrases and never set `disable-model-invocation`.**
   - Write descriptions like `"Trigger if the user says X"` rather than summaries. Disabling model invocation breaks multi-skill stacking in Claude Code, breaks voice prompting, and duplicates the user's prompt in context as a skill argument `[These 3 skills changed my life @ 4:00, 25:17, 27:58; My New Favorite Skill Is Effortless @ 8:52, 18:55]`.

2. **Strip global `AGENTS.md` / `CLAUDE.md` to near-empty; enforce rules in code & linters before prose.**
   - Keep global files to minimal identity/hard invariants—delete tone, verbosity, and old model-quirk workarounds when models upgrade (nuking `CLAUDE.md` immediately fixed Opus 5.6). Fix recurring agent mistakes in **codebase structure → linters/CI → prose last** `[How Claude Fixes It's Own Code @ 17:42, 39:21; My New Favorite Skill Is Effortless @ 16:48; Opus is back on top? @ 23:37]`.

3. **Ship `full-stop` and `catchup` as core async workflow skills.**
   - `full-stop`: finish → prove with direct evidence → file PR → fix CI/reviews → stop right before merge. `catchup`: fetch `origin`/live GitHub → either **drop** (close obsolete PR, clean up background processes strictly by recorded handle, archive) or **continue** (rebase + 15-second ELI5 + 1 recommended next step) `[These 3 skills changed my life @ 21:15; My New Favorite Skill Is Effortless @ 9:09–13:37]`.

4. **Hard-cap review loops, guard against scope creep, and separate Win from Shipping Risk.**
   - Every review skill needs: a round cap (3–5 rounds), diff-only re-reviews after round 1, `"decline nits"` + `"don't be scared to push back"` to stop 500→61k-line PR bloat, and a 2-axis rating (Win vs. Shipping Risk, where green CI ≠ low risk). Hide target scores from judge subagents `[These 3 skills changed my life @ 5:15; Agents Sucked At UI (Until Today) @ 20:12; GPT-6.2 Is Destroying Your Codebase @ 4:21; /swarm is amazing (kinda) @ 15:53]`.

5. **Use same-family execution and cross-family review—and scope your local Qwen/pi realistically.**
   - Don't build task-routing or cross-family commander skills (`"thinking like it's 2025"`). Let Claude command Claude and Codex command Codex; cross over between Claude Code and Codex *only* for independent read-only review. Keep local Qwen on pi out of complex multi-turn coding/review loops—use it only for trivial/private tasks or let frontier models write deterministic scripts instead `[I can't believe Pewdiepie made this @ 8:40; Stop Searching For the Perfect Model @ 5:49; If you like Open Models, I'm sorry @ 12:23; /swarm is amazing (kinda) @ 10:44–13:16]`.

6. **Encode harness-specific escape hatches, explicit permissions, and handle-only cleanup inside skills.**
   - Explicitly state granted permissions (e.g., `--force-with-lease`, closing obsolete PRs) because OpenAI models stall without them; explicitly map each harness's blocking question tool (`AskUserQuestion` in Claude Code, `request_user_input` in Codex) with a `"ask only when you can't continue alone"` gate; require killing dev servers/watchers strictly by recorded PID/handle, never by port/name `[These 3 skills changed my life @ 15:36, 18:08; My New Favorite Skill Is Effortless @ 11:22]`.

7. **Retain agent history indefinitely, turn repeated failures into evals, then hill-climb deleting skill bloat.**
   - Override Claude Code/Codex's 30-day history truncation. Periodically have an agent mine your logs for skill/tool misfires, build a replay eval, iterate until 100% pass, then delete as much description text as possible while holding 100% (Theo cut MCP context by 52–78%) `[Agents Sucked At UI (Until Today) @ 27:24–29:50; If you have a Claude sub, watch this @ 24:21, 34:18–35:44]`.

8. **Hand-edit skills and debug them with `"Why did you do that?"`—never let agents autonomously rewrite skills.**
   - Letting Opus patch skills bloats them with slop. Extract skills only from repeated prompts, ask the agent why it misfired, patch the exact line by hand, and periodically prune unused skills `[These 3 skills changed my life @ 3:11, 4:51, 15:36; My New Favorite Skill Is Effortless @ 0:00]`.

9. **Require direct observed proof in every implementation skill (and use exploratory PRs as references).**
   - Encode a `Proof` contract: reproduce the original failure → apply fix → watch the same repro pass; run repo CI checks; run the real app for UI/runtime changes (`"Green mocked tests don't prove the user experience"`). For bold perf/refactor tasks, allow a messy exploratory branch to prove the win, then extract a minimal clean PR `[These 3 skills changed my life @ 17:19; Your prompts should feel delusional @ 16:32]`.

10. **Organize `zanshin-kit` like `fleet` (universal vs. harness-specific) and put cross-harness tools in MCP, not harness plugins.**
    - Because harnesses don't share skill paths (and some like Antigravity ignore global `AGENTS.md`), maintain one canonical repo with explicit sync targets for Claude Code, Codex, and pi, and expose any shared stateful tooling over MCP (data plane) rather than rewriting tool binaries per harness `[These 3 skills changed my life @ 2:22; My last video about ai harnesses @ 21:05, 40:45; GPT-6.2 Is Destroying Your Codebase @ 5:19]`.