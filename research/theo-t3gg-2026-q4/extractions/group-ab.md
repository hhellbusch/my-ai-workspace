# Group AB extraction: Theo (t3.gg) transcripts, Oct-Dec 2026

Nine videos, read in full (timestamped body; the trailing "Plain Text" block duplicates it). Citations use short aliases:

| Alias | File | Upload date |
|---|---|---|
| unlimited | how-to-give-claude-unlimited-usage.md | 2026-10-28 |
| cant-stop-winning | anthropic-cant-stop-winning.md | 2026-11-02 |
| desperate | openai-is-getting-desperate.md | 2026-11-03 |
| worse-than-thought | its-so-much-worse-than-i-thought.md | 2026-11-13 |
| stop-searching | stop-searching-for-the-perfect-model.md | 2026-11-16 |
| miss-coding | im-gonna-miss-coding.md | 2026-11-19 |
| delusional | your-prompts-should-feel-delusional.md | 2026-12-05 |
| antigravity | google-fixed-your-antigravity-sub-kinda.md | 2026-12-10 |
| tier-list | the-last-model-tier-list-of-2026-i-hope.md | 2026-12-16 |

Caveats on the source: the transcripts are auto-captions and garble names. Model names are kept as transcribed ("Soul" is probably a GPT-6.x "Sol" model, (interp); "Astra", "Fable", "Neon", "Carbon", "Argon", "Muse Wonderful", "Luna", "Terra" appear as captioned). "Entropic" = Anthropic. "[ __ ]" is a caption bleep. Quotes are verbatim from the captions, including their errors. Theo says repeatedly that his opinions are a snapshot ("this is how I feel about the models right now" [tier-list @ 7:21]), so treat model claims as dated.

A note on scope: none of these nine videos gives direct advice on writing SKILL.md or AGENTS.md files. The skill content is about his own skills (council, full stop, full send, sol loop) as examples of orchestration. What there is appears under "Skills" in each section.

---

## 1. How To Give Claude Unlimited Usage (2026-10-28)

Mostly a "token furnace" showcase. He says outright it is not advice to copy. The reusable part is his hill-climbing recipe.

**Model selection**
- Opus 5.5 is his daily engine at this date. "Opus 5.5 is this weird balance of capability, focus in a model, and price" [unlimited @ 0:00]
- Gemini 4 Argon saturated his private skateboard-trick benchmark, which pushed him to build a harder one. (interp: a benchmark leak or contamination signal.) "getting perfect scores on the questions that were there and then bombing all the questions that weren't." [unlimited @ 4:22]
- Models are cheapening fast, so expensive loops will get cheaper. "intelligence gets four to five times cheaper a month right now" [unlimited @ 36:12]

**Orchestration (the hill-climb recipe)**
- Why long loops work: the model is trained on verifiable rewards, so shape the task like that. "The more you make your task similar to the ways the model was trained, the better it will do at completing those tasks." [unlimited @ 13:47]
- Step 1, pick something tedious. "The more tedious a task I can come up with, the more likely it is that the models can take advantage of that and do crazy things." [unlimited @ 18:42]
- Step 2, a verifier. "Find some way to verify it." [unlimited @ 19:51]. It should be programmatic where possible, or at minimum another agent can judge. "a way that another agent can look at the results and decide if it's working or not." [unlimited @ 20:51]
- Cheap verifier for porting work: run real projects against the reference tool, then inject faults. "start making random errors appear in the code base and make sure those work, too." [unlimited @ 19:51]
- Verifier for fuzzy goals (a game): screenshot comparison judged by a panel. "have a panel of judges compare the original game with my game, and give feedback" [unlimited @ 15:02]
- Ratchet goals. "Do not stop until you're two times faster," [unlimited @ 13:27]
- Step 3, give the agent the tools and environment, then keep fixing whatever blocks it. Step 4, ask the agent what is blocking it. "Ask your agents what the biggest blockers are." [unlimited @ 32:03]
- Steps 3 and 4 repeat. "three and four aren't one-and-done steps. This is a loop." [unlimited @ 33:04]
- Two threads per project: one long-running goal thread, one check-in thread. "One was the infinite goal... The other is a thread I would use to check in sometimes." [unlimited @ 32:03]
- Manager framing. "It's your job to set them up for success, ask them what's slowing them down" [unlimited @ 34:00]
- Parallelism needs elastic compute. Agent queue wait dropped from about 12 hours after offloading to CI-style runners: "This change knocked us down to 1.2 hours" [unlimited @ 25:26]. Per-change gate time then fell with per-agent VMs: "knocked the time per gate down from 70 minutes to 353 seconds, only 6 minutes" [unlimited @ 30:11]
- Snapshot a built environment once and fork it for other agents. "snapshot it, and now when other agents need it, they don't have to pull down the whole universe." [unlimited @ 29:09]
- What fails: too many parallel builds exhaust the machine, so the agent had to invent its own run-permission queue. "Initially, it would just run too many things at once, the computer would oom and die." [unlimited @ 32:03]
- `/goal` is unreliable in this video. "I still don't think you should use it." [unlimited @ 13:58]. See Reversals.

**Skills / AGENTS.md / context:** None named. Prompt content for the game was a concrete, checkable success bar. "You should be able to take a screenshot of it, compare it to the original Skate, and honestly say that the graphics quality is similar." [unlimited @ 15:05]

**Prompting:** Voice-dictated prompts were rough ("I voice detected this pretty hard, so a lot of things broke" [unlimited @ 14:41]). What matters is the measurable acceptance criterion, not polish. Most of his 25 prompts across 4 days were just a nudge: "most of those prompts, by the way, were the word continue when I had to reboot machines." [unlimited @ 5:20]

