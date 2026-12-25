# Extraction: group AA (9 Theo videos, Oct-Dec 2026)

Sections are in chronological order of upload. "Neon" = Gemini 4 Neon; "Fable", "Opus", "Astra" etc. are model names as Theo uses them. (interp) marks my own reading.

## V-TOKEN: "the hard truth about token spend" (the-hard-truth-about-token-spend.md, uploaded 2026-10-27, ~36 min)

Mostly a drama/economics rebuttal (Lauren's Cursor token spend, Peter's and David Cramer's takes). Depot sponsor [2:09-4:14] skipped. Little harness/skills content; value is cost-model intuition and one model-preference datapoint.

### Model selection (as of 2026-10-27)
- His own daily driver: "I am almost exclusively using Opus 5.5." [the-hard-truth-about-token-spend @ 6:05]
- Cheap open-ish models now preferred over last year's frontier: "I would never choose GPT-5 or O1 or any model released last year over GLM-53 Flash because 53 Flash is genuinely really pleasant to work with." [the-hard-truth-about-token-spend @ 16:03]
- Why: agentic follow-through: "It's good at long-running agentic tasks. You ask it to do a thing and it does it." [the-hard-truth-about-token-spend @ 16:14-16:19]
- Older models were "worse at working with you", not just dumber; GPT-4o in Open Code "couldn't figure out how to call tools." [the-hard-truth-about-token-spend @ 20:56] (that second quote is a commenter he reads out, Theo agrees)
- "GPT-6 Luna is 100 times cheaper than GPT-5 and it's legitimately smarter and better in every way I can think of." [the-hard-truth-about-token-spend @ 21:28]
- Rebuts the cheap-model-only camp: that person said "you should probably just keep using models like GPT 5.6 Soul or Sonnet or Opus 5.0 because the cost savings were worth it", which forced "a whole video about why you should use smart models on." [the-hard-truth-about-token-spend @ 13:50]
- Lauren (Cursor/SpaceX AI) probably uses Grok heavily, cheaper than Opus/Fable/Astra. [the-hard-truth-about-token-spend @ 5:52]

### Orchestration
- No concrete orchestration pattern. Only: "she's also doing very, very deep long agentic runs", filing "thousands of PR's a month." [the-hard-truth-about-token-spend @ 10:40-11:04]
- He uses agents to run the numbers: "I told my agents to keep going. What is the cheapest that gets close?" [the-hard-truth-about-token-spend @ 24:44]
- Advice: verify viral numbers with a model: "screenshot the tweet and throw it at Claude or Codex and ask them to verify the numbers." [the-hard-truth-about-token-spend @ 32:39]

### Skills / AGENTS.md / context
- Nothing on skills. Relevant to the "which kinds of tokens cost what" model below (context-caching economics).

### Harness
- Tool use as the real shift: he mocked Windsurf letting the model run commands, now: "I did not see the future where models would use tools and bash to do their work." [the-hard-truth-about-token-spend @ 22:14]
- Cursor (now owned by SpaceX AI per Theo) quickly improved in speed/bugs after Lauren joined; Grokbot called "the coolest product out of SpaceX AI." [the-hard-truth-about-token-spend @ 9:52]

### Cost and usage (the main payload)
- Token types: cache read, cache write, input, output priced very differently: "There's four types of tokens, and they're all priced very, very differently." [the-hard-truth-about-token-spend @ 6:05]
- His blended Opus 5.5 cost is "41 cents" per million tokens vs the $8-15 people assume, because cache reads are $0.20/M. [the-hard-truth-about-token-spend @ 6:05-7:05]
- Cost split: "half my cost is cash read... half is cash write, and the input and output tokens... make up less than 8% of my total spent." [the-hard-truth-about-token-spend @ 7:05] (interp: keep context stable and prefix-cacheable; cache writes and reads are the bill, not fresh input.)
- Aggregate token counts on dashboards are meaningless without that split. [the-hard-truth-about-token-spend @ 5:54-6:05]
- Price trend: at fixed intelligence, "56 cents per task" (Sonnet 4.5, Sep 2025) fell to "0.45 cents per task", about 100x in a year. [the-hard-truth-about-token-spend @ 12:40]
- Applied example: o1 on Skate Bench "12 cents per task" vs GLM 5.3 Flash scoring higher at far lower cost: "680 times cheaper in under 2 years." [the-hard-truth-about-token-spend @ 25:08]
- Plan around it: spend on the smartest model anyway ("we're chasing the dragon"), but equivalent-tier work gets near free. [the-hard-truth-about-token-spend @ 30:02] (interp: a local Qwen is a rational tier for "equivalent-to-last-year" work.)
- His own tail spend: "throwing away 500k in tokens on a rewrite of TypeScript just for fun." [the-hard-truth-about-token-spend @ 32:26]
- He logs his own history: "a terabyte of my own history with models in a clickhouse database." [the-hard-truth-about-token-spend @ 28:12] (interp: supports building a trace/eval store.)
- Task cost did not drop per ticket because the agent now does the work (run dev server, check browser) you used to do by hand: "I'm not doing the [ __ ] work anymore." [the-hard-truth-about-token-spend @ 26:10]

### Disagreements / reversals
- Self-admitted reversals: wrong about intelligence ceiling, wrong about Windsurf command-running, wrong that cost drops are ~10x/yr ("closer to a hundredx"), wrong that Anthropic could not do RL. [the-hard-truth-about-token-spend @ 34:46]
- Contradicts David Cramer (Sentry) on "cheaper models are enough / old model retirement hides price drops."
- Style rule he proposes: weigh claims by numbers, not by who is nice: "watch for when people go after someone's motivations instead of trying to understand what they're saying." [the-hard-truth-about-token-spend @ 33:40]

## V-UI: "Agents Sucked At UI (Until Today)" (agents-sucked-at-ui-until-today.md, uploaded 2026-11-03, ~32 min)

Sponsor: Magic Patterns [2:35-4:12], skipped. This is the richest video in the group for orchestration and skills.

### Model selection (as of 2026-11-03)
- Council of three strong models, one per provider: "Opus 5 5, Muse wonderful, and Codex GPT 6.1." [agents-sucked-at-ui-until-today @ 7:25] ("6.1 Soul" in speech = GPT-6.1 Sol, interp.)
- Gemini 4 Argon is deliberately the "jester": "Gemini for Argon... Do not let it know it's a jester. Ignore its score." [agents-sucked-at-ui-until-today @ 9:43]
- Evidence Argon is unreliable (Nov 2026): "it quoted line numbers up to 173 in a file that had 72 lines"; also hallucinated an IP and a phone name. [agents-sucked-at-ui-until-today @ 10:34] Also "Gemini is both bad and slow" so do not block on it. [agents-sucked-at-ui-until-today @ 19:11] (Reversed a month later: see V-NEON, Gemini 4 Neon is his top PR author.)
- Muse (called "Muse wonderful") is the harshest design grader and has tight usage: "Muse is only a 7.9... Finally run out of Muse." [agents-sucked-at-ui-until-today @ 17:26]
- Claude gets design credit but not much: "his designs can be good, they're often mid at best." [agents-sucked-at-ui-until-today @ 0:13]
- Opus rated Codex's UI above Claude Code's; Muse said Codex "super unclear". [agents-sucked-at-ui-until-today @ 16:03]
- Scores depend on context: judged alone, Codex thought T3 went from 6 to 9; judged against Claude Code and Codex screenshots, it "went from seven to 7.4." [agents-sucked-at-ui-until-today @ 15:02]
- Sonnet 5.5 passed only about 60-66 of 85-88 MCP tool-use eval cases at first. [agents-sucked-at-ui-until-today @ 27:24] (the transcript says "Sonnet 5.5"; interp: possibly mis-transcribed "Opus")

### Orchestration
- Core technique is hill climbing, not skills: "I didn't do this by adding a whole bunch of skills... I did this by turning it into a hell climb." [agents-sucked-at-ui-until-today @ 1:01]
- Cost shape: "about 18 hours across five models, 30-plus rounds of reviews." [agents-sucked-at-ui-until-today @ 1:34]
- Prompt pattern: "/goal ... Go at it until the council agrees that a set of screenshots of the app are at least nine out of 10." [agents-sucked-at-ui-until-today @ 6:17]
- Programmatic hill climbs are better than vibe ones: "if you can take a problem you have and turn it into a program that gives a score, your agents are going to make that score go up." [agents-sucked-at-ui-until-today @ 26:22]
- His programmatic examples: "run until the E val for MCP passes with a third as much context" and "no UI regressions... but send 4x less data to the client." [agents-sucked-at-ui-until-today @ 8:27]
- Vibe-score hill climbs are noisy: "You can give the same screenshot to the same model three times and get three different scores." Mitigation: require agreement from multiple models at 9+. [agents-sucked-at-ui-until-today @ 9:12]
- Add an external reference: he gave the council screenshots of Claude Code and Codex and said "I want T3 Code to score higher than these apps." The first-pass 9/10 collapsed to 7.4 once references were in. [agents-sucked-at-ui-until-today @ 14:32]
- Cheap-model-first gating to save quota: "stop asking Muse and Opus until Soul's score is high enough." [agents-sucked-at-ui-until-today @ 17:04]
- Raising the bar escalates runs: 9 to 9.5 meant "taking 10 additional runs" (vs 3-5 earlier). Possible leak of the target into reviewers: "I might tell the parent agent to not let the sub-agents know that there is a score they're trying to hit." [agents-sucked-at-ui-until-today @ 20:12-20:45]
- Fork and worktree: fork the thread into a new worktree so the original PR stays mergeable while the climb continues. [agents-sucked-at-ui-until-today @ 18:36]
- Context-clearing by pasting the PR into a new thread, then appending new constraints mid-run. [agents-sucked-at-ui-until-today @ 13:49-14:32]
- Taste corrections go in the prompt late: "too grayscale. Make sure the new improvements help restore some color." [agents-sucked-at-ui-until-today @ 23:55]
- Visual diff tooling: asked the model to produce annotated before/after diagrams because he could not see the differences. [agents-sucked-at-ui-until-today @ 11:52]
- Results: Opus 6 -> 8, Muse 6 -> 7.5, Soul 6.5 -> 8 after round 1; final run Soul 10/10, Opus mostly 10, Muse 10. [agents-sucked-at-ui-until-today @ 11:15, 23:33, 25:11]

### Skills / AGENTS.md / context
- "T-Stack" is his new minimal skills repo: "T-Stack is now a thing. It is very minimal." Includes the council skill. [agents-sucked-at-ui-until-today @ 6:30]
- Council skill text: "Bring in three delegates... Use one strong model from each of the three different providers... For reviewer feedback, keep the work read only." [agents-sucked-at-ui-until-today @ 6:58-7:25]
- Council scoring contract: "ask each delegate for a score out of 10. Count each full review pass as one round. A fresh review after fixes starts a new round." Updated later to report rounds and score history. [agents-sucked-at-ui-until-today @ 7:25, 12:35]
- Jester clause for Gemini: log "anything funny" under "Gemini flub" in the final reply only. [agents-sucked-at-ui-until-today @ 9:43]
- Skill is deliberately plain: "my skill was very very basic... I'm just giving the LLM my mental model for how I would do this." [agents-sucked-at-ui-until-today @ 25:11]
- Previous precursor: "Soul loop" (one model gives aggressive code feedback until it says fine), described in his scale video. [agents-sucked-at-ui-until-today @ 7:25]
- Warning about /goal: "the quickest way to burn a bunch of tokens and get nothing out of it is to add {slash}goal to the front of your prompt", but it works if the prompt is right. [agents-sucked-at-ui-until-today @ 5:19]
- Eval-first tool descriptions: collected every time models misused the T3 MCP (open new thread vs sub-agent, leave thread visible), categorized, built a 2,000+ line eval. [agents-sucked-at-ui-until-today @ 26:22-28:38]
- Two-phase description tuning: first reach a perfect score, commit, then "delete as much as you possibly can from the descriptions... a third the size it was before and still get a perfect score." [agents-sucked-at-ui-until-today @ 28:38]
- Result: "52% less from T3 code, 78% less from T3 code with tool search on." [agents-sucked-at-ui-until-today @ 29:50]. Scores can drop during compression (66/85 -> 63/85) and that is acceptable only if the eval is your gate. [agents-sucked-at-ui-until-today @ 28:38]
- Task-priming: copy failing history from his ClickHouse/DB trace store and give it to the model as "vague guidance... not specific instructions." [agents-sucked-at-ui-until-today @ 28:08]
- (interp) For zanshin-kit: a "tool/skill description eval + shrink loop" is directly portable: log misfires, turn them into cases, shrink skill descriptions until pass rate holds.

### Harness
- T3 Code is the substrate that makes cross-provider councils practical: "do you know how nice it is to have your agents able to spawn using your subscriptions and other things like this and communicate back and forth." [agents-sucked-at-ui-until-today @ 16:03]. Skill needs T3 Code: "If you're not using T3 Code, good luck figuring out how to do this right." [agents-sucked-at-ui-until-today @ 7:25]
- T3 Code supports forks and worktrees natively; has a beta tab toggle for the new UI. [agents-sucked-at-ui-until-today @ 1:34, 18:36]
- Sub-agent spawning and thread control via the "T3 code MCP". [agents-sucked-at-ui-until-today @ 26:22]
- Tool-search on vs off materially changes tool-description token weight in Claude Code and T3 Code. [agents-sucked-at-ui-until-today @ 29:35]
- Antigravity is where Gemini is reached from the council. [agents-sucked-at-ui-until-today @ 7:14, 9:43]

### Cost and usage
- Total: "roughly 400 or so dollars across everything", about "$273" for the council/UI loop, "17.6 hours of parallel agent run time." One refinement run cost "$152." [agents-sucked-at-ui-until-today @ 21:39-22:38]
- Subscription arithmetic: "your sub's only 200 bucks, your sub can do $12,000 of usage in a month." [agents-sucked-at-ui-until-today @ 22:25]
- Runs on multiple accounts (six active subs). Hit Muse and Codex limits mid-run. [agents-sucked-at-ui-until-today @ 22:03]
- Suggests a minimal version: "run this loop... just with Opus and Soul if you have a Claude code sub and a Codex sub." [agents-sucked-at-ui-until-today @ 22:38]

### Disagreements / reversals
- Gemini: "bad and slow" here (Nov 3) vs addicted to Neon by Dec 9 (V-NEON). Different model tier (Argon vs Neon), but a large swing in 5 weeks. (interp)
- "I do still mostly believe that" (the slash-goal prefix burns tokens) vs using /goal as the driver of this entire run. [agents-sucked-at-ui-until-today @ 5:19]

## V-REVIEW: "How Claude Fixes It's Own Code" (how-claude-fixes-its-own-code.md, uploaded 2026-11-06, ~42 min)

Format: Theo reads and annotates an Anthropic blog post (Addy and others) on how the Claude Code team reviews PRs. Browserbase sponsor [1:41-3:05] skipped. His annotations are what matter.

### Model selection (as of 2026-11-06)
- Opus 5.5 caused the biggest quality jump: "our revert rate has dropped much more than 40% since Opus 5.5 dropped." [how-claude-fixes-its-own-code @ 4:22]
- Gemini was banned from landing code: "We also had another big drop when I banned all Gemini models from landing code." [how-claude-fixes-its-own-code @ 4:22]. (Reversed by Dec 9: see V-NEON.)
- Authorship mix on T3 Code: "Just Claude is probably over 90% of our code, and the rest is Codex." No hand edits "in at least 3 months." [how-claude-fixes-its-own-code @ 3:36]
- Review capability: "most agents are now better at code review than most humans and if they're not better in your code base, that's because your code base sucks." [how-claude-fixes-its-own-code @ 6:54]
- Multi-family review beats single-vendor review: "my Council skill, where I have my code get reviewed by three different models from three different families." [how-claude-fixes-its-own-code @ 20:10]. He says the multi-model angle is "an aspect they'll never talk about." [how-claude-fixes-its-own-code @ 20:10]

### Orchestration
- Review is continuous, not a gate: "reviews are running constantly, more like a spell check while you write." [how-claude-fixes-its-own-code @ 7:55]
- His rule: all PRs are agent-reviewed first: "That shouldn't be most, that should be all... you are wasting the time of your team." [how-claude-fixes-its-own-code @ 8:10]
- Agents babysit PRs: "My agent's babysitting the PR. My agent is deciding if your feedback is good or not." He wants review bots to stop emitting copy-paste fix prompts. [how-claude-fixes-its-own-code @ 21:12]
- Anthropic's layering: verify locally, fresh-context sub-agent review, required CI, parallel bug-hunting agents with verifier voting, separate security review, risk-tiered human approval, merge queue, flag, gradual release. [how-claude-fixes-its-own-code @ 12:35, 14:13]
- Verification stack he adds: each T3 Code thread can spin up its own window/Electron dev server and record a video of the change; dev-mode "fake model selections" with pre-baked events let agents run end-to-end tests "without ever having to actually burn tokens." [how-claude-fixes-its-own-code @ 11:35]
- Give the agent a way to check itself: "I think a lot of the people who are struggling... haven't given the agent any way to check if what it did work or not." [how-claude-fixes-its-own-code @ 16:03]. Boris estimate: verification makes results "two to three times better." [how-claude-fixes-its-own-code @ 16:29]
- Failure: layered review bloats diffs: "a PR that should have been like 50 lines of code get bloated to be 800 to 2,000" because the agent addressed every piece of feedback from every layer. [how-claude-fixes-its-own-code @ 14:44]
- Failure: runaway review loops: his council review of a prototype ran "4 days... 80,000 lines of code" before he stepped in. "I'm realizing I need to add short circuits to my skills." [how-claude-fixes-its-own-code @ 27:54]
- Anthropic data: one CLI PR had "more than 50 rounds of review and fixes overnight"; ~60% of re-flagged issues were old code; remedy: round cap (after 3 rounds ask author to reconsider approach), diff-only re-review, no repeat findings. [how-claude-fixes-its-own-code @ 28:33-29:42]
- His convergence fix: reviewers give 1-10 score and he sets a bar: "a PR might have 18 comments but still be a nine out of 10." Applied to his "Solo" loop (transcript spelling), not yet to Council. [how-claude-fixes-its-own-code @ 29:05-29:42]
- Counter-view from a Graphite/Cursor person he relays: "Agent should be able to be trusted enough to make a boolean decision... can I ignore this comment or not?" [how-claude-fixes-its-own-code @ 30:33]. He says he will keep experimenting. [how-claude-fixes-its-own-code @ 30:54]
- Throughput: he has PRs go "eight plus of these rounds in an hour or two, and then bother me when it's ready." [how-claude-fixes-its-own-code @ 22:02]. T3 Code receives up to 800 PRs/day with a three-person team; one teammate lands ~400 PRs/day. [how-claude-fixes-its-own-code @ 0:33, 25:22]
- Human role: "Direction, taste, and scope... reviewing risky code like billing, auto updater, and CI workflows... Reviewing architecture." [how-claude-fixes-its-own-code @ 30:54]
- Understanding the codebase without line-by-line review: ask the agent for an explainer of exactly the slice you're about to change; paste a PR and ask "What is changing, why is it changing, and where is the risk?" [how-claude-fixes-its-own-code @ 33:24-33:57]
- Roughly half his PRs get closed; closing is cheap. "Since the code is fast to write, closing the PR doesn't feel like a loss." [how-claude-fixes-its-own-code @ 35:17]

### Skills / AGENTS.md / context (strongest content in this video)
- Fix-at-the-source hierarchy (Lauren's guidance, endorsed): codebase first, static analysis second, instruction files last: "The top spot is the code base... Then, static analysis... then you bring in pros. That's when you start touching Claude MDs, Review MDs, Agent MDs." [how-claude-fixes-its-own-code @ 17:42-17:55]
- Explicitly rejects Anthropic's "put the fix in a Claude MD, a skill, or a new check": "You should try to fix the code first... If you can't fix it there, then you might maybe add a skill or a Claude MD." [how-claude-fixes-its-own-code @ 39:21]
- Analogy: "I don't want to just keep giving the model more instructions before it goes in the door." [how-claude-fixes-its-own-code @ 41:11]
- AGENTS.md maintenance data: changes about once a day, previously once per ~5 days; "One month of change is still fits on one page" (transcript wording). Changed because the repo changed (switch off TS-Rust), not because of a small annoyance. [how-claude-fixes-its-own-code @ 39:51-40:45]
- Anthropic's review.md: short, written by code owners, "say what failure looks like in that repo. For example, in the docs it could say it lies, for config it says it misroutes." [how-claude-fixes-its-own-code @ 16:50] He sees it as not the right starting point. [how-claude-fixes-its-own-code @ 17:27]
- Council skill: three reviewers, family diversity, runs on his subscriptions, "runs on a real computer, so it can spin up the code and check." [how-claude-fixes-its-own-code @ 20:10]
- PR skill/template should include "how to test, what the risk is, and how to undo this change." [how-claude-fixes-its-own-code @ 36:56]
- His landing skill: code and security review are folded into his main landing skill, "and the agent decides what to pull in and not pull in." [how-claude-fixes-its-own-code @ 36:26]
- Bot identity skill: comments carry a callout like "I'm Opus 55 via Claude code and T3 code leaving this comment on Theo's behalf"; he wants separate approval checks for bot vs human. [how-claude-fixes-its-own-code @ 24:36]
- Under consideration: PR blurb scoring "how impactful... how many users are impacted... how risky." [how-claude-fixes-its-own-code @ 13:36]
- Incidents become evals: "Anything you cannot measure, you cannot fix at this point cuz AI is so good at fixing things when you give it the tools to climb against." [how-claude-fixes-its-own-code @ 38:24]. Points to his "hill climb video" for setup. [how-claude-fixes-its-own-code @ 38:24]
- Review-noise metrics: classify each comment by whether author fixed, rejected, or said intentional; run reviewer on known-clean PRs. [how-claude-fixes-its-own-code @ 26:53]

### Harness
- T3 Code is his preferred environment; Claude Code team no longer uses Git and GitHub because they "slow them down too much" (his paraphrase of Anthropic). [how-claude-fixes-its-own-code @ 0:00]
- Anthropic's own product (Claude Code Review): "way, way, way too expensive for most real-world cases." He suggests cheaper reviewers or local multi-model subsidized by subs. [how-claude-fixes-its-own-code @ 19:25]
- "/code-review runs a lighter version locally" and "/security review" are noted as the in-harness variants. [how-claude-fixes-its-own-code @ 19:25, 22:57]

### Cost and usage
- "I've burned so many tokens with accidental forever reviews." Cap rounds. [how-claude-fixes-its-own-code @ 37:49]
- Subsidized-by-subscription multi-model review is the cost play. [how-claude-fixes-its-own-code @ 20:10]

### Disagreements / reversals
- vs Nov 6 ban: Gemini banned (here) -> Neon over half of merged PRs by Dec 9. [how-claude-fixes-its-own-code @ 4:22]
- vs Anthropic: instruction files last, not first. [how-claude-fixes-its-own-code @ 39:21]
- Scoring bar vs boolean ignore/accept: unresolved; he wants to test both. [how-claude-fixes-its-own-code @ 30:54]

## V-FABLE52: "Nobody Is Competing With Anthropic" (nobody-is-competing-with-anthropic.md, uploaded 2026-11-10, ~48 min)

Release-day (Fable/Mythos 5.2) review filmed after ~14 hours of testing, 1-2am. Blacksmith sponsor [1:50-3:14] skipped. Benchmark/science/physics recitations [7:55-17:03] are news; only items relevant to coding/orchestration are extracted. Transcript spellings "Soul", "Tyra/Tara", "Astro" are speech-to-text variants (Sol, Terra, Astra); (interp).

### Model selection (as of 2026-11-10)
- Opus 5.5 is the default workhorse: "Opus 5.5 is just a workhorse. It does exactly what it is told to do, whereas Fable tries a little too hard to be clever." [nobody-is-competing-with-anthropic @ 45:25]
- Fable 5.2 vs Opus 5.5 relationship: "Is Fable 5.2 the greatest model of all time? Yes, but I would argue so is Opus 5.5." [nobody-is-competing-with-anthropic @ 45:25]
- Anthropic's own routing: start with Opus 5.5 as "strongest daily driver"; go up to Fable/Mythos or down to Sonnet/Haiku; Fable can act as advisor or orchestrator. Theo: "I agree beyond hard about that" (re: Opus as daily driver); disagrees with parts of the rest. [nobody-is-competing-with-anthropic @ 6:49-7:38]
- Best combination: "I feel like a combination of Opus and Fable is the way to go." [nobody-is-competing-with-anthropic @ 43:58]
- Fable's character: "the wise owl problem where it's trying to be clever a lot"; "the smart person on the team that occasionally will not understand the full situation." [nobody-is-competing-with-anthropic @ 10:12]
- Fable is not more autonomous: "This model is much more capable, but it does not have much more autonomy." Needs hand-holding: "it will make a decision that's not super important and then spiral down it." [nobody-is-competing-with-anthropic @ 38:32, 33:24]
- Do NOT use Max effort for code: "Fable 52 Max will score worse on most coding tasks consistently and you should not use it as a developer." Prefer xhigh/high. [nobody-is-competing-with-anthropic @ 12:04]
- Fable as reviewer: "if Fable thinks a PR is good to go, it'd be surprising if it isn't." It lets nitpicks slide, unlike other models. But slow: "120 minutes or so of runtime in order to review eight PRs" vs 20-30 min for GPT models. [nobody-is-competing-with-anthropic @ 20:59-21:26]
- Fable verifies and pushes back well when given sources: "You give it the sources for the data, it can usually disprove itself, but it's not scared to push back." Also caught an Opus+Muse recommendation as wrong. [nobody-is-competing-with-anthropic @ 37:16]
- Fable still makes basic mistakes: dashboard "safe mode" leaked the email in the safe-mode banner. "You still got to audit your outputs." [nobody-is-competing-with-anthropic @ 38:25-38:32]
- Codebase analysis bench: GPT-6.1 Sol was cheapest and cleanest on TS-Rust: "38 claims, none of which were false. Did it in 29 minutes for $4.19." "61 Soul is a workhorse for analysis type stuff." Fable 5.2: 4 wrong of 61 claims at ~$23. [nobody-is-competing-with-anthropic @ 20:15-20:38]
- On T3 Code analysis: Opus first, Terra second ("insanely cheap"), Fable third with "six false claims out of the 83." [nobody-is-competing-with-anthropic @ 20:47-20:54]
- Terra (small OpenAI model) is not good at diagnosis: "Tara is a small, crappy model." A Fable answer was simple and right after Terra spun out slop six times. [nobody-is-competing-with-anthropic @ 36:19]
- Fable for prose and talking to models: "It also seems better at writing prose in general and talking to models." Used it to overhaul skill copy. [nobody-is-competing-with-anthropic @ 34:25]
- Fable for visuals: looks better in game graphics and long-run coherence, but Opus made the more fun game. [nobody-is-competing-with-anthropic @ 45:12-45:25]
- Fable weak on data analysis: "they also make jumps sometimes that don't make real sense, and they forget to check timelines outside of the data set." [nobody-is-competing-with-anthropic @ 17:03]
- Market share: Opus 5.5 hit "63% or more" of T3 Code turns, then "78% range"; before it, Codex led ~50-70%. [nobody-is-competing-with-anthropic @ 18:04-19:28]
- Why enterprise took Opus 5.5: "Opus was the first like god-tier model that behaves well that a lot of enterprises could use with their existing policies without losing ZDR." [nobody-is-competing-with-anthropic @ 18:04]
- Fable 5.2 is likely smaller (speed 106 TPS vs Opus 112, 30% faster than 5.1, cheaper): "This model is without question smaller than Fable 51 almost certainly." (his speculation). [nobody-is-competing-with-anthropic @ 28:37]
- Why 5.2, not 5.5: "Fable 5.2 just dropped, and it is not the model I'll be using for everything." Earlier Opus 4.5 and 5.5 each became his everything-model. [nobody-is-competing-with-anthropic @ 45:58]
- Vendor benchmarks vs his own evals disagree: "Fable 5 2 is actually underperforming Opus and Sonnet and massively outperforming OpenAI models in this particular eval set." [nobody-is-competing-with-anthropic @ 9:37]

### Orchestration
- He runs council review for most models but not here: "this model almost needs it a bit more than Opus did" (re: council-style review he did not run on Fable that day). [nobody-is-competing-with-anthropic @ 33:24]
- Model-pair division of labor: "I was working MCP stuff with a combination of Muse Wonderful and Opus 55"; the pair converged on a bad recommendation after "hours"; a third model (Fable) broke the tie by checking history. [nobody-is-competing-with-anthropic @ 36:24-37:16] (interp: a fresh third reviewer with access to real data is the fix for two models agreeing in a loop.)
- Use history as ground truth: "I told it to go look through my history and it was able to prove itself wrong." [nobody-is-competing-with-anthropic @ 37:16]
- Failure mode flagged for the coming weeks: "models getting stuck on things is going to be a very important topic." [nobody-is-competing-with-anthropic @ 21:58]
- Failure: model forgot to produce the requested architecture diagram and he had to ask again. [nobody-is-competing-with-anthropic @ 40:53-41:19] (interp: explicit deliverables in the prompt matter.)

### Skills / AGENTS.md / context
- Design skill gates UI quality: "this model really needs the design skill or you're going to end up with fable slop... It's crazy how a little bit of markdown can help." Without it: "Tailwind template slop." [nobody-is-competing-with-anthropic @ 32:27-32:44]
- AGENTS.md fix from asking the model: asked why it adds "eyebrow texts and like subheadings"; "It told me what to do, so I made some changes to my agent MD." [nobody-is-competing-with-anthropic @ 33:24-34:25] (interp: ask the model why it does X, then encode its own explanation.)
- He maintains "P stack" (his skills repo; later called T-Stack in V-UI) and says he needs to maintain it more. [nobody-is-competing-with-anthropic @ 34:25]
- Specific correction pattern: give the actual source (prior diagram, current architecture) as "source of truth" in the prompt. [nobody-is-competing-with-anthropic @ 40:56]

### Harness
- Claude Code bug on release day: keystrokes doubled after perf hacks: "I chose to use Claude Code as the tool to spin up Fish Log... It is currently doubling every key press." [nobody-is-competing-with-anthropic @ 41:50-42:07]
- He claims he uses other harnesses to harvest ideas for T3 Code: "I've been using all of the others recently so that I can find the good features." [nobody-is-competing-with-anthropic @ 42:07]
- Plug: "I heard there's some YouTuber that slopped together something" (T3 Code) for routing across models. [nobody-is-competing-with-anthropic @ 6:49]
- ZDR matters: Fable 5.2 "still has ZDR off when you use it with enterprise things." [nobody-is-competing-with-anthropic @ 17:03]

### Cost and usage
- Pricing: Fable 5.2 "$8 per million input tokens and $40 per million out"; fast mode "pay twice as much money in order to get it 2.5 times faster." [nobody-is-competing-with-anthropic @ 5:29-5:52]
- Sub arithmetic: $200 plan with Opus-only yields "$14,662" API-equivalent a month, "73 times" the price. Fable-only drops to ~15x. [nobody-is-competing-with-anthropic @ 26:25-30:13]
- Fable has its own weekly limit that consumes the shared one: "Every two points you burn in the Fable 5 limit counts as one point in the regular limit." Plan: use Fable first, then Opus for the other half. [nobody-is-competing-with-anthropic @ 23:40, 29:34]
- Practical split: "$3,000 of Fable 52 for the first chunk... about 7 grand or so of Opus 55." [nobody-is-competing-with-anthropic @ 29:48]
- Resets: Claude resets keep your timer (vs Codex resets reset it to 7 days); account-age-based resets of 1-3 granted at launch. [nobody-is-competing-with-anthropic @ 24:27-25:56]
- Multi-account setup: "I used to have all six of these accounts get to the point where I had no limit left in my Fable." [nobody-is-competing-with-anthropic @ 23:40]
- Review time is a cost too: "Yeah, too much time for not quite enough of a win here." (120 min for 8 PRs vs 20-30 min on GPT models). [nobody-is-competing-with-anthropic @ 20:59]

### Disagreements / reversals
- Earlier (Fable 5/5.1 era) he used Fable almost exclusively and burned Opus 5 limits unused ("Opus 5 was garbage"); Opus 5.5 reversed that. [nobody-is-competing-with-anthropic @ 24:07, 30:17]
- He disagrees with Anthropic's guidance for when to use Fable. [nobody-is-competing-with-anthropic @ 7:24]
- Vs V-REVIEW: Gemini banned for landing code (Nov 6) -- here Gemini 4 Carbon leads business workflows; "Gemini 4 Carbon, which was the highest before" on AA index. [nobody-is-competing-with-anthropic @ 0:36]

## V-NEONLAUNCH: "Where was Google hiding this?" (where-was-google-hiding-this.md, uploaded 2026-11-20, ~32 min)

Gemini 4 Neon launch-reaction video (first Neon video). WorkOS sponsor [1:41-3:01] skipped. Benchmark recitations [4:10-6:59] are news.

### Model selection (as of 2026-11-20)
- Headline reversal: "This might be my favorite model right now." Claims it is the first real Opus 5.5 competitor: "This is the first real Opus 5.5 competitor." [where-was-google-hiding-this @ 0:40]
- Price: "$3 per million in and $15 per mil out... meaningfully cheaper than Opus"; cache hit "15 cents per mil" but Google's hit rates "still not as good." [where-was-google-hiding-this @ 4:47]
- His new axis, coherence not capability: "the new frontier is not the capability frontier. The new frontier is coherency." Coherent = readable, stays on task, understands him, completes work, collaborative. [where-was-google-hiding-this @ 31:11, 15:46]
- Prefers models that push far in one direction without trading the other: "I like when models push far out in one of these directions without compromising too much on the other." [where-was-google-hiding-this @ 15:46]
- Neon's formula: "Combine the best of Astra, the best of Muse, and what you get is Gemini 4 Neon." [where-was-google-hiding-this @ 31:24]
- Neon vs Astra on a long optimization goal (TS-Rust): Astra 7+ days made the binary "46% smaller and 56% slower"; then 4 more days no landed change; Opus later got ~20% faster; Neon "10 hours later... 5.95 x smaller... up to 20 times faster in warm start environments." [where-was-google-hiding-this @ 18:11-19:29]
- Cost framing of that task: "zero of the other models... were able to make this type of speed improvement over a 10 plus day window burning hundreds of thousands of dollars in tokens." [where-was-google-hiding-this @ 19:52]
- Astra is bad for diagnosis and long goals: "Astra will slop for days things that have nothing to do with disk speed." "I think Astro's garbage model and I will defend that forever." [where-was-google-hiding-this @ 7:10, 9:18]
- Neon beat prior models on the disk-speed diagnosis he had been using as a 3-week test: found the VM was "formatted for a spinning hard drive." [where-was-google-hiding-this @ 8:11]
- Writing quality: "not only does it look good, it also reads too well to feel like an LLM." It followed "ignore the style guidelines from the skill" which "basically every single model" ignores. [where-was-google-hiding-this @ 22:07-22:31]
- Weaknesses: hallucination in analysis: "of its 72 claims in the TS Rust architecture analysis, 10 of them were wrong." Yet "it is verifying its claims when it needs to actually implement." [where-was-google-hiding-this @ 23:29]. Code-review bench: "21 valid claims and five plausible... Not a single wrong one." [where-was-google-hiding-this @ 24:31]
- Weak at 3D: "This feels like a 56 Soul to 6 Astra era." (interp: 5.6 Sol to 6 Astra era.) [where-was-google-hiding-this @ 25:50]
- Agentic competence: set up Antigravity on a remote Windows PC, added it to T3 Code, verified it, found the right thread and messaged it, unattended, "the exact type of task I never would have trusted a Gemini model with before." [where-was-google-hiding-this @ 12:09]
- Self-debugging: when HTML render output was hidden by a T3 Code adapter bug, it rendered and screenshotted itself, reported the cause, then filed a PR via MCP. "It did all of the right things and none of the wrong ones." [where-was-google-hiding-this @ 13:54]
- Medium-size surprise: "I find Gemini 4 Neon to be more coherent than any Anthropic model, comically more coherent than any OpenAI model." (opinion at day 2). [where-was-google-hiding-this @ 16:34]
- Real-world over benchmarks: "My own benchmarks don't even mean anything to me anymore because every model is smart enough for the most part. It's coherency is a problem." [where-was-google-hiding-this @ 5:48]
- Cross-model adoption of its plan: Astra, shown Neon's design for a Lakebed source-control plan, said: "I'd take neon's single request design and bounded history", i.e. cross-model design review worked. [where-was-google-hiding-this @ 10:51]
- Origin theory (partly sourced from DeepMind friends): engineers begged to rush the release; Google undersold it as a "medium-sized model." [where-was-google-hiding-this @ 27:54, 28:54]

### Orchestration
- Rapid model swap mid-thread: swap the thread to Neon after an Astra+Fable plan stalls. [where-was-google-hiding-this @ 10:51]
- Add to council with the jester removed: "instantly added it to my council skill and specifically removed all references to the jester because Gemini is no longer a joke to me." [where-was-google-hiding-this @ 15:11]
- Use the harness's native swarm: told Neon "it can use the built-in anti-gravity swarm feature. It's like their workflow thing." [where-was-google-hiding-this @ 18:22]
- /goal-style long loop on one-line goal: "I sent Astra down this path for seven plus days with a very simple slash goal." [where-was-google-hiding-this @ 17:54] (interp: simple goals with no measurable intermediate gate drift; compare V-NEON measurement-first approach.)
- Steering mid-run: sent a steer message to notify another thread; Neon later sent that message itself. [where-was-google-hiding-this @ 11:15-12:09]
- Reverse prompt / "working backwards" planning: "writing a fake press release" (Amazon practice) as plan format; Neon is the first to execute it. [where-was-google-hiding-this @ 20:19]

### Skills / AGENTS.md / context
- Named skills of his seen here: "full stop" and "council": "my skills of full stop council nine, stopped, no background tasks" (garbled); Neon in Antigravity failed to invoke the skills from prompt text. [where-was-google-hiding-this @ 14:30]. Interpretation: "full stop" is a skill that tells the agent to end/finish with no background tasks (interp from the garbled reading; not fully clear).
- "Post plan" is a service plus an HTML skill: "Host on Post plan, which is my service for these files as well as an HTML skill that I have... formatting guidelines." [where-was-google-hiding-this @ 21:52]
- Skills' style sections override user intent: "most models will steer towards this black and white minimal style because that's what the scale mentions in it, even if I try to steer away." [where-was-google-hiding-this @ 22:07]. (interp: write defaults in skills as "defaults, overridable"; keep style out of the workflow skill.)
- Almost no AGENTS.md tuning needed for Neon: "I haven't done anything to the Claude or Agent MD for anti-gravity at all." "I've never cared so little to tune a model through the global files." [where-was-google-hiding-this @ 9:49-10:24]. Model still em-dashes a bit. [where-was-google-hiding-this @ 9:49]

### Harness
- Antigravity app and CLI both criticized: "the anti-gravity app is still kind of garbage and the CLI is fine-ish" (CLI also slow and leaks your email). [where-was-google-hiding-this @ 30:23]
- He uses Neon exclusively through T3 Code's Antigravity provider: "I exclusively use it in T3 code"; recommends the nightly. [where-was-google-hiding-this @ 30:23]
- Google acted on his speed critique: "They have since cut the time to first token by over 50%." [where-was-google-hiding-this @ 7:10]
- Computer use: "neck and neck, if not better" than OpenAI per friends; his own experience minimal. [where-was-google-hiding-this @ 6:32]

### Cost and usage
- Gemini plan subsidy: "generously subsidized in their Gemini subscription plans." [where-was-google-hiding-this @ 0:40]
- Sol/Luna safety numbers (GraySwan) etc. are news.
- Neon drops token burn vs Astra on long tasks by finishing sooner (see TS-Rust timing). [where-was-google-hiding-this @ 19:52]

### Disagreements / reversals
- Gemini: prior "Carbon was garbage" and he defended Argon/Carbon as bad; now "I would never ever pick Astra over Gemini 4 Neon." [where-was-google-hiding-this @ 1:41]
- Compare V-UI (Nov 3): Gemini 4 Argon is still "the jester." Reversal within 17 days.
- Astra: He earlier called it a good model in places and now flatly says garbage; in V-FABLE52 (Nov 10) he already said Astra and Sol give "more cohesive understanding of the code base." Mixed. (interp)

## V-OPEN: "If you like Open Models, I'm sorry" (if-you-like-open-models-im-sorry.md, uploaded 2026-11-22, ~40 min)

Mostly an opinion/analysis essay on why open-weight models will fall behind (compute, distillation, recursive self-improvement). Blacksmith sponsor [3:04-4:52] skipped. Directly relevant to a local-Qwen setup: the argument is that local/open models are not viable for real agentic work. Treat his usage data as T3 Code-only (a biased sample, his own caveat applies). The METR/Anthropic RSI segment [30:24-34:35] is news/speculation.

### Model selection (as of 2026-11-22)
- Thesis: "I have fully stopped betting on good open weight models because I do not think we will get them to the level that we need today." [if-you-like-open-models-im-sorry @ 2:03]
- Concrete bar for real work: "the ability for a model to stay coherent with really long chaotic tasks and manage sub agents and breaking up work well." Open models lack it. [if-you-like-open-models-im-sorry @ 7:55]
- Timeline of that capability: Fable 5 (June 2026) first to do it well; Opus 5.5 "unbelievably better"; GPT-6 Astra "pretty good"; "Kimi K 3 1 Pro cannot." [if-you-like-open-models-im-sorry @ 8:44]
- On open-vs-Fable parity: "Anyone who says we have open weight models that are as good for real world edge work as Fable right now is delusional." [if-you-like-open-models-im-sorry @ 8:44]
- Intelligence is multi-dimensional: open models do well on benchmarked dimensions but not on "intangibles that are so far missing from every open weight model." [if-you-like-open-models-im-sorry @ 9:45-10:05]
- Credit where due: "it could stay coherent on task and it would do what I told it to" (about GLM 5.3 Flash). [if-you-like-open-models-im-sorry @ 10:05]
- Usage data (T3 Code): "Percent of turns 0.5%"; tokens 0.7%; installs that tried an open model at least once "now it's down to 6" (from 16%, percent of installs). [if-you-like-open-models-im-sorry @ 12:23]
- Open Router volume misleads: "The reason people use Open Router for open weight models is because they're using the free tiers." [if-you-like-open-models-im-sorry @ 14:12]
- Benchmark contamination: Max Bench perturbed 89 public Deep SWE tasks; "The only model that did not have its score go down was Opus 5.5." Open and Gemini 3.8 Flash dropped 10-30 points, DeepSeek-V4 Flash "got half of its score cut off." [if-you-like-open-models-im-sorry @ 14:44-16:26]
- His own benchmark leak story: public Skate Bench: an open model "had a perfect score for the old ones and a zero for the new ones." Lesson: "This is why you can't open source benches." [if-you-like-open-models-im-sorry @ 16:26]
- DeepSeek-V4.1 Flash tied Opus 5.5 on benchmarks but "You are [ __ ] lied to. It's actually about as good as GLM-53." [if-you-like-open-models-im-sorry @ 18:01]
- Open models feel derivative: "everything that isn't OpenAI or Anthropic feels like shitty Claude... Now they're going to start feeling like dumb GPT models." (distillation shift). [if-you-like-open-models-im-sorry @ 29:36]
- Model-ranking opinions in passing: "I don't think Opus 5 is a very good model"; "I love Muse Wonderful... I think Astra's smarter." [if-you-like-open-models-im-sorry @ 6:48, 11:28]
- Reasoning traces: Opus traces "so bad that I am convinced they are doing them intentionally." [if-you-like-open-models-im-sorry @ 25:04]
- Tool-use style shift (relevant to how to write skills): "Opus 55 and Fable 52 use the tool for reading and editing files less than 1% of the time" and instead write and execute scripts. [if-you-like-open-models-im-sorry @ 23:14]. Models bundle "18 tool calls into one Python script." [if-you-like-open-models-im-sorry @ 24:15] (interp: skills for frontier models can lean on write-a-script instead of enumerating tool steps; a weak local model likely won't.)
- Prediction he hopes is wrong: "I think the open-weight models are not going to be able to compete much going forward." [if-you-like-open-models-im-sorry @ 37:07]

### Orchestration
- Little direct orchestration. The relevant bar is sub-agent management: "manage sub agents and breaking up work well" is the line open models don't cross. [if-you-like-open-models-im-sorry @ 7:55]
- Sponsor aside: his /goal workflow was bottlenecked by CI/CPU; after removing it "my slash goal workflow run that was only doing two or three things in parallel bump up to 15 plus." [if-you-like-open-models-im-sorry @ 4:10] (interp: parallelism is capped by compute, not just prompting.)
- OpenAI encrypts sub-agent prompts: "when an OpenAI model sends a prompt to a sub agent that is also OpenAI, it doesn't send plain text. It sends an encrypted blob." [if-you-like-open-models-im-sorry @ 29:52] (interp: Codex sub-agent prompts are not inspectable; matters for debugging a Codex-hosted plugin.)

### Skills / AGENTS.md / context
- Nothing explicit. He built a data/eval habit: "someone who has logged every single request they've made to every single model for the better part of like eight months." [if-you-like-open-models-im-sorry @ 25:04]

### Harness
- Open Code and Open Router named as the two main routes to open-weight models; T3 Code "do more tokens a day than Open Router." [if-you-like-open-models-im-sorry @ 13:52-14:12]
- Local-model community aside: "The local model community is a [ __ ] cesspit dumpster fire of stupidity and asholery." (Do not over-read; it is about discourse.) [if-you-like-open-models-im-sorry @ 6:07]
- Four DGX Spark claim mocked: "I can run this model on four DGX Sparks and it's just as good as Opus 55." [if-you-like-open-models-im-sorry @ 18:01]

### Cost and usage
- Cheap open models used mostly on free tiers. [if-you-like-open-models-im-sorry @ 14:12]
- Open-weight tokens are wasteful: tokens share 0.7% vs turns 0.5% "because they waste so many tokens." [if-you-like-open-models-im-sorry @ 12:23]
- DeepSeek V3-era memory: "hilariously cheaper and slightly faster" than Sonnet-class earlier. [if-you-like-open-models-im-sorry @ 1:01]

### Disagreements / reversals
- Versus V-TOKEN (Oct 27): there GLM-5.3 Flash is "genuinely really pleasant to work with" [the-hard-truth-about-token-spend @ 16:03]; here he says the benchmark gap is partly contamination and nobody uses them. He now treats cheap-open-model enthusiasm as benchmark-lied. [if-you-like-open-models-im-sorry @ 18:01] (interp: tension, not an outright reversal; he still credits GLM-5.3 Flash as a "level up in open weight.")
- Versus his V-TOKEN prediction that equivalent-tier intelligence becomes ~free: still compatible only if you accept lower-tier work.
- Admits a past wrong flatline prediction: "I have a whole ass embarrassing video from like two years ago where I very confidently said that AI is going to stop improving." [if-you-like-open-models-im-sorry @ 31:48]
- Distillation: he previously leaned against Anthropic's anti-distillation policy; now says "Anthropic mostly won." [if-you-like-open-models-im-sorry @ 25:04]

## V-AGY: "So about Antigravity..." (so-about-antigravity.md, uploaded 2026-12-01, ~17 min)

Mostly drama/policy (Google account-ban scare, Sundar/Logan replies, ToS update). CodeRabbit sponsor [1:41-2:56] skipped. No model-selection or skills content beyond a one-line Neon endorsement. The harness/subscription-policy items below are the usable bits.

### Model selection (as of 2026-12-01)
- One line only: "Gemini 4 Neon is unbelievable. Despite the fact that it is smaller and cheaper than carbon, which I did not like at all." [so-about-antigravity @ 0:00]

### Orchestration
- Nothing on planning/loops. Relevant structural point: nesting harnesses is now sanctioned: "your agents and harnesses can call other agents and harnesses, is officially blessed within the anti-gravity terms of service." [so-about-antigravity @ 13:38]
- Mixed fleet he lists: "Claude, Codex, anti-gravity, Cursor, now Grok build." [so-about-antigravity @ 13:38]

### Skills / AGENTS.md / context
- None.

### Harness (the main payload)
- Subscription-use rule: Google's $200 plan is heavily subsidized but only usable via Antigravity: "the only sub you can use in other harnesses officially is Codex." (Gemini sub requires Antigravity, like Claude Code subs.) [so-about-antigravity @ 4:58]
- Pi-specific risk: "Pi Anti-Gravity, which was a hack to get your Anti-Gravity account to work with Pi." Google cracked down on such third-party harness hacks in November. [so-about-antigravity @ 4:58]
- Why T3 Code is safe vs "pi-antigravity": T3 Code "is directly calling the anti-gravity binary the way that it is intended to," not "some type of fake shim that is passing auth." [so-about-antigravity @ 5:26]
- Google clarified policy (Nov 30): "including allowing developers to call the AGY harness from other harnesses... violations... will only impact your anti-gravity access." No broader account effect. [so-about-antigravity @ 11:59]
- Definition he insists on: "T3 Code is not a harness." (T3 Code is a UI layer over official harnesses). [so-about-antigravity @ 5:26]
- Google asked T3 Code to stop one undocumented API call (usage-limit display), so the Antigravity usage tab was removed pending a fix. [so-about-antigravity @ 10:49]
- Open Claw/Hermes agent using the Antigravity sub is requested but not yet allowed. [so-about-antigravity @ 14:57]
- Risk framing: "getting your Claude account banned isn't a big deal because you can just make a new one, getting your Google account banned can actually ruin your life." [so-about-antigravity @ 0:00] (interp: do not tie a primary Google identity to experimental harness integrations.)

### Cost and usage
- "$200 plans are still insanely subsidized." [so-about-antigravity @ 1:01]

### Disagreements / reversals
- Sept 2026 he warned that using Gemini subs outside Google's surfaces "can get your entire Google account banned"; Google employees disputed; by Dec 1 he says "I am very confident that this problem is mostly, if not entirely, fixed." [so-about-antigravity @ 2:56, 1:01]
- Earlier "none of the Google models were worth using and the subsidization wasn't good enough" -> now worth the fuss because of Neon. [so-about-antigravity @ 13:38]

## V-NEON: "I think I'm addicted to Neon" (i-think-im-addicted-to-neon.md, uploaded 2026-12-09, ~13 min)

Sponsor: CodeRabbit segment [1:18-2:41], skipped (security deep scans).

### Model selection (as of 2026-12-09)
- Neon (Gemini 4) is now his main code producer for T3 Code: "The majority of the code I'm merging into T3 code right now is coming from Neon." [i-think-im-addicted-to-neon @ 0:57]
- Merged-LOC scoreboard since Neon shipped: "written over 87,000 lines... Fable wrote 30k, Opus wrote 13k, and everything else is pretty much a wash." [i-think-im-addicted-to-neon @ 2:41]
- Neon's niche is performance/optimization: "more willing than like any model I've used to just go after performance problems nonstop for hours, if not days at a time." [i-think-im-addicted-to-neon @ 3:21]
- Concrete win 1: wire-bytes reduction, 16 PRs, "69.1% total wire bytes compared to before" in 3 hours. [i-think-im-addicted-to-neon @ 3:54]
- Concrete win 2 (mobile thread open time): Fable got ~20%, then 30% when told to be bolder; "I asked Gemini... ran for 12 hours... 86% performance improvement." [i-think-im-addicted-to-neon @ 11:17]
- Concrete win 3 (test-purge audit): "faster, more thoroughly, and used fewer tokens than Claude did." [i-think-im-addicted-to-neon @ 10:19]
- Why it works (his reading): it first built a measuring environment, then attacked everything over a threshold: "looked for anything that took more than 20 milliseconds and then fought to get it lower." [i-think-im-addicted-to-neon @ 11:17]
- Weaknesses: code quality below Anthropic's: "the code quality is not quite at the bar of what Anthropic offers right now." [i-think-im-addicted-to-neon @ 12:18]. Slow and cache-poor: "misses cache up to a hundred times more often than models from OpenAI and Anthropic." [i-think-im-addicted-to-neon @ 4:50]
- Writing style: reads clearly, unlike Claude or OpenAI: "It doesn't feel like Claude slop." [i-think-im-addicted-to-neon @ 4:50]
- Reversal vs earlier in 2026: used to dismiss Gemini ("felt pretty much useless" beyond some UI from Gemini 3 Pro) and defended that Argon/Carbon were not good. [i-think-im-addicted-to-neon @ 0:00]
- Bias disclosure: he did not test Anthropic on the perf work: "I don't trust them to do this type of performance shaving quite as well as Gemini 4 Neon does right now." [i-think-im-addicted-to-neon @ 7:50]

### Orchestration
- Long unattended loop with a numeric target and a greppable tag in PR titles so the whole batch can be closed in bulk: "aim for a 50% reduction... use NBR, which stands for neon byte reduction." [i-think-im-addicted-to-neon @ 3:54]
- Model self-organized: "created a bunch of workers to map across every single path... and then create a scoreboard." Success factors: "measuring real sockets first, parallelizing into clean vertical PRs, and making verifiers catch real bugs." [i-think-im-addicted-to-neon @ 5:57]
- Keep the long-loop thread clean; fork side questions (benches) into other threads: "once you put one other thing in the context, it is much more likely to stop early." [i-think-im-addicted-to-neon @ 6:46]
- Review in a separate thread feeds back into the main loop: "putting the review thread outside of this one to give it feedback in helps it stay on task longer." [i-think-im-addicted-to-neon @ 6:46]. Ran overnight (10pm to 5am+). [i-think-im-addicted-to-neon @ 6:46]
- Failure noted: still stops early / loses focus on interjections; he asks Google to fix this. [i-think-im-addicted-to-neon @ 7:50]
- Swarm for audits: "you swarm to continue the audit, get a good idea of where we're at now, and use history in the current diff." [i-think-im-addicted-to-neon @ 10:19]
- Model handoff mid-task when a vendor quota drains: started test purge on Fable, moved subagents to Opus, then finished on Neon. [i-think-im-addicted-to-neon @ 9:51]
- Post-hoc: ask the sloppy-but-fast model to split a 38k-line PR into mergeable PRs. [i-think-im-addicted-to-neon @ 11:17]
- "Reference implementation" trick: use Gemini's sloppy result as proof for other models: "you say it's not possible, here's proof it is. Do whatever they did, but make it cleaner." [i-think-im-addicted-to-neon @ 12:18]

### Skills / AGENTS.md / context
- Guidelines decay when many contributors land PRs: tests "started to erode again... I hadn't updated the guidelines enough." [i-think-im-addicted-to-neon @ 8:56]. Test purge was done twice (22,557 lines Oct 20; ~50k later; cumulative 423,992 deleted). [i-think-im-addicted-to-neon @ 9:15-9:27] (interp: AGENTS.md rules need an explicit no-low-value-tests line, plus a periodic purge.)
- Tagging language: "LLMs like language, so the easiest way is to add some text." [i-think-im-addicted-to-neon @ 3:54]

### Harness
- Suggests running Neon in "anti-gravity or T3 code of anti-gravity" (T3 Code with Antigravity provider). [i-think-im-addicted-to-neon @ 12:18]

### Cost and usage
- Fable limits burned fast on the swarm: "almost burned through all seven of my accounts limits in under a day." [i-think-im-addicted-to-neon @ 9:51]. He runs ~7 Claude accounts. (interp)
- Neon is cheap: "as cheap as Neon is, it does cost money still"; recommends a Gemini sub or paying tokens for perf work. [i-think-im-addicted-to-neon @ 1:06]
- DHH quote: $200/mo Gemini Ultra "worth at least a million dollars." [i-think-im-addicted-to-neon @ 0:29]

### Disagreements / reversals
- Gemini: previously dismissed -> now top contributor (see above). Also earlier videos (per his words here) had Fable doing perf; now says Fable plateaus at 20-30%.

## V-T3: "Everything I Hate About T3 Code" (everything-i-hate-about-t3-code.md, uploaded 2026-12-20, ~51 min)

Mostly product self-critique (voice input, Teams, computer use, mobile/Apple, GitHub rate limits, cloud sandboxes). Macroscope sponsor [1:34-3:20] skipped. App-store, GitHub-CDN and mobile segments [29:19-42:11] are product/drama; one line each, not extracted. Items below are the parts relevant to orchestration, skills, cost and harness policy.

### Model selection (as of 2026-12-20)
- Very little. Models he names in a group demo: "open up three threads using 62 Soul, Opus 55, and Gemini 4 Neon." (a "sol/opus/neon" trio). [everything-i-hate-about-t3-code @ 7:48]
- His 30-day spend line-up: "Neon, Astra, Fable, and Opus." [everything-i-hate-about-t3-code @ 18:58]
- Sponsor claim only: Macroscope reduced review cost "when 6.1 sold drop." [everything-i-hate-about-t3-code @ 2:35] (sponsor; low confidence)

### Orchestration (the useful part)
- Fleet scale: "around 20 different computers connected in my T3 code setup, and they can all work with each other." One agent can spawn threads on other machines (Mac for iOS, Windows, Linux). [everything-i-hate-about-t3-code @ 9:06]
- Captain/manager pattern and its failure: "I have one thread that is kind of the manager controlling all the other threads." The done-state then becomes "relatively unclear." [everything-i-hate-about-t3-code @ 9:35-10:06]
- Failure: parent thread's transcript gets scrambled: "the parent thread... the captain, so to speak, prioritizes the other threads just as highly as it prioritizes you." [everything-i-hate-about-t3-code @ 10:32]
- Workaround: separate "dashboard thread" for status while the captain orchestrates. [everything-i-hate-about-t3-code @ 10:53-11:18]
- Direction he wants: stop treating the agent trace as the UI: "I don't think a thread where you see every step that your agents take is the right solution here." A "hit up Theo" tool so agents message the human separately from the final turn message. [everything-i-hate-about-t3-code @ 12:04-12:30] (interp: for a pi/Qwen setup, a "notify user" tool beats burying questions in final output.)
- Encode flows into skills first: "what I'm doing is I'm trying to encode the flows that work into skills so that I could get a feeling for how they work." [everything-i-hate-about-t3-code @ 11:48]
- Swarm reference: points to a swarm video "where I show what is and isn't working for me right now" (not in this group). [everything-i-hate-about-t3-code @ 12:04]
- Sandboxes via SSH, not product: his agents stay on always-on machines and use skills/instructions to "shell out to a box and manage it" (Boat.dev VMs; he is an investor). "Turns out agents are pretty smart and they know how to use SSH in sandboxes." [everything-i-hate-about-t3-code @ 46:10-46:41]
- Scale of this: "I have 55 running right now across some of my crazier swarms... using 1.8 terabytes of RAM"; ~$1,600 on VMs. [everything-i-hate-about-t3-code @ 45:18]
- Recommended homelab setup: always-on cheap machine plus offload: "Have your threads use Boat or other sandboxes when they need them." A 2017 MacBook Pro with 8 GB runs "20 agents in parallel" (user report he quotes). [everything-i-hate-about-t3-code @ 46:54, 49:00]
- Throughput numbers: "almost 1,000 PRs open a day"; "merging between 150 and 400 pull requests a day"; close 4+ PRs per merge; 3,300 open. [everything-i-hate-about-t3-code @ 1:34, 37:19]
- GitHub API limits are the real bottleneck for agent triage: "We are more often starved by the GitHub rate limits than we are from our Claude and Codex accounts." A GitHub App raises it to 15,000 points/hour from 5,000. [everything-i-hate-about-t3-code @ 39:43]
- Contributing norm for agent-era OSS: "take people's problems, not their solutions", and short screenshots plus a three-sentence pitch rather than slop PRs. [everything-i-hate-about-t3-code @ 13:31-14:04]

### Skills / AGENTS.md / context
- Skills carry the sandbox runbook (how to SSH and manage Boat VMs) rather than product code. [everything-i-hate-about-t3-code @ 46:10]
- Mixed-settings pain: no central source of truth across machines means per-machine defaults, snooze options and feature flags drift: "my default model not being applied on the new machine." [everything-i-hate-about-t3-code @ 22:41] (interp: same problem for a plugin shipped to Claude Code, Codex and pi, a single canonical source with sync checks beats per-harness copies.)
- Reviewer agents as markdown files: sponsor's feature "agents as markdown files... which model and reasoning level it uses... how much money it's allowed to spend per run." [everything-i-hate-about-t3-code @ 1:34] (sponsor; skip unless useful as a pattern: per-agent model/effort/budget in frontmatter.)

### Harness
- T3 Code as a multi-harness UI: supports "Claude, Codex, Antigravity, Cursor, Grok" and a provider list including "Muse code, Claude code, Codex, Cursor, Grok build, Antigravity" updatable in one button. [everything-i-hate-about-t3-code @ 6:24, 34:36]
- ToS posture: "no recorded instance of somebody being banned for signing into Claude, Codex, Antigravity, Cursor, Grok" through T3 Code; pi/other forks that skirt the harness risk bans. [everything-i-hate-about-t3-code @ 6:24-7:31] (interp: relevant to pi: staying on official harness/auth paths.)
- One-sub-one-person rule: "One sub is one person." Shared threads require the sub owner to approve each guest message ("proposes", "send" not "accept"). [everything-i-hate-about-t3-code @ 16:45-18:12]
- Provisioning Claude/Codex auth in the cloud violates ToS; "setup token" cloning is called out as egregious by unnamed competitors. [everything-i-hate-about-t3-code @ 44:04-44:36]
- Computer use: "We don't have computer use built into T3 code still." Currently rely on Codex's computer-use MCP (hand to Claude), Claude's Chrome extension, a CLI-controllable browser (Ardia), and the Kua driver in progress. Skydive (OpenAI) cited as best. [everything-i-hate-about-t3-code @ 25:34-28:25]
- Voice: cloud-based dictation in Claude Code and Codex beats local; T3 Code's local one is weaker. [everything-i-hate-about-t3-code @ 4:05]
- GitHub dependency and Apple review latency as external limits (one line; drama/product). [everything-i-hate-about-t3-code @ 36:11, 32:30]
- Lessons for harness design: "Claude projects" he "spent a few days trying really hard to fall in love with" and didn't: "The whole thing's a bit of a show though." [everything-i-hate-about-t3-code @ 12:30-13:20]

### Cost and usage
- Subscription arbitrage, explicit: "I'm only paying like two to three grand a month for subscriptions and using that, I'm doing $200,000 of API usage." Over 30 days. [everything-i-hate-about-t3-code @ 19:08]
- Why teams features are blocked: shared/team threads would need API pricing; "we have to move off the subsidized pricing and off of the subscriptions." [everything-i-hate-about-t3-code @ 19:41]
- API prices called inflated: "The API prices are the [thing] that's actually inflated though... Eventually, they will collapse." [everything-i-hate-about-t3-code @ 20:06]
- Compute is the new cost: "you'd be surprised how expensive the VPS has to be to be decent"; buy a ~$700 used NUC rather than expect a $20 cloud solution. [everything-i-hate-about-t3-code @ 49:00]

### Disagreements / reversals
- Voice, computer use, sandboxes: all lines where he earlier minimized, now concedes "this is a thing I really should have driven." [everything-i-hate-about-t3-code @ 25:34]
- Contradiction with his own "orchestrator" enthusiasm: the captain-thread model he built "sucks... This is really bad." [everything-i-hate-about-t3-code @ 11:18]

## Cross-video takeaways (this group)

- Verification and hill-climbing beat prompt/skill piling. Theo's most repeated mechanism: give the agent a measurable score (tests, bytes, ms, eval pass rate, or a multi-model rubric) and let it loop; "turn it into a hell climb" (UI), and Neon's measure-first perf runs. Skills stay small; the loop and the eval do the work. [agents-sucked-at-ui-until-today @ 1:01; i-think-im-addicted-to-neon @ 11:17] (interp: zanshin-kit skills should ship with a way to check their own result.)
- Fix-at-the-source hierarchy for AGENTS.md: codebase/architecture first, linters/types second, instruction files and skills last; AGENTS.md changes only when the repo changes. This contradicts the common "add a rule each time the agent errs" habit. [how-claude-fixes-its-own-code @ 17:42, 39:21, 40:20]
- Cross-family council review (one strong model per provider, read-only, 1-10 scores per round, round counts) is his default review/vetting pattern, run on subscriptions rather than per-token. Known failure: runaway loops (4 days, 80k-line PR); he wants round caps and short circuits, and a score bar rather than comment count. [agents-sucked-at-ui-until-today @ 7:25; how-claude-fixes-its-own-code @ 27:54, 29:05]
- Model roles as of Nov-Dec 2026: Opus 5.5 = daily workhorse and still the tie-breaker; Fable 5.2 = clever, slow, strong reviewer/prose but needs hand-holding and never Max effort for code; GPT-6.1 Sol = cheap accurate analysis; Gemini 4 Neon = long-horizon performance/optimization loops and readable output (code quality below Anthropic); small OpenAI (Terra) not for diagnosis. His rankings flip in weeks (Gemini: banned Nov 6, jester Nov 3, top author Dec 9), so treat role maps as dated. [nobody-is-competing-with-anthropic @ 45:25; i-think-im-addicted-to-neon @ 2:41]
- New selection criterion: coherence over raw capability (readable, stays on task, understands you, long-run focus). This is the axis that open and local models lose on. [where-was-google-hiding-this @ 31:11; if-you-like-open-models-im-sorry @ 7:55]
- Open/local models are a weak bet for agentic work in his view: 0.5% of T3 turns, benchmark contamination (Max Bench), and sub-agent management as the missing capability. Only a small bright spot (GLM 5.3 Flash "does what I told it to"). Implication for a Qwen-on-pi setup (interp): scope it to narrow, well-specified tasks, keep verification external, and expect to hand off anything long-horizon or multi-agent to a hosted model. [if-you-like-open-models-im-sorry @ 12:23, 10:05]
- Cost is cache plus subscriptions: blended Opus cost ~41 cents/M tokens because cache reads dominate; subscriptions yield 70x+ API value ($200 plan about $14.6k/mo of Opus; he runs $200k API-equivalent on ~$2-3k of subs, across ~6-7 accounts). Practical rules: keep long-loop context clean, gate expensive models behind cheaper-model scores, avoid Max effort, cap rounds. [the-hard-truth-about-token-spend @ 6:05; nobody-is-competing-with-anthropic @ 26:25; everything-i-hate-about-t3-code @ 19:08]
- Long-loop hygiene: keep the main thread free of side questions (fork instead), put review in a separate thread, give the target as a number plus a greppable tag in PR titles so a bad batch is easy to close; models still stop early. [i-think-im-addicted-to-neon @ 6:46, 3:54]
- Harness/policy: official harness binaries and auth only (no shims like pi-antigravity, no auth cloning); Codex is the only sub officially usable in third-party harnesses; nesting harnesses is allowed for Antigravity as of Nov 30. Multi-machine setups need a single source of truth for settings; agents should have a "tell the human" channel separate from the trace. [so-about-antigravity @ 4:58, 11:59; everything-i-hate-about-t3-code @ 22:41, 12:30]
- Skills in his usage: small and plain (council, "full stop", HTML/Post plan skill, design skill), with style/defaults overridable; skills' hidden style defaults override user intent, and descriptions can be shrunk by 50-78% under an eval gate. [where-was-google-hiding-this @ 22:07; agents-sucked-at-ui-until-today @ 29:50] (Note: "sole loop"/"effortless"/"full send" are not explained in this group; "full stop" and "council" appear without definition beyond the quoted lines.)