**Harness observations:** He runs Claude agents against remote VMs (a sponsor-adjacent product, Boat, in which he says he invested: "I bullied them into accepting a check." [unlimited @ 30:31]). He does not recommend pointing agents at a CI platform for local dev loops: "I personally would not recommend that you tell your agents to use Blacksmith in their local dev loop" [unlimited @ 26:08]. Sponsor segment (BrowserBase) [unlimited @ 2:38] is skippable.

**Cost and usage**
- One 4-day thread: "It was over 12 billion tokens and only 25 prompts from me." [unlimited @ 5:20]
- API cost vs subscription: "Don't do this over API prices. Do this with $200 Claude subs" [unlimited @ 19:51]. TS-Rust cost about 40k at API prices, only about 500-800 on subs. [unlimited @ 21:53]
- Compute cost more than tokens: "I spent over two grand on compute on Blacksmith for all of my tests for TS Rust" [unlimited @ 23:58]
- Burn rate scales with unblocking: "I was only able to burn one to two Claude subs a week." (one machine) [unlimited @ 33:04]; he went from six to seven accounts. [unlimited @ 27:11]
- Typical day-to-day average: "the average cost per prompt I send is in the $8 range or cheaper" [unlimited @ 0:15]
- Disclaimer: "I don't think anyone should be doing this, myself included." [unlimited @ 1:59]; "do I think y'all should be building this way today? Absolutely not." [unlimited @ 36:55]

---

## 2. Anthropic Can't Stop Winning (2026-11-02)

Mostly news and drama (Claude "Ultra" plan rename, removal of the 5-hour limit for verified Ultra accounts, Anthropic comms apology, a Graptile sponsor read at 0:39-2:25). Practical bits only:

**Cost and usage**
- Two limits exist: weekly and 5-hour, and the 5-hour one is about compute scarcity, not dollars. "introduced as a way to prevent a subscription user from taking more than a certain percentage of their weekly sub" [cant-stop-winning @ 6:03]
- Subs are heavily subsidized. "The $200 plan gets you as much as 12,000 dollars a month in inference" [cant-stop-winning @ 4:20]
- At this date, normal usage rarely exhausts Ultra. "When I turned off all my hill climbs, I struggled to even do half an account with Ultra right now" [cant-stop-winning @ 4:20]
- Peak load is weekday US-morning: "Absolute peak of prompts being sent is between 7:00 and 9:00 a.m." [cant-stop-winning @ 5:34]. Limit resets tend to land at low-load times. "they tend to be either late at night or on weekends because that is when they have the most compute available" [cant-stop-winning @ 7:20] (interp: schedule heavy loops off-peak.)

**Harness observations**
- Third-party apps calling the Agent SDK burn the 5-hour limit faster than the CLI. "T3 Code uses around 1.8 times more of the 5-hour window per token than the interactive CLI does." [cant-stop-winning @ 11:48]
- `claude -p` does the same. "Even {dash} P does the same thing, by the way." [cant-stop-winning @ 11:48]
- OpenCode's Claude support is also built on the Agent SDK. "They're using agent SDK under the hood, too." [cant-stop-winning @ 12:52]
- He describes an entry-point flag workaround and disclaims account-ban risk ("I cannot be held responsible for any account bans." [cant-stop-winning @ 13:39]). (interp: not worth adopting. It is ToS-adjacent and irrelevant to a plugin that runs inside the official Claude Code CLI.)
- He routes his own inference through a proxy: "I've been routing through CLI proxy anyways" [cant-stop-winning @ 14:35]. He runs seven accounts: "balancing seven different Claude accounts" [cant-stop-winning @ 4:20].

**Model selection / orchestration / skills / prompting:** none in this video.

---

## 3. OpenAI Is Getting Desperate (2026-11-03)

Mostly plan-limit news (Codex limits doubled for the $100/$200/$500 plans, work/chat now counted in limits, WorkOS sponsor at 1:38-2:38). The valuable part is his cost-per-task analysis and his first on-record description of the Council skill.

**Model selection (dated 11/03)**
- Opus 5.5 is the best model. "Opus 5.5 is the best model available, at least as of the time of this recording." [desperate @ 9:29]
- GPT-6.1 "Soul" (Sol) is the value pick: fewer tokens per task. "X high 61 Soul does fewer tokens than Opus 5.5 medium" [desperate @ 6:30]
- Blind review test (Opus and Sol judging reviews written by each): "Opus preferred Opus 66 out of the 83 times. Soul preferred Opus 54 out of the 83 times." [desperate @ 11:50]
- Review price: "The median cost for an Opus review was $1.65 and the median cost for a Soul review was 36 cents." [desperate @ 12:16]
- Verdict. Opus for max quality; Sol if you need more volume. "if a 30 to 50% bump in things you can do in a given month is super, super important to you" [desperate @ 13:06], then accept the capability hit.
- Haiku has no price-capability sweet spot vs smaller OpenAI models. "There's not much reason API price wise to be defaulting to Haiku" [desperate @ 8:39]
- Current OpenAI frontier is not competitive: "nothing that you guys have released is quite there yet." [desperate @ 15:35]

**Effort levels**
- "But remember, I almost never recommend Opus 5.5 Max." [desperate @ 7:38]
- "I mostly rock high with the occasional shift to XI." [desperate @ 7:38] (XI = xhigh.)

**Orchestration**
- Council introduced as a multi-family review skill: "I have a new skill I've been using called Council, where I let my agents review the work I'm doing across different models at once." [desperate @ 10:49] It uses "three to five different model families" and doubles as a like-for-like comparison generator. [desperate @ 10:49]
- His split of subs by job: "I have my OpenAI subs for computer use and verification. I have my Claude subs for all my day-to-day code work." [desperate @ 14:48] (Dated. Compare tier list.) Plus "one Grok sub just for Grok bot." [desperate @ 14:59]

**Cost and usage**
- Price per task is the metric, not price per token. "per token pricing is garbage." [desperate @ 5:23] The third factor is tokens needed. "There is how much tokens it take to solve a problem, which is the thing I think most people miss" [desperate @ 6:04]
- Resets distort sub-value charts: "we got 52 resets in Codex and we got 14 in Claude" (April 16 to October 31). [desperate @ 10:49]
- Sub dollar values (as of 11/03): "the $200 plan on Open AI, no matter what, only gets you 4.3k." vs about 12k for Claude. [desperate @ 5:23]
- Anthropic limits Fable heavily: "weird restrictions like half limits on Fable" [desperate @ 5:23]

**Skills / harness / prompting:** only Council (above). He dislikes the OpenAI "dots" assistant app ("I have not found it to be pleasant" [desperate @ 14:17]); not relevant to coding workflow.

---

## 4. It's So Much Worse Than I Thought... (2026-11-13)

Largely a rant about Gemini 4 Carbon latency and a personal feud with a Google exec (drama, skip; sponsor Infinite Red at 2:10-3:30, skip). Practical content on measuring models in agent loops:

**Model selection (dated 11/13, about Carbon, not Neon)**
- Carbon is far slower in real agent work than benchmarks show. "in like for like work, Gemini was consistently five times slower than anything else." [worse-than-thought @ 1:02]
- Cause is time-to-first-action, not tokens per second. "This model consistently takes over 11 seconds for when the request hits their server to when it starts doing something." [worse-than-thought @ 6:59]
- Compounding: it takes more steps and also over-reads files. "it on average reads a file 8 to 16 times." [worse-than-thought @ 13:03]
- Unreliable caching: "it's a 30% chance it doesn't read from the cache you just wrote." [worse-than-thought @ 13:34]
- Hosting and config: "they put the reasoning effort as part of the model name, not as a separate field like literally everybody else does" [worse-than-thought @ 15:54]. (interp: matters for LiteLLM/Vertex routing and analytics.) He also relays a reply: "The Vertex hosting for Gemini for Carbon is unusable." [worse-than-thought @ 15:54]
- Only upside he grants: less GPT-ish prose. "speaks less in GPT isms than GPT models do." [worse-than-thought @ 15:49]
- Advice: "go get a $20 Claude sub." [worse-than-thought @ 19:00]. Muse (Meta) "fits in perfectly with everything else I do" as a model. [worse-than-thought @ 15:54]

**Orchestration**
- Benchmarks that are single-turn mislead for agentic work. "a lot of the tasks for artificial analysis are not agentic, so they're not multi-turn." [worse-than-thought @ 5:16]
- Judge-timeout pattern: he told parents to abandon a slow reviewer. "If you're stuck waiting for it, but you have work to fix, don't bother, just stop it and get back to work." [worse-than-thought @ 5:58] (interp: a council-style skill needs a per-reviewer timeout so one slow model cannot block the run. This also skews timing data.)
- He audited his own usage rather than trusting benchmarks. "I took the time to audit my real world usage of all of these models." [worse-than-thought @ 0:42]

**Effort levels:** "max effort is bad" and shouldn't be used for anything. "when you don't use max effort for anything because you shouldn't, max effort is bad" [worse-than-thought @ 4:15]

**Harness observations:** Codex historically felt faster due to a WebSocket layer that avoids resending history each turn ([worse-than-thought @ 11:22]; "one of the reasons Codex used to feel so much faster than Claude was because they put this layer in front of the inference to connect over a web socket"). Anthropic caught up without it. (interp: for a local Qwen via LiteLLM, prefill and prompt-cache behavior dominates latency; keep stable prefixes.)

**Skills / AGENTS.md / prompting:** none beyond the judge-timeout instruction in his skill.

---

## 5. Stop Searching For the Perfect Model (2026-11-16)

The core multi-model orchestration video. Introduces "T Stack" and formalizes his skills.

**Model selection**
- Anti-routing stance: "I don't think you should be picking which model to use constantly and making sure you're optimizing for the right one or setting up these fancy routers and pipelines" [stop-searching @ 0:00]
- He mostly stays on one default. "It is very rare that I swap off of my default model once I've picked what I'm using currently." [stop-searching @ 6:51] The default as of filming was Opus 5.5. [stop-searching @ 7:10]
- Reason he swaps: "The main reason I switch between models is because I have tokens to burn from a different subscription." [stop-searching @ 6:51]
- Explicit anti-lesson: "you should use 61 Soul for data and Opus 55 for UI and Muse Wonder for pros, you're not listening" [stop-searching @ 7:10] (the sentence continues "...to a [ __ ] word I'm saying")
- Why multiple families matter: they are distilled from one base. "All of the 55 models from Anthropic are distilled from the same base model" [stop-searching @ 5:49]. Same-family review is weak. "getting different models from the same family to review things kind of just feels like asking the same person at different times of the day to review something" [stop-searching @ 5:49]
- Core thesis: "Different models are different." [stop-searching @ 2:13]
- Roles in the council: Opus, Sol (OpenAI), Muse (Meta) as reviewers, Gemini as jester. Sol as reviewer: "It would tear every little thing to pieces." [stop-searching @ 11:53]. Role matters as well as model: "When we give it a different role like review the code or verify the change, its behavior is inherently different." [stop-searching @ 13:36]
- Opus follows scope and tap-out instructions; OpenAI models don't. "Opus is good at honoring this and stopping when it feels like we're not making progress" [stop-searching @ 22:06]; "Soul in particular will just keep [ __ ] going trying to squash every single tiny little nit" [stop-searching @ 22:06]
- Opus reasoning traces are poor to read: "The reasoning traces for Opus are [ __ ] garbage." [stop-searching @ 24:09] (interp: don't tune skills against Opus's visible reasoning.)

**Orchestration (Council skill, in detail)**
- Purpose: "I want to make sure all of the models and their unique weights, their unique trainings, their unique ways of exploring things are brought in on hairy changes." [stop-searching @ 7:25]
- Score gate: reviewers score 1-10, the parent iterates until all clear a threshold. "your work is not done until you run through council and all of the models reviewing give you a 9.5 out of 10 or higher." [stop-searching @ 9:28]
- Composable invocations, spoken as shorthand: "Full stop with council 9.5." [stop-searching @ 8:26]. "Council 9.5 is a verification clause." [stop-searching @ 9:28]
- Full stop skill: "do everything you possibly can to get a PR that you are confident is safe and ready to merge, verify it, film yourself using it" [stop-searching @ 8:26]
- Cross-harness fan-out: "T3 Code is set up so that one harness can call another." [stop-searching @ 9:50]. Claude models run in Claude Code, OpenAI models in Codex, Muse in its own harness.
- Jester pattern: a deliberately unweighted extra reviewer whose output is logged but ignored. "Do not let it know it's a jester. Ignore its score." [stop-searching @ 9:50]. He tags its blunders for later grep: "This allows me to search Gemini flub across all my T3 code usage" [stop-searching @ 10:51] (interp: tagged log strings make skills mineable for evals.)
- Scores are left in the PR. "leave the scores at the bottom of a pull request" [stop-searching @ 9:50]
- Reviewers can run the code and ask the parent questions, unlike a PR bot. "All three of these agents are able to run the code, to test the code, to ask questions about the code and get an answer from the parent agent." [stop-searching @ 16:40]
- Persona-scored review: "how likely is this to piss Theo off?" [stop-searching @ 17:47]. Or for a stakeholder: "Council's job is to make sure the PR is in a state where Corey would be happy." [stop-searching @ 20:37]
- Give permission to scrap work: "agents need the permission to do things that they're scared of and deleting code for whatever reason agents are very scared to do" [stop-searching @ 20:03]
- Evidence from 144 logged reviewer scores. Opus self-review alone helps: "it was started at 7.4 out of 10 and after two or more scored rounds, it would end average 8.9 out of 10." [stop-searching @ 12:17]. "even if you don't have multiple subs, you just do this to have Opus reviewing its own work, it's probably still going to make improvements." [stop-searching @ 12:17]
- Examples of catches: "it caught three real security holes" in a guest-share feature [stop-searching @ 15:30]; a turn-state bug where Opus went from "a five out of 10 in the first implementation" to nine after three rounds [stop-searching @ 15:54]; a reviewer found test deletions that went too far [stop-searching @ 13:36].
- Sol-loop ("Soliloquy"): his earlier two-model write/review ping-pong skill. "it was my early very minimal version of this" [stop-searching @ 11:53]
- Hit rate claim: "I'm roughly now at the point where when I open a PR that one of my threads made, there's an 80-ish percent chance I can merge it right then." [stop-searching @ 26:37]
- Philosophy: "The agent shouldn't bother you until the code is ready to merge." [stop-searching @ 24:09]

**What fails (his own list)**
- Runaway loops: "I had one thread that had spun up like 600 plus sub agents in order to go through at least 20 rounds of review" [stop-searching @ 21:05]. A 1,000-line PR became 20,000+ lines. [stop-searching @ 22:06]
- Fixes he is applying: gate on a score, not "until no more feedback"; add a cap and a tap-out rule. "I do need to put a cap at the end here of only go a certain number of runs and or a tap out" [stop-searching @ 22:06]; "Do not let repeated reviews result in scope creep." [stop-searching @ 22:06]
- Lower reviewer effort to reduce nitpick explosions. "I'm going to knock down from X high to high because if it goes too hard, it will find too much" [stop-searching @ 23:07]
- Token furnace: "the value versus the token burn here is not a great ratio." [stop-searching @ 10:51]. He hits Muse's weekly limit in "two to three days on the $200 plan" from council loops alone. [stop-searching @ 21:05]

**Skills / AGENTS.md / context:** Named skills: full send, full stop, sol loop (soliloquy), council; repo "T Stack", inspired by Lauren's "P Stack" ("a set of skills to make working across models on increasingly bold tasks much more viable than it was even just months ago" [stop-searching @ 1:00]). He notes P Stack's multi-model approach "very tied to Cursor". [stop-searching @ 1:12] His skills are explicitly personal and meant to be adapted. "you can adjust the way this works and shift the ideas around based on what subs you have, what models you use, what harness you're working in" [stop-searching @ 4:48]. Skills are now "finally formalized in a real repo on GitHub." [stop-searching @ 26:37]

**Prompting:** Voice-dictated; a spoken phrase ("full stop") acts as the skill trigger, which sometimes gets trimmed off by the dictation tool. [stop-searching @ 4:48] (interp: trigger phrases should be robust to transcription.)

**Harness observations:** "Since T3 Code is not a harness, it's harness agnostic, you have to bring a harness." [stop-searching @ 9:50] Gemini via the Antigravity ACP had gaps: "was not fully implemented and was missing a bunch of [ __ ] that Gemini expected" [stop-searching @ 10:51]. Sponsor segment (Macroscope programmable reviewer; roughly 400 merged PRs/day) at 2:17-4:09, skip.

**Cost and usage**
- "you should not use this in its current state if you're paying API prices for your tokens." [stop-searching @ 23:07]
- Works when "you're stacking subscriptions". [stop-searching @ 23:07]
- On marginal gains: "that's worth the token burn for me" even if council only adds 5% to merge-readiness. [stop-searching @ 25:36]

---

## 6. I'm Gonna Miss Coding (2026-11-19)

Essay/reaction video to Lauren's "coding is dead" article, largely emotional and cultural. Sponsor (Depot) at 2:21 and a long personal tribute section (about 20:54-27:50) are skippable. Very little operational content.

**Model selection / orchestration / harness / cost:** none.

**Prompting / context (thin, mostly interp)**
- Hand-editing is a last resort. Quote relayed from Alex via Lauren: "You just need to figure out that series of input tokens. Don't give up and give into hand editing." [miss-coding @ 19:06]
- Fix the prompt, not the code. "if she can figure out the right incantations, the right prompts and context in order to drive an agent towards the vision" [miss-coding @ 19:53]
- Speedrun framing, which reads as an argument for capturing a working prompt as a reusable skill (interp). "if you get it right once, then you never have to think about the thing again." [miss-coding @ 19:06]
- Claims: "Claude writes more than 90% of my own code." [miss-coding @ 0:13]. "like 99% of the code being written today is being written by AI" [miss-coding @ 13:42]
- Posture: "Learn to love things moving, not where things are." [miss-coding @ 6:51]

**Skills:** He credits other people's skill repos. "Matt Pocock, the creator of the crazy Matt skills that everyone loves and talks about" [miss-coding @ 7:52] (a named external reference, worth looking at; not described in this video). Also P Stack (Lauren/Cursor).

---

## 7. Your Prompts Should Feel Delusional (2026-12-05)

The central prompting video. Sponsor (Blacksmith) at 1:20-3:36, skip. Personal sleep/psychosis-score comedy at 20:18-22:59, skip beyond the two extracted facts.

**Prompting (what "delusional" means)**
- Thesis: ask for the seemingly impossible. "I want to encourage you guys to try and make your agents do things that shouldn't be possible." [delusional @ 0:00]
- Source examples (Lauren's tweet): "Make this 100 times faster. Delete half the codebase without breaking anything." [delusional @ 0:18]. Also "Turn every bug we've ever fixed into a property test." [delusional @ 0:18]
- It works only with a verifier. "it's really important that you have your project set up so that your agents have everything they need to verify the work." [delusional @ 5:15]
- Measure first. "I often start these types of delusional explorations with finding a way to measure the thing" [delusional @ 16:07]. "the agent will gladly work indefinitely on crazy things as long as there's some end goal that it can validate against." [delusional @ 16:07]
- Word choice that signals license to be ambitious. "These types of pieces let the model know this is exploratory." [delusional @ 18:46]. Examples from his prompt: "bold", "boiling the ocean". [delusional @ 18:46]
- Models underestimate what is possible now. "the data they're trained on is from a world before most of this was possible." [delusional @ 18:18]
- Numeric, snap-style targets are his habit (80% less data, 50% faster, costs below a number): "arbitrary number and Thanos snap style prompts" [delusional @ 20:18]
- Pair the ambition with a pushback request. He asks "how insane is this? Am I crazy for thinking this? Push back on this" before big pitches, and cuts scope when real tradeoffs appear. [delusional @ 21:37] (interp: a built-in sanity check.)
- Start low-risk (test purge) and lean in. "If you do something like this and it causes problems, you can revert, learn from it, and adjust accordingly." [delusional @ 5:15]

**Skills / evals / context**
- Ask the agent what it lacks. "if I wanted you to work on this project more actively and do more end-to-end testing and debugging of your work as you go, what would be helpful?" [delusional @ 5:58]
- Mine your own history for evals. "find everything similar to this. Once I have that collection of failures, I can turn it into fake threads that I can then use as an eval" [delusional @ 7:00]
- Give agents real data. "the ability for an agent to copy from the real database that you're using" [delusional @ 9:34]
- Uses Council inside prompts as the approval gate, e.g. "Consult the council and iterate until all of them would score nine out of 10 or higher on categories like tolerable, not cringe, clear, tasteful, etc." [delusional @ 21:16]
- An agent analysis of his history doubles as a way to find recurring prompt patterns. "I had Neon go through all of my history across my agents and give me a psychosis score." [delusional @ 0:18]

**Orchestration**
- Swarm of small models for bulk classification. "send off a swarm of Haiku 55 sub agents and workflows to identify as many deletable tests as possible." [delusional @ 3:48]. Plus an explicit completion contract: "Don't come back to me until you have a PR ready to go with a massive reduction in tests." [delusional @ 3:48]. Result: about 260,000 lines deleted; PR up in under 2 hours. "I sent this prompt at 14:56 and at 16:42, just under 2 hours later, they'd had a PR up." [delusional @ 4:48]
- Exploratory PR as a reference artifact. A 36,000-line unmergeable PR was mined by a second agent to produce a roughly 300-line PR with a 68% gain. "simply proving to your agents that it is possible to get the wins you're looking for helps steer them towards the place that you want to end up" [delusional @ 17:18]
- Hand work across models. When one fails, try another. "when one model fails to find the opportunities, another often can." [delusional @ 10:36]. Startup-time task: Opus about 8%, Fable about 30%, Neon 86%. "it came back after 12 hours with an 86% improvement." [delusional @ 14:46]
- Prompt trick for the winning model: "If it liked it, use it. If it didn't, throw it away and start its own thing." [delusional @ 14:46]
- A cautionary point on wrong metrics: the weaker run measured only cold launch while the user's complaint was reopen after sleep. "I measured only cold launch." [delusional @ 15:05]
- `/goal` use (see Reversals). "I did a slash goal because it's a good way to make most models continue working on a thing indefinitely." [delusional @ 12:11]. A three-condition goal in one command: size under half, wasm under half, performance faster than two other implementations. [delusional @ 12:30]

**Model selection (dated 12/05)**
- Neon (Gemini 4) for performance and bold rewrites. "If you are trying these types of bold prompts around performance stuff, I highly recommend having Neon be one of the first ones you try." [delusional @ 10:36]
- Opus 5.5 was "like the only model even close to this tier" earlier in the quarter. [delusional @ 10:36]
- GPT-6.2 Sol and Astra "had no luck at all" on the Rust port. [delusional @ 10:36]
- `/goal` per model family: "I find that entropic models tend to not need it as much." [delusional @ 12:11]. "Gemini benefits from it just because it likes to stop a bit more than it should." [delusional @ 12:25]. OpenAI: "It's basically the only way to get an OpenAI model to run for more than an hour, but then it just kind of falls apart right now anyways." [delusional @ 12:30]

**Cost and usage:** "Opus 55 having the generous limits it did really unlocked this side of me" [delusional @ 7:00-8:01]. Run lengths: a 12-hour Neon run for one goal [delusional @ 14:46], and a Rust-port thread that "ran for about a week and a half" [delusional @ 10:36].

**Harness observations:** Agents verify mobile changes in emulators: "with the Android emulator it had access to, it was able to do a 68% performance improvement" [delusional @ 17:18].

---

## 8. Google Fixed Your Antigravity Sub (Kinda) (2026-12-10)

Mostly subscription-policy analysis. Sponsor (Blacksmith) at 1:38-4:13, skip. Relevant to pi because it concerns using subscriptions inside pi.

**Model selection:** "I think we've established at this point that Gemini 4 Neon is an incredible model." [antigravity @ 0:00]

**Harness observations**
- Pi support: "your Google AI Ultra subs are now in Pi." [antigravity @ 0:00]. He says the company "who runs Irandel, which is the company that acquired and maintains Pi now" [antigravity @ 0:00] (name garbled in caption; interp: Pi has a corporate maintainer).
- Supported third-party harnesses listed by Google: "Amp, FX, Hermes agent, Omi Pi, OpenClaw, OpenCode, Pi" [antigravity @ 0:42] (caption-garbled).
- Quota is small. "The quota is a small monthly bucket for third-party harnesses." [antigravity @ 0:42]; it is a 30-day pilot. It turned out "exactly $200." [antigravity @ 15:36]
- He dislikes Antigravity itself. "It's actually one of my least favorites" [antigravity @ 0:00]. T3 Code takes a separate route: "We are a different path that is fully supported allowed with all of your limits." [antigravity @ 10:07]
- Why labs restrict third-party harnesses: they train models on their own harness. "they started training the models to better use their specific harnesses." [antigravity @ 7:34]. "it might perform slightly better, it might perform the same, it might perform slightly worse." [antigravity @ 8:35] (interp: tool-call behavior for a local Qwen in pi is untuned, so expect variance.)
- Early-to-mid 2025 history: "Pi and OpenCode were legitimately better and much lower token usage to get work done in compared to using the official harnesses." [antigravity @ 7:34]. He says labs caught up since.
- Integration paths the labs expose: ACP (Antigravity), "a custom SDK like the agent SDK that is exposed by our friends over at Anthropic", and Codex's app server. [antigravity @ 10:07]

**Cost and usage**
- Sub vs API dollars, $200 plans: Claude about 12,000, Gemini Ultra about 10,400, OpenAI about 4,500. "The Gemini Ultra plan, which is their $200 a month plan, gets you around $10,400 of usage." [antigravity @ 4:13]
- Frame: API prices are inflated. "Most of these companies are getting 95% plus margins on those API prices" [antigravity @ 5:27]. "it is really hard to justify paying API prices for dev work if you don't absolutely have to." [antigravity @ 16:11]
- His own scale: "My monthly spend by API prices for my day-to-day work is upwards of like $40,000 right now" [antigravity @ 5:27]; "I have seven subs with Claude, a handful with Codex that I'm honestly not using too much nowadays, and then a couple Gemini subs" [antigravity @ 6:28]
- Hidden perk: "$200 Claude subs give you a $200 recurring API credit, which is super useful." [antigravity @ 11:33]. He uses it for evals. Codex Pro gives a similar key he puts in CI. [antigravity @ 11:33-11:57] (interp: a ready funding source for a zanshin-kit eval harness, no extra spend.)
- One-user rule: "One subscription should be used by one person." [antigravity @ 13:01]. Agents prompting each other is fine ("They can let their agents prompt each other"); letting others in is not ("Once you let someone else SSH into your machine to use your sub, then it's all over."). [antigravity @ 13:01]
- Sponsor-segment claim, but a practical one: slow CI blocks agents past the prompt-cache TTL. "they'll often miss their cache TTLs, and then you're eating a ton more tokens that should have been cached" [antigravity @ 2:40]

**Orchestration / skills / prompting:** none.

---

## 9. The Last Model Tier List of 2026 (I Hope) (2026-12-16)

The densest model-selection source in the group. Treat as the most current view.

**Ground rules of the list**
- Not a benchmark. "This model tier list is from me. This is my opinions on how I feel when I click the model picker" [tier-list @ 0:41]
- Weighting: "unique value gets you a higher score than overall competence." [tier-list @ 0:41]
- Ranked by use: "everything in the top two tiers is stuff I use every day, and everything below is stuff that I don't really use a whole lot nowadays." [tier-list @ 7:21]
- Perishable: "when an incredible model drops, it should shift everything around." [tier-list @ 7:21]

**The tier list, with reasons**

| Tier | Model | His reason (verbatim) |
|---|---|---|
| S | GPT-6.3 Astra | "Generally speaking, you can throw it at a task and it will solve it." [tier-list @ 5:28]. Readable now: "you can actually read its outputs now." [tier-list @ 4:58]. Flaw: "I forgot about how uh how OpenAI the OpenAI models are." [tier-list @ 4:58] |
| A+ (new tier) | Gemini 4 Neon | "Neon is this first of a new era of coherency in models" [tier-list @ 19:52]. Best at relentless perf work. See below. |
| A | Opus 5.5 | "I honestly changed how I develop forever because of Opus 5.5." [tier-list @ 24:35]. Long-run focus: "it was able to stay focused on long running honestly better than Astra still, and in some places better than Neon." [tier-list @ 25:28] |
| A | Fable (5.2) | Best unblocker. "I still love Fable as the unblocker." [tier-list @ 28:43]. "If something's just running in circles, I pull in Fable" [tier-list @ 28:43] |
| C | Sonnet 5.5 | Bumped from D for one job. "Sonnet is a title generator." [tier-list @ 28:43]. See cost notes below. |
| D/C boundary | Haiku 5.5 | "I just don't particularly find it very useful." [tier-list @ 17:00]. Placed slightly above Luna in his usefulness ranking; exact tier not stated (interp: about C/D). |
| C/D | GPT-6.2 Sol | "I'm somewhere between a C or a D for this." [tier-list @ 5:39]. "62 Soul is out of my rotation." [tier-list @ 17:53] |
| (not listed) | GPT-6.2 Astra | He says he would put it at D: "62 Astra was too expensive and too smart to act as miserably dumb as it did." [tier-list @ 5:56] |
| D ("dated") | GPT-6.1 Terra | "just not particularly useful right now." [tier-list @ 7:55] |
| D | GPT-6 Luna | "I'm finding it harder and harder to justify" [tier-list @ 8:19] |
| D | Muse Wonderful | Was novel for coherence; "The coherency feels less novel now that we got other models that are more coherent." [tier-list @ 10:43]. Liked for tone and steerability; but "there is no API for it." [tier-list @ 9:48] |
| F/G | Gemini 4 Carbon | "easy F tier, just bad model, unpleasant to use." [tier-list @ 10:52] |
| F/G | Grok 4.7 | Joke placement at bottom: "We have the G tier now for Grock and Gemini." [tier-list @ 11:53] ("D tier now stands for dated and F tier now stands for grok." [tier-list @ 8:30]) |
| unranked | DeepSeek new snapshot, Muse Ember | "I don't want to include models I haven't meaningfully used here." [tier-list @ 18:20] |

**Model-by-task claims (dated 12/16)**
- Astra: smarter than OpenAI's earlier models but gets stuck on long tasks. "Astra is better than it was before at those things, but it still gets stuck when it does those long tasks." [tier-list @ 26:03]. On perf hellscapes it "still taps out earlier and gets lost in the weeds faster than Neon." [tier-list @ 22:55]
- Neon: persistence on perf. "the persistence that it has on absolute hellscapes of prompts for performance stuff in particular." [tier-list @ 22:21]. Example asks: "make the database three times faster" [tier-list @ 22:36]
- Neon as reviewer of Astra: "Neon is also the model I have reviewing Astra's code pretty often, which I find is better than the other way" [tier-list @ 23:18]
- Neon as orchestrator, bad: "I've had to relegate Neon to being a thing the other models call because it's too steerable by the other models as the main model." [tier-list @ 23:36]. Mechanism: "it will consider all of them and it will implement something for all of them, even if those things aren't a big deal." [tier-list @ 23:18]
- Neon's communication style. "Neon tells you what it did very clearly, points out something you missed cuz it somehow psychically knows what you're not paying enough attention to" [tier-list @ 19:52]
- Neon not for latency-sensitive tasks (title generation): "was just far too slow to be considered." [tier-list @ 15:50]
- Opus/Fable vs Astra/Neon: "for me, Opus has been replaced with Neon and Fable has been replaced with Astra." [tier-list @ 26:43]
- Sol as reviewer: "it will often steer models into rabbit holes" [tier-list @ 6:38]; "bloat a PR from like 500 lines to 60,000" [tier-list @ 6:57]. If you use it: "very strict in your instructions that it should clearly describe the importance of the things it flags and vet the things it flags, too." [tier-list @ 7:09]
- Haiku-class small models: write code instead. "Most things that Haiku is smart enough to do, Opus, Fable, Neon, Astra, and others are smart enough to write code to have it do it instead" [tier-list @ 17:00]. "We need another small model revolution." [tier-list @ 18:18]
- Carbon: "Carbon performs worse than Opus in most real world work by a lot." [tier-list @ 26:43]
- Gemini API quirks: Google "cache TTL, all that is terrible" [tier-list @ 15:50].

**Cost, tokens, effort**
- Sonnet 5.5 burns tokens. "Its max tier was 285,000 tokens versus 63 Astra doing 45k tokens." [tier-list @ 13:22]. About $10/task on average vs Astra max $6.13. [tier-list @ 12:43-12:56]
- Smaller is not cheaper. "This idea that the smaller model is always cheaper needs to get out of your skulls." [tier-list @ 16:12]
- Title-gen benchmark: Sonnet 5.5 low/medium finishes in under two seconds at about $5 per thousand; Luna about 30 cents but slower. [tier-list @ 14:54-15:21]. "Five bucks for a thousand thread titles is not a big deal." [tier-list @ 15:21]
- Sonnet only works at low/medium. "Sonnet 5.5 on the low and medium tier is a lot more reasonable than it might have seemed before" [tier-list @ 13:47]
- Antigravity (Neon) token volume: "Anti-Gravity is 2X my Claude tokens." [tier-list @ 21:08]. Real work mix in recent days: "like 50 to 80 bill of Codex tokens were real tokens" [tier-list @ 21:51], about 20B Antigravity and 10B Claude Code.
- One-sub advice: "if I had to pick just one $200 sub, I think I would still pick the Claude sub" [tier-list @ 26:15], because "they are the only lab that has a big model and a great medium model at the same time." [tier-list @ 26:15]
- Best setup: "If you're using a tool that lets you use Astra and Neon together, that is an unbeatable combo right now." [tier-list @ 27:13]
- Sponsor claim: CI waits beyond cache TTL waste tokens. "you're also paying to re-ingest all the tokens" [tier-list @ 2:55] (sponsor segment).

**Orchestration / skills:** He rewrote his skills when Sol fell out. "I just rewrote all my skills, including my Soul loop skill, to no longer use 62 Soul." [tier-list @ 7:21] (interp: model names are the highest-churn content in a skill.) Council-like review by a different family persists (Neon reviewing Astra).

**Harness observations:** Antigravity is a heavy-use route to Neon for him despite the app's quality; he picks models in other tools. On OpenAI's long-run option: "The new uh persistent mode does help, not quite enough." [tier-list @ 26:03]

---

## Cross-video takeaways (this group)

1. **Verification is the lever.** Long loops and "delusional" prompts both depend on a pass/fail check the agent can run. Theo's recipe: pick a tedious goal, build a verifier, equip the agent, and repeatedly ask the agent what blocks it. [unlimited @ 19:51, 33:04; delusional @ 16:07] For zanshin-kit (interp): skills should name the check that proves done.
2. **Cross-family review beats same-family review.** Council (3-5 families, score gate such as 9.5/10) caught real bugs; same-family reviewers behave like one person at different times. [stop-searching @ 5:49, 9:28] Even a single model reviewing itself in a reviewer role raised scores from 7.4 to 8.9. [stop-searching @ 12:17] (interp: for a local-Qwen setup, run Qwen plus a hosted model as reviewers.)
3. **Every review loop needs a cap, a tap-out rule, and a scope guard.** Without them he saw 600+ subagents and PRs growing 20x; OpenAI models kept nitpicking. [stop-searching @ 21:05, 22:06] Also give reviewers a timeout. [worse-than-thought @ 5:58]
4. **Don't route per task; keep one default plus diversity at review time.** He explicitly rejects model-for-task routers [stop-searching @ 0:00], yet his December tier list shows real niches (Neon for perf and review, Fable as unblocker, Sonnet for low-effort title gen). [tier-list @ 28:43] (interp: put such niches in a dated, swappable table, not in skill bodies.)
5. **Model opinions expire in weeks.** Sol went from "neck and neck" with Opus on value [desperate @ 7:38-8:39] to "out of my rotation" [tier-list @ 17:53]; Gemini went from "I can't respect you if you pick Gemini" [worse-than-thought @ 1:15] to Neon at A+ one month later. Keep model names, effort levels and thresholds out of portable skill text, or date them.
6. **Effort and cost heuristics.** Default to high, occasionally xhigh, avoid max; judge by cost per task and tokens per task, not price per token; smaller models are often slower and costlier because they burn tokens. [desperate @ 7:38, 6:04; tier-list @ 16:12]. Small models are best as bulk workers where code does the heavy lifting. [tier-list @ 17:00] (interp: this is the nearest guidance for a local Qwen.)
7. **"Don't bother me until it's merge-ready."** His completion contract (full stop + council threshold) aims to leave the human reading a finished PR, claiming roughly 80% direct-merge rate. [stop-searching @ 24:09, 26:37] Normal per-prompt cost is "in the $8 range or cheaper". [unlimited @ 0:15]
8. **Harness fit matters for non-native models.** Labs train for their own harness; a model in another harness may do better, same, or worse. [antigravity @ 8:35] Pi was once better than official harnesses on tokens (early-mid 2025). [antigravity @ 7:34] (interp: expect to tune prompts and tool descriptions for Qwen in pi rather than assume parity.)
9. **Mine your own history for evals.** Collect failures, replay them as fake threads, log tagged markers (e.g. a grep-able "flub" tag) and analyze scores. [delusional @ 7:00; stop-searching @ 10:51, 12:17] The $200 Claude and Codex subs include a $200 API credit he uses for evals. [antigravity @ 11:33]
10. **Tensions to track:** `/goal` called a "foot gun" on 10/28 and "pretty useful with Gemini" on 12/05 [unlimited @ 13:58; delusional @ 12:30]; Haiku 5.5 used as a deletion swarm in a 12/05 prompt but dismissed in the 12/16 tier list [delusional @ 3:48; tier-list @ 17:00]; Opus the "best model available" on 11/03 vs A tier behind Astra/Neon on 12/16. [desperate @ 9:29; tier-list @ 24:11]
