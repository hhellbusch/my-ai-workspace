# Group AD extraction: Theo (t3.gg) transcripts

Videos covered (upload date from video-index.txt): "My New Favorite Skill Is Effortless" (2026-12-17), "This Might Change Computers Forever" (2026-12-15), "holy sh*t, they're back" (2026-12-11), "If you have a Claude sub, watch this" (vndWIXZtD1A, 2026-12-24), "I think I figured it out" (2026-11-13), "Progress?" (2026-11-11), "Coding Isn't About Code Anymore" (2026-11-09), "T3 Code broke me" (2026-10-29).

Conventions: model names are as the transcript renders them (Opus 5.5, Fable 5.2, Astra / GPT-6.x, Neon, Soul, Terra, etc.). Quotes are verbatim from auto-captions, so odd spellings ("Tstack", "Omarchie", "EOI 5") are caption artifacts. "(interp)" marks my interpretation. Sections are in the order I read them; dates are in each heading.

---

## 1. My New Favorite Skill Is Effortless (2026-12-17) — file: my-new-favorite-skill-is-effortless.md

Sponsor segment (Code Rabbit Secure) at 1:09-2:59: skip. Rest is one extended skill walkthrough: `catchup`.

### What the skill is and why it exists
- Problem: he runs a huge number of threads and treats them as an inbox, so he forgets context. "I am constantly spinning up new threads whenever I notice anything wrong with any of my tools or I see something wrong in another thread." [my-new-favorite-skill-is-effortless.md @ 5:10]
- Scale: "I had about 2,900 threads settled." and "another 250 threads" in four days; later "200 plus threads a day". [my-new-favorite-skill-is-effortless.md @ 3:08, 3:21, 21:01]
- Stale threads are not just a reading problem; the world changes around them. "if you haven't touched this thread in 14 hours, maybe two to three days even, chances are if it has a PR, it's now out of date." [my-new-favorite-skill-is-effortless.md @ 6:36]
- Real cost he wants to avoid: iterating on something a teammate already fixed. "burning more effort of my own, that Julius already merged a fix for it." [my-new-favorite-skill-is-effortless.md @ 7:11]
- Origin rule for making a skill: "things that are slow to type that I type quite often probably should be turned into a skill." [my-new-favorite-skill-is-effortless.md @ 8:19] He had been hand-typing a long prompt asking for current state, why the thread exists, what changed since, an "explain like I'm five" summary, and what he should do next. [my-new-favorite-skill-is-effortless.md @ 7:11-8:19]

### How it is written (procedural detail from the transcript)
1. Description is a pure trigger, not documentation: "I use the description purely as a trigger." Text: "trigger this if the user says catch up or catch me up." [my-new-favorite-skill-is-effortless.md @ 8:33, 8:52]
2. Invocation is by natural language, not slash: manual slash triggers "break a bunch of other random" (caption truncated); "I want to be able to just list the skills to use and have the model smart enough to do it." [my-new-favorite-skill-is-effortless.md @ 8:33]
3. One-line purpose statement at the top: "Get the user back into flow on an old thread with minimal cognitive load or clear it out if the work is no longer needed." [my-new-favorite-skill-is-effortless.md @ 8:52]
4. An explicit authorization paragraph up front (the part he calls magical): "A catchup request authorizes closing the thread's own PR and issues, posting a teammate handoff comment, rebasing with force with lease, cleaning up task start related resources". Guardrail in same paragraph: "Never merge or close a teammate's PR". [my-new-favorite-skill-is-effortless.md @ 9:09] (interp: the skill pre-grants the destructive-ish permissions so the agent doesn't stop to ask; the guardrail is a single hard "never".)
5. Step 1, decide drop vs continue. Fetch origin, verify against live GitHub and the default branch, four questions: our PR already merged/closed; problem still exists on default branch ("wasn't fixed, removed or obsoleted by newer architecture"); a core teammate already further along; still significant enough to deserve attention. [my-new-favorite-skill-is-effortless.md @ 9:09-10:12]
6. Bias rule: "Drop should be chosen only when the evidence is clear. Choose continue when the work is still needed or when dropping is a borderline call." [my-new-favorite-skill-is-effortless.md @ 10:12]
7. Drop path: close PR and obsolete issues "all with a simple one-line reason"; if closing in favor of a teammate, comment on theirs linking the closed PR and say to tell us directly if theirs won't merge. Reason: teammate's agent may have started it with no intent to finish. [my-new-favorite-skill-is-effortless.md @ 10:41-11:22]
8. Cleanup on drop: stop dev servers, watchers, tunnels, preview processes, temp DBs and branches "strictly by the recorded handle ... Never by port, process name or pattern." Why: "even the smartest models will sometimes close the real T3 code instances when they're cleaning up the dev servers." Leave shared data and user-owned dirty files untouched and note them. [my-new-favorite-skill-is-effortless.md @ 11:22-11:48]
9. Settle as last tool call: "call T3 thread organize with as your last tool call when in T3 code, then post a brief receipt. On any failure, report the blocker and leave the thread unsettled." [my-new-favorite-skill-is-effortless.md @ 11:48]
10. Continue path: modernize the PR (rebase on freshly fetched default; with no PR, rebase the local branch, leave dirty edits). If the goal holds but implementation no longer fits, stop and propose "a small credible rewrite path". [my-new-favorite-skill-is-effortless.md @ 12:25]
11. Then the "explain like I'm five" output, thread left unsettled, "summarize in plain English so the user can scan it in 15 seconds. No commit logs or diff play by play." Fixed four-part format: (1) what this is, one sentence on the problem and why it still matters; (2) where it's at (PR/issue state, what's built, rebase status, live CI/review state); (3) what's left, bullets of real blockers; (4) next step, "one concrete action or single decision that it recommends first". [my-new-favorite-skill-is-effortless.md @ 13:12-13:37]
12. Verification inside continue path: it uses a separate "test T3 app skill" to verify changes still work after a rebase. [my-new-favorite-skill-is-effortless.md @ 19:06]

### When and how he uses it
- Fire and forget: "I don't sit here and watch what it does after I say catch up. It just goes into the void." [my-new-favorite-skill-is-effortless.md @ 17:52-18:04]
- Outcome stat: "over half the threads I've sent catchup to disappeared" because the work was no longer needed. [my-new-favorite-skill-is-effortless.md @ 12:25]
- Used repeatedly in the same thread, "sent to catch up four times in a row". [my-new-favorite-skill-is-effortless.md @ 20:01]
- Works on mega-threads too: "this one thread made so many threads", one landed "50 plus PRs". Rebuts a viewer who said it only suits commit-style work. [my-new-favorite-skill-is-effortless.md @ 15:25-16:01]
- Example outputs: mobile cold-start PR still open, "Don't merge it yet", two related improvements landed on main, narrow PR to direct connections; SQLite PR held because it "increases potential data loss during power failures", recommends rechecking after nightly. Took "under a minute". [my-new-favorite-skill-is-effortless.md @ 13:42-14:50]
- Because it runs inside the thread, it reuses thread context, including pending reviews from other models: "I had Neon and Fable reviewing changes", then "Neon is slow. So I was going to tell it to skip Neon." [my-new-favorite-skill-is-effortless.md @ 17:18]

### Skills vs AGENTS.md (explicit statement)
- "Your agent and Claude MD should be general preferences that steer the model in the direction that you like." [my-new-favorite-skill-is-effortless.md @ 16:26]
- "your agent MD and Claude MD Global should be near empty if not empty." [my-new-favorite-skill-is-effortless.md @ 16:48]
- "Skills are workflows." Analogy: AGENTS.md is "a global environment variable set or maybe a global background process"; "Skills are scripts. You execute them once". [my-new-favorite-skill-is-effortless.md @ 17:00-17:18]
- What does stay in AGENTS.md for him: negative guardrails, e.g. a section of "things it should never ever ever mention" when early-access testing. [my-new-favorite-skill-is-effortless.md @ 16:36]
- Skill hygiene: many people "have a ton of skills that aren't particularly useful"; he recommends auditing and may do a video on it. [my-new-favorite-skill-is-effortless.md @ 0:00]
- He distributes skills in a GitHub repo ("Tstack", caption spelling), previously covered: full send, full stop, council, soul loop, file PR, takeover, babysit, modernize. [my-new-favorite-skill-is-effortless.md @ 0:35]

### Disable-model-invocation critique
- On a competing skill ("P-stack", Potato's): "she always does disable model invocation, which I don't love because ... it ends up doubling the input because it takes everything you say after the skill invocation as an argument to the skill." Also "you can't stack skills with most harnesses." [my-new-favorite-skill-is-effortless.md @ 19:06] (interp: for zanshin-kit, this argues for model-triggered descriptions rather than `disable-model-invocation: true` when a skill should be composable.)

### Model selection / harness / cost
- Astra mis-judging impact (his "Astra being stupid" example): a dashboard-update task was disabled only after the work was done and he objected; "I just wish Astra better understood the impact things had." Low stakes. (interp: my reading of an ambiguous passage.) [my-new-favorite-skill-is-effortless.md @ 18:18-18:33]
- Neon is used as a reviewer but is slow ("Neon is slow"); Fable also used as reviewer. [my-new-favorite-skill-is-effortless.md @ 17:18]
- Harness: T3 Code features that make this work: settle/archive, snooze, command-enter to auto-hide and go to the next thread, "thread organize" tool callable by the agent, unwatch-PR; PR-watching threads stay in the "working" section until done. [my-new-favorite-skill-is-effortless.md @ 3:29-4:48, 11:48, 20:01]
- Philosophy and disclaimer: "Take the lessons from this, not the markdown files." and "Link your agent to the GitHub and say, hey, I like this skill. How could we apply this". [my-new-favorite-skill-is-effortless.md @ 21:37, 21:07]
- No cost/effort discussion. No reversals noticed.

---

## 2. This Might Change Computers Forever (2026-12-15) — file: this-might-change-computers-forever.md

Mostly a live product demo of OpenAI's voice-driven Mac computer-use feature ("Skydive"/"Skyvern" in the captions; I use "Skydive", the spelling in the longer stretch of the transcript). Sponsor segment (Parallel decisions API) at 0:51-2:39: skip. Little on skills/AGENTS.md. Pure news/demo otherwise; the useful items are below.

### Model selection (2026-12-15)
- GPT-6.3 Astra framed as OpenAI's best in a long time: "the best model they've dropped in a very long time with GPT-63 Astra". [this-might-change-computers-forever.md @ 0:00]
- Astra can one-shot a game but needs steering on fidelity: "The first build of this that Astra made was way too easy ... Then I told it like, honor the original more. And it did." [this-might-change-computers-forever.md @ 9:53-10:09]
- The computer-use model in the demo is "Terra", which he verifies by searching the blog post: "Command F for Terra ... It's the model that I think you're using." [this-might-change-computers-forever.md @ 15:48] (interp: Terra is the model behind the UI-control feature; not tested by him on code.)
- Computer-use quality is mixed, which he says plainly: it fails QWOP at 90m, takes multiple tries at a puzzle, and plays Tic-Tac-Toe badly ("Your second turn was the mistake"). [this-might-change-computers-forever.md @ 7:16, 21:37] Wins difficult captchas and an ARC-AGI-3 test. [this-might-change-computers-forever.md @ 18:13, 22:48]
- Safety/judgment weakness: it navigated toward private tabs while he was live, "This is not a good tool for streamers, I'm learning." [this-might-change-computers-forever.md @ 18:52] Also did "safety checks" before bulk-archiving projects, which he noted approvingly. [this-might-change-computers-forever.md @ 15:00]

### Orchestration
- Voice as the front end to threads: while the voice agent runs, he tells it to switch T3 Code threads, send another thread the single word "catch up" ("It's a skill I have"), and spawn a new thread in a fleet repo. [this-might-change-computers-forever.md @ 15:18-15:35] Confirms `catchup` is triggered by a bare word.
- Bulk-archive task delegated to a machine-level agent: "BB-1, for example, is a machine that has access to all of the others. So if you send a prompt there, it should work." [this-might-change-computers-forever.md @ 14:35]
- He wants a push-to-talk key or wake word, like his dictation tools (Whisperer flow, Super Whisper). [this-might-change-computers-forever.md @ 20:40-20:54]
- Prompt he calls underrated for a personal agent: "what should I prioritize now? Super underrated prompt." and "I have 20 minutes. What are the most effective things I could do right now?" [this-might-change-computers-forever.md @ 10:15-10:24]
- Personal agent reads email, not Discord: "If you hit me up on Discord, my agents don't see that." Computer use opens inboxes agents can't integrate with. [this-might-change-computers-forever.md @ 11:03]

### Harness observations
- T3 Code gained voice mode ("We now have voice mode"); he says everyone asked for it. [this-might-change-computers-forever.md @ 15:00]
- Computer use is not in open source Codex: "only the CLI is open source, not the app, which includes all these cool computer use things." Mac and ChatGPT desktop app only. [this-might-change-computers-forever.md @ 2:39]
- OpenAI's acquired Sky Software team (ex-Apple Shortcuts/Automations) built Codex's computer-use internals. [this-might-change-computers-forever.md @ 16:27]
- Limitation: it can only drive the GUI; to read a SQLite DB it would have to open a terminal. [this-might-change-computers-forever.md @ 18:20-18:41]
- Practical constraint: model speed setting cannot be changed for this feature. "I'm unable to change the model speed for skydive, sadly." [this-might-change-computers-forever.md @ 8:15]

### Cost and usage (2026-12-15)
- Quota quote (as shown on a post): "The $100 plan only gets 5 hours. The $200 plan gets 10 hours. The $500 plan gets 25, but on the fast mode, it only gets 2.7 hours." [this-might-change-computers-forever.md @ 12:41]
- Correction: usage is not a separate quota; "The usage actually counts towards your weekly." About 3% of his weekly for the demo. [this-might-change-computers-forever.md @ 12:59-13:15]
- Warning: "One heavy afternoon can brick your $500 sub for a week is a real problem." [this-might-change-computers-forever.md @ 13:29]
- A tweet he reads: "It's expensive to run. Every 3 to 6 months, there is an underlying model advancement that changes the form factor you should use AI inside of." [this-might-change-computers-forever.md @ 14:08]

### Disagreements / reversals
- None in-video.
- Closing: unsure how he would use it day to day: "I don't know how I will use this in my own day-to-day". [this-might-change-computers-forever.md @ 24:44] (interp: low relevance for zanshin-kit, which has no GUI use case.)

---

## 3. holy sh*t, they're back (2026-12-11) — file: holy-sht-theyre-back.md

GPT-6.3 Astra launch review. Sponsor (WorkOS) at 1:27-2:37: skip. Large game-demo portions (Moonfall, "bells" gag) are showpiece, not method; only the method-relevant parts are captured. Conflict-of-interest note: he had OpenAI early access and says OpenAI is "not restricting anything I say" and that he was told not to ship its code in public repos during the window. [holy-sht-theyre-back.md @ 6:31, 5:57]

### Model selection (2026-12-11)
- Headline: "This is now my default model." and "My real world day-to-day usage is going to be 90% plus this model for my threads." [holy-sht-theyre-back.md @ 6:43-7:12]
- Only four models he considers for "the thing in the thread that I'm talking to": "GPT-63 Astra, as well as Neon, Fable, and Opus ... Basically, everything else just sucks to work with." [holy-sht-theyre-back.md @ 10:52-10:55]
- Why Astra now: "It writes really well. It's receptive to changing how it writes based on the feedback you give. It is way, way more coherent and understanding. It still struggles a tiny bit on long runs." [holy-sht-theyre-back.md @ 7:15]
- Trust is the deciding criterion: "I build an intuition ... as to whether or not I can trust what it says and what it does." [holy-sht-theyre-back.md @ 21:25] Trust ledger from the same passage: 6.2 Astra and Soul "never cleared that bar"; Opus 5.5 "very much hit that bar"; Fable 5.2 "sometimes it just misses important things, but it's also really smart"; Neon "so thorough and cutthroat that I found it very trustworthy"; Astra 6.3 is "my new most trusted model". [holy-sht-theyre-back.md @ 21:25-21:49]
- Merge rule: "if it says the code is ready to merge, I trust it and I merge" but with a caveat: have "at least one other model take a quick look for some of those bigger, hairier changes." [holy-sht-theyre-back.md @ 21:49]
- UI/design reversal for OpenAI: "A lot of the recent UI changes I've been making in T3 code were designed by this model." and "It is slaughtering at UI." Also "generational leap in all things 3D and all things like graphics and vectors." [holy-sht-theyre-back.md @ 7:52, 9:07, 8:09] Pattern risk: "It does fall into patterns a bit". [holy-sht-theyre-back.md @ 9:47]
- Trick he used around the early-access rule: screenshots of its UI "as references to have other models design against". [holy-sht-theyre-back.md @ 7:52]
- Weakness: reviewing others. "it reports a few too many things that are plausible but not necessarily true or even necessary to act against." Caution: "you should be a little careful having this model reviewing the work of others". He says he does not use it that way. [holy-sht-theyre-back.md @ 5:17-5:57] Mentions an earlier "death loop" of reviews between Neon and Soul that was actually 6.3 Astra. [holy-sht-theyre-back.md @ 5:43]
- Where Neon still wins: performance and deletion. "Neon is just far and ahead there still." Delete-code test on T3 Code: "Astro tapped out under 10%. Neon got all the way to 35%" against a 50% goal. [holy-sht-theyre-back.md @ 20:37-20:47] "Neon to still be the one that is willing to just chase a benchmark way longer than it should." [holy-sht-theyre-back.md @ 21:05] (interp: for zanshin-kit, route "make this faster / delete more" to Neon-class models and persistence tasks away from Astra-class.)
- Persistent flaw, humorous but real: it still over-uses the "bell" motif ("has not cured the bell problem"); he says in other prompts "explicitly said no bells". [holy-sht-theyre-back.md @ 17:18-17:48] (interp: models have repeated stylistic tics; negative instructions needed.)
- Anthropic models: "it's kind of crazy how Tropic went from the only models that were pleasant to work with to the least pleasant in that set so quickly." [holy-sht-theyre-back.md @ 10:55] Neon was "a huge step function in the coherence and pleasantness nature of using a model". [holy-sht-theyre-back.md @ 10:55]
- Speed and efficiency: whole task set in 1h27m vs next fastest Opus 5.5 at 2:59. "better at time estimates ... understanding what time cost comes with the things that it runs", avoids running a huge test suite until ready. [holy-sht-theyre-back.md @ 13:01-13:34]
- Long autonomous builds: asked to port a tens-of-thousands-of-lines game to Unreal/Godot/Unity/Wicked Engine; one port "not even" an hour, Godot ~40 minutes. [holy-sht-theyre-back.md @ 13:34-14:43] Rebuilt an old game idea: "Hour and 37 minutes later, it had a working build". [holy-sht-theyre-back.md @ 15:34]
- Prompting style for open-ended build: one prompt for the intro, then "basic follow-ups, like I want to be able to go deeper and explore caves. There should be fewer discoveries..." [holy-sht-theyre-back.md @ 3:07]

### Eval method (useful for hill-climbing)
- His own eval bench: PRs from real T3 Code issues, "I took a handful of real issues I had in T3 code ... gave this set of real tasks" to Astra, Neon, Fable, Opus. [holy-sht-theyre-back.md @ 10:28]
- Scoring: "I rank each change twice. The first time is the one shot ... The second time is after I let it get feedback from all the other models and then decide what it wants to implement." [holy-sht-theyre-back.md @ 11:20-11:28]
- Finding: Opus got worse on average after addressing cross-model feedback; Fable, Neon and Astra improved overall. [holy-sht-theyre-back.md @ 11:38]
- Review-bench: "my evals that I built for my previous videos about Gemini, Fable, and also GPT-62 ... I had kind of thrown these out" and updated with different PRs; 6.3 "won every single bench". [holy-sht-theyre-back.md @ 4:55-5:17] Judging was by other models ("according to the other models scored just over a seven out of 10"). [holy-sht-theyre-back.md @ 12:03]
- Caution on his own method: token price vs real cost differ: "token pricing is very different from real world use". [holy-sht-theyre-back.md @ 10:28]

### Cost and usage (2026-12-11)
- First-pass spend: "$12.85 for Astra, 12.49 for Neon ... Fable and Opus were both double-ish or more". After feedback pass those two were "almost double the price". Astra is "much more token efficient" despite worse per-token price. [holy-sht-theyre-back.md @ 12:03-12:46]
- Expected pricing/limits: "I think the price is going to be the same. I have heard they're going to increase rate limits." (pre-launch hearsay). [holy-sht-theyre-back.md @ 4:34-4:49]
- Effort levels: only one data point: "API layer definition on X high, Astra scored slightly worse". [holy-sht-theyre-back.md @ 11:51]

### Orchestration
- His standard research loop: "do a lot of research and then write up its findings for my usual like plan something, put in HTML, and then have other models review it." [holy-sht-theyre-back.md @ 9:25]
- Parallel fleet: he set up more computers to keep Astra running; threads colored by model. "Previously, these icons were a wave of orange and blue for Claude and Anti-Gravity." Now Astra is over half his threads. [holy-sht-theyre-back.md @ 0:14, 5:57]
- Cron-style thread: a thread whose only job was to message other threads hourly "More bells." [holy-sht-theyre-back.md @ 18:07-18:08] (interp: demonstrates a heartbeat/loop thread as an orchestration primitive.)
- Fleet-wide instruction push by prompt: told a machine to "send across his fleet a new system instruction". [holy-sht-theyre-back.md @ 16:56]

### Disagreements / reversals
- Reversal: 6.2 Astra was "some of the most miserable models to work with" yet slaughtered his evals; 6.3 fixes the trust gap. [holy-sht-theyre-back.md @ 4:55] and Anthropic's former pleasantness lead is gone. [holy-sht-theyre-back.md @ 10:55]

### Skills/AGENTS.md
- Only mention: "Anthropic taste skill" used for UI in one demo, but "even without it, it does great" and he doesn't use it day to day. [holy-sht-theyre-back.md @ 9:07]

---

## 4. If you have a Claude sub, watch this (2026-12-24) — file: if-you-have-a-claude-sub-watch-this.md

Note: there are two videos with this title in the index; this one is vndWIXZtD1A (2026-12-24, 38:42), the "2x limits / burn your tokens" video. Sponsor (Blacksmith CI) 2:35-3:58: skip. XQC clip and "subscribe" joke at 4:57-6:17: skip. Context: Anthropic temporarily doubled Claude Code limits over the holiday window; the video is a "token maxing" playbook. (interp: a seasonal, quota-rich context; some advice is explicitly about burning surplus, not everyday efficiency.)

### Cost and usage practices (2026-12-24)
- Why limits doubled (his theory): idle capacity. "they're trying to get you to use them so they can do something with their GPUs when they're not serving enterprise traffic." [if-you-have-a-claude-sub-watch-this.md @ 0:00]
- Numbers: "a $200 plan can do about $28,000 of inference a month"; "the previous $3,000 a week is now $6,000." [if-you-have-a-claude-sub-watch-this.md @ 1:20-1:46]
- Plan value: "the $100 plan now does more than ChatGpt's $200 plan based on realworld data in apps like T3 Code." [if-you-have-a-claude-sub-watch-this.md @ 4:08] He admits "wealth privilege" in advice that assumes several subscriptions. [if-you-have-a-claude-sub-watch-this.md @ 4:50]
- Cache: "the default cache time for clawed code in a subscription is now an hour." So slow tool calls under an hour still hit cache. [if-you-have-a-claude-sub-watch-this.md @ 12:07] (interp: claim is about Claude Code subscription behavior as of Dec 2026.)
- Reality check on burning: "I was using all of the strategies I just showed across at least 70 threads and all of that did a little over 20% of one of my accounts." [if-you-have-a-claude-sub-watch-this.md @ 27:52] Codex and Antigravity drained faster than Claude; reviews of Opus's code "burning faster than I could burn the quad." [if-you-have-a-claude-sub-watch-this.md @ 28:16]
- Burn-down tactic when reset is near: tell the agent the reset time and to stop then: "If you're still going on December 24th at 2 a.m. Pacific, stop immediately because that's when my reset hits". New models "are really good about handling this" if they have a timer tool. [if-you-have-a-claude-sub-watch-this.md @ 32:50-33:02]
- Effort levels: "I have a bad habit of using high, X high, and max reasoning for a lot of my day-to-day work with Claude code. I know I shouldn't ... low and medium are more efficient and still can create highquality work." He prompts an agent to turn past high/xhigh/max requests into at least 10 evals to see where low/medium would have sufficed. [if-you-have-a-claude-sub-watch-this.md @ 35:47-36:47] Says he almost never uses max. [if-you-have-a-claude-sub-watch-this.md @ 36:47]
- History retention: "By default, cloud code and codecs trim your history to the last 30 days." He prompts agents to preserve history for at least 6 months on all machines. [if-you-have-a-claude-sub-watch-this.md @ 24:21]

### Orchestration
- Inbox model of threads (his main orchestration idea): "it's not a sidebar. It's an inbox. Things are only here when they need a response." Working threads fold away; done threads show green; "when the PR merges, by default, the thread auto settles." [if-you-have-a-claude-sub-watch-this.md @ 6:44]
- Throughput claim: sidebar changes alone can give "2x, 3x, I've seen people even 10x their token burn" because threads stop overwhelming you. [if-you-have-a-claude-sub-watch-this.md @ 15:00]
- Triage of long agent output: when the model returns a long numbered list, reply with only the numbers you want ("Seven, I want ... Eight, I don't want"), then "Make sure all of the numbers I listed above are addressed. I couldn't give less of a [ __ ] about the others." Add "Make sure that these issues are still relevant after all the other code that has merged", then spawn one thread per issue to file PRs. [if-you-have-a-claude-sub-watch-this.md @ 10:22-11:24]
- Stop condition prompt template: "make sure they verify their work and that they also have Neon and Astra take a look as well. They shouldn't do more than three loops of reviews ... come back to you when ... the PR is ready to go, and the risk to merging is low." [if-you-have-a-claude-sub-watch-this.md @ 11:34]
- "Don't bother me until" pattern when a thread stops early: "Don't bother me until you're either confident that it is low risk and worth merging or you've proven it's not needed and you closed it." [if-you-have-a-claude-sub-watch-this.md @ 13:28]
- Leader/worker machines: one thread on a "leader" machine spawns threads on other machines, "kick off the work without blocking my main like leader box". "I had one thread manage and complete 50 plus threads of work just a few days ago." [if-you-have-a-claude-sub-watch-this.md @ 16:45] "You don't want to be doing this [ __ ] on your laptop." [if-you-have-a-claude-sub-watch-this.md @ 12:07]
- Multi-model review loop (core pattern): "I cannot tell you how many times I had Opus, Astra, and Neon all audit a change and only Neon saw the thing that was going to be really bad or only Astra called out this thing that could have made it way simpler." Prompt: "Have Astra and Neon look at this work. They should verify it is sound and find ways to simplify." Cap loops: "I'd highly recommend cap at five loops"; uncapped he hit "40 plus rounds". [if-you-have-a-claude-sub-watch-this.md @ 26:14-26:46] Rationale: "every model I've used falls into its own specific slop patterns. And the best way to fight it is to try and find other models that can counteract that slop." [if-you-have-a-claude-sub-watch-this.md @ 25:27]
- Cross-model calls need a harness that "allows your agents to call other models from your other subscriptions." [if-you-have-a-claude-sub-watch-this.md @ 26:14]
- Review agents on the same machine can read history and diff, run the code and message the author agent. [if-you-have-a-claude-sub-watch-this.md @ 27:24-27:43] Also uses multiple review products: "Grapile finds a thing that Macroscope and Code Rabbit missed". [if-you-have-a-claude-sub-watch-this.md @ 27:12]
- Mega-prompts with a numeric bar: "Aim for a 50% reduction ... make PRs as you go." And "Giving the agent a bar for what good enough is really encourages the model to keep going until it gets there." If it cannot, it reports e.g. 75%. [if-you-have-a-claude-sub-watch-this.md @ 19:12, 20:43]
- Label swarm output for cleanup: "Label all these PRs in the title as NBR, neon bite reduction." [if-you-have-a-claude-sub-watch-this.md @ 19:12-19:33]
- Make work mergeable: first lever is self-verification. "The biggest one by far is making it so the agents can verify their work themselves." Then more compute (SSH to other machines; snapshots of DBs on a NAS), because "you will absolutely be bottlenecked" otherwise. [if-you-have-a-claude-sub-watch-this.md @ 20:43, 25:27]
- Repo hygiene for parallel agents: apps that cannot run three dev servers on one machine block worktrees (he cites a prior hosted-dev-server product); advocates committing env files if possible. [if-you-have-a-claude-sub-watch-this.md @ 21:28-22:13]
- Skepticism about cloud agents: "I think that's a weak answer though. I really think that the cloud thing's overrated". [if-you-have-a-claude-sub-watch-this.md @ 23:01]

### What fails
- /goal: "I don't think goal is necessary to maximize your token usage. It often actually does the opposite." He describes the failure as models that "just burn in a loop" and "people who use goal heavily aren't making bold enough prompts." [if-you-have-a-claude-sub-watch-this.md @ 18:27] This is evidence against loop-until-goal wrappers (interp).
- Agents are too timid about closing stale PRs: "agents don't realize code is cheap now and they are too hesitant to close pull requests". Fix is to state the bar: "Be a bit more willing to close". [if-you-have-a-claude-sub-watch-this.md @ 30:11] First pass closed 10 of 100; after calibration 25; the 1000-PR run "managed to close 385 of the oldest thousand" with one agent per PR. [if-you-have-a-claude-sub-watch-this.md @ 30:11-31:34]
- Thread auto-settle on merge sometimes loses stuff; he plans to let the model choose when to settle. [if-you-have-a-claude-sub-watch-this.md @ 7:45]
- Group feature in T3 Code is "very rudimentary, gets in the way as much as it solves things". [if-you-have-a-claude-sub-watch-this.md @ 15:52]
- Anthropic internal workflow criticized: "I straight up do not understand how someone like Boris ... lives like this." [if-you-have-a-claude-sub-watch-this.md @ 15:00]

### Skills / evals / context practices
- `catchup` skill used here again: "I could use the catch-up skill, which is built specifically for this purpose. I send catchup and then ignore it." [if-you-have-a-claude-sub-watch-this.md @ 9:00-10:02] Used with extra instruction: "catch up, have Neon and Astra verify and continue if this is still useful." [if-you-have-a-claude-sub-watch-this.md @ 14:12] Modifiers can be appended to the bare word (interp).
- History-driven eval loop (directly relevant to a hill-climbing setup): "Go through my entire history across the fleet. Take all the failure cases you see popping up regularly and help me turn them into an eval". [if-you-have-a-claude-sub-watch-this.md @ 34:18]
  - Requirements he lists: recreate the failure points "with everything from the skills to the tools to the system prompt to the cloud and agent MD all included in a simple to edit and modify test environment"; first confirm they still fail; then iterate prompts/skills/tools until the score rises; "use claude code directly in this eval" to use subscription tokens. [if-you-have-a-claude-sub-watch-this.md @ 34:34-34:57]
  - Follow-up: once perfect, "trim down the context to be as little as possible without compromising on our perfect score." And commit the evals to the repo to catch regressions. [if-you-have-a-claude-sub-watch-this.md @ 35:47]
  - Evidence it worked: T3 Code got better at orchestration tools because "Gabriel and I spent a lot of time doing this." [if-you-have-a-claude-sub-watch-this.md @ 35:24]
- History-audit prompts: "Audit my history and find places where we were bottlenecked by compute" and "find places where tool calls were slow ... What things can we speed up by 10x?" [if-you-have-a-claude-sub-watch-this.md @ 24:07-24:21] Also "go through my entire history ... find places where things were inefficient or blocked for arguably silly reasons." [if-you-have-a-claude-sub-watch-this.md @ 33:34]
- Slop audit (he says it should become a skill): "Find code patterns that feel like useless junk and LLM added ... Use tons of sub aents ... Use current model for all the work." Result: a landed PR deleting "324,000 lines of code", unnoticed by team. [if-you-have-a-claude-sub-watch-this.md @ 37:23-37:47]
- Delete-the-useless-tests prompt: "find unit tests that have never prevented a regression and delete them." [if-you-have-a-claude-sub-watch-this.md @ 37:47]
- "Garbage prompts" list for spare tokens: close stale issues/PRs (works on Bitbucket, Linear, Jira, even an Obsidian list), port to Rust to compare, make CI faster ("Hunt for things that take longer than five minutes"), make thing X% faster/8% smaller. [if-you-have-a-claude-sub-watch-this.md @ 12:07, 29:11, 33:11, 23:44]

### Model selection (2026-12-24)
- Default review panel is Neon + Astra with Opus as the writer: "Opus high thread to go figure out what I merged". [if-you-have-a-claude-sub-watch-this.md @ 15:52, 11:34] A past 3-hour byte-reduction swarm was run with Neon; the 80%-data-reduction prompt was run with Opus 5.5 in October. [if-you-have-a-claude-sub-watch-this.md @ 19:12, 20:17]
- For Rust port: "Blood's actually going to be good for this because Rust is really rough on compute" (caption "blood" likely a model or tool name; unclear). [if-you-have-a-claude-sub-watch-this.md @ 33:34] (interp: ambiguous; do not rely on it.)
- Review tools: only Greptile ("Gravile"/"Grapile" in captions) "will let your agents run in the cloud to test the changes". [if-you-have-a-claude-sub-watch-this.md @ 27:12]

### Harness observations
- Tools he lists as supporting history: "cloud code, codeex, cursor, anti-gravity, t3 code, po, open code, open claw". "po" is probably pi (interp from caption). [if-you-have-a-claude-sub-watch-this.md @ 24:21]
- T3 Code features that enable his workflow: settle/snooze (custom options), command-enter to send and jump to next thread, command-shift-P to pin, hide, working section toggle. [if-you-have-a-claude-sub-watch-this.md @ 13:25-14:43]

### Disagreements / reversals
- New stance: /goal is counterproductive for token burn (see above). Same video still defaults to Opus as the writer and Neon/Astra as reviewers, consistent with the Dec 11 video (section 3), but differs from his Nov 13 stance that max effort is garbage while here he runs a max-effort eval "just for the hell of it". [if-you-have-a-claude-sub-watch-this.md @ 36:47]

---

## 5. I think I figured it out (2026-11-13) — file: i-think-i-figured-it-out.md

Opus 5.5 vs Fable 5.2 model-choice video, the densest model-selection source in this group. Sponsor (Browserbase) 1:25-2:50: skip. Extended teacher's-pet/student personal anecdote 24:28-25:43: skip. He says he had used Fable 5.2 "for only two days" at recording, so opinions are early. [i-think-i-figured-it-out.md @ 20:58]

### Model selection (2026-11-13)
- Narrowing: "This video is about picking one of the right two models because I'm going to be real with y'all, everything else is cope." [i-think-i-figured-it-out.md @ 0:53] Model list he deleted: Sonnet 5.5, Haiku 5.5, GPT-6 Astra/Soul/Terra, Muse Wonder, Gemini 4 Carbon, Kimi K3.1 Pro. [i-think-i-figured-it-out.md @ 0:00]
- Budget argument: the Claude sub beats everything per dollar. "You will get more tokens and more work done for $100 in a Claude sub than you would get for $300 on literally any other model in the world". [i-think-i-figured-it-out.md @ 2:50] Rebuttal to open-weights: "has not ran any of the numbers. They are just wrong objectively." [i-think-i-figured-it-out.md @ 4:48] Pareto note: only open-weight on the sub-adjusted frontier is a DeepSeek Flash, "all the way stuffed in the corner". [i-think-i-figured-it-out.md @ 3:47] MiniMax M3.1 "costs more than Opus 55 on Max". [i-think-i-figured-it-out.md @ 4:30]
- Simple split: "use Opus 55 for most things ... And then Fable for hard things." Then immediately: "Now there's a lot more nuance to this than I expected." [i-think-i-figured-it-out.md @ 5:40]
- Opus 5.5 beats Soul 6.1 in practice: "Opus 55 Medium will smoke any Soul on anything that is real world code." [i-think-i-figured-it-out.md @ 4:48]
- Sonnet 5.5: "Sonnet is not a great value right now." "It ended up being more expensive than Opus for fish slop and made a worse version." Max effort Sonnet ~$10 per task; xhigh Sonnet $4.09 vs xhigh Opus $6.05 on an Artificial Analysis-style comparison. Use only "as a scoped tool that your agents use. I just don't think you should pick it in the model picker." [i-think-i-figured-it-out.md @ 10:02-11:01]
- Haiku 5.5: "I would never ever ever use Haiku for a side task." Good for bulk pattern-matching across every file; "Don't use Haiku to write code, please." (Disagrees with Anthropic's guidance article, which recommends Haiku/Sonnet for sub-agents.) [i-think-i-figured-it-out.md @ 11:18, 14:42]
- Opus 5.5 strengths: "Opus is not as smart, and that is often a good thing because Opus knows it's not as smart, so it double and triple checks everything." Not Gemini-style "re-reading the same file 16 times". [i-think-i-figured-it-out.md @ 14:13] "There's a lot of work that Opus is better than Fable 4 for that reason. It will find the things that Fable would have glossed over." [i-think-i-figured-it-out.md @ 14:42] Good for "turn every stone" exploration at xhigh and Windows dev. [i-think-i-figured-it-out.md @ 13:13]
- Orchestration with Opus: "I rewrote the entire TypeScript compiler from scratch in Rust using Opus as the commander and the implementer and it went great." And "Fable 5 2 does not unlock sub agents where Opus couldn't." [i-think-i-figured-it-out.md @ 15:37]
- Opus 5.5 failure mode: "teacher's pet": "too willing to do too much work ... it will, unless told otherwise, quickly bloat out a spec, allow for feature creep to take over ... This model does not stop unless it's told to." [i-think-i-figured-it-out.md @ 21:20-21:35] It takes feedback uncritically: "If you give it feedback, it will apply the feedback." A 30-line PR "will become 1,000 plus." [i-think-i-figured-it-out.md @ 30:49-31:11]
- Prompt fix for Opus: add "If you think this is a good idea, do it. Otherwise, suggest something else." — "meaningfully better outputs." Caveat: sometimes the suggestion is bad. [i-think-i-figured-it-out.md @ 23:26-23:54]
- Fable 5.2 strengths: finds non-obvious solutions and challenges premises; "unprovable" tasks. "If it is possible to verify the work and you can hill climb your way there ... Opus is more than good enough for that. But if ... requires a little more nuance or creativity ... Fable is going to find things Opus would never." [i-think-i-figured-it-out.md @ 35:45] Examples for Fable: graphics, visualizers, cheaper infra ideas. [i-think-i-figured-it-out.md @ 35:45]
- Fable weaknesses: "It's going to miss things that matter sometimes" and "Fable is kind of lazy. It's kind of willing to cheat." [i-think-i-figured-it-out.md @ 27:04-35:22] Misses little visual details (e.g., text at the bottom of a video edited by Fable). [i-think-i-figured-it-out.md @ 7:04] In his review evals "Fable underperforms Sonnet and Opus because Fable is a little too willing to let code through". [i-think-i-figured-it-out.md @ 39:41]
- Reframe on that: he audited Fable's reviews and concluded "the gap doesn't matter"; the judge, Soul 6.1, "gets pissed at you if you miss anything", so it down-ranks Fable. "everything Fable said was good to merge ended up being good to merge." [i-think-i-figured-it-out.md @ 39:59]
- Fable for closing out: "if it's already good enough, Fable will say you, it's fine." "I have a lot of code that was sitting there unmerged because Opus kept telling me there's more we should do here. And I pulled Fable ... this is fine." [i-think-i-figured-it-out.md @ 39:24, 41:35] (interp: use a "ship-it" second opinion from a less paranoid model to break review loops.)
- The "Allen vs Brad" heuristic: Allen (codebase-expert, paranoid) for "when I need it to be perfect, when the changes are really high risk"; Brad (experienced generalist) when "I want to ship". Opus = Allen, Fable = Brad. [i-think-i-figured-it-out.md @ 32:28-34:18]
- Worked example (long-running thread performance, 150x payload cut): Opus built the repro environment thoroughly but missed that an unresolved to-do list pinned the whole history; Fable, asked to "verify the work Opus did here", found it and fixed it, cutting wire data "by like 150x for some of my edge cases". But "Fable would have been miserable to build that all with"; its environment "was worse". [i-think-i-figured-it-out.md @ 29:52-30:49] (interp: Opus builds, Fable audits-and-pivots.)
- OpenAI models and coherence over long runs: "they slowly lose track of reality ... outputs quickly become entirely impossible to understand ... Zero models from OpenAI can do this at all." [i-think-i-figured-it-out.md @ 22:35] (2026-11-13; he reversed this on 2026-12-11 for GPT-6.3 Astra, see section 3.)
- Anthropic inference quality: Opus 5.5 ~112 TPS vs Sonnet ~145 vs Haiku 255; Fable 5.2 ~106 TPS ("within margin for error of Opus 55"); Gemini 4 Carbon 60-70 TPS plus ~10s start latency. "Not only is Anthropic making the best models for code, they're also somehow doing the best inference right now." [i-think-i-figured-it-out.md @ 18:16-19:34]
- Anthropic guidance he mostly agrees with: "start most work on Opus 55 at its default effort level, which is medium." But he finds "medium with Opus is a little tiny bit too quick to end its turn". [i-think-i-figured-it-out.md @ 7:39]
- Anthropic's table (read by Theo): Haiku/Sonnet for classification, routing, sub-agents; Sonnet medium/high for well-scoped bug fixes; Opus medium then high for everyday engineering; Fable for major refactors, architecture planning and leading many sub-agents, deep research. He disputes the sub-agent/Haiku part and adds Opus handles migrations fine. [i-think-i-figured-it-out.md @ 14:42-15:37] Honest-lab praise: "Fable 5.2 at high beat out Opus 5.5 at max for half the cost per task." [i-think-i-figured-it-out.md @ 16:18]

### Effort levels (2026-11-13)
- Opus 5.5: "Opus 55 high is goated. Medium and X high A are both very good as well. Low is garbage." "Max is just garbage. Don't use it." [i-think-i-figured-it-out.md @ 7:39-8:20] He switched from xhigh to high on Julius's advice. [i-think-i-figured-it-out.md @ 7:39]
- Why max is bad: "Max ... changes how little the model's allowed to think. It forces the model to think a lot even if the task is simple, which results in it doing a lot of stupid." Fable 5.2 "very consistently scores worse on Max than X high". [i-think-i-figured-it-out.md @ 8:24]
- Rule: "Start with medium. If it isn't enough, bump up to high or X high if you notice it missing things." And "if medium is enough for you, go bolder." [i-think-i-figured-it-out.md @ 9:29]
- Anthropic tip he echoes: past high, "test the next model up at a lower effort level instead." [i-think-i-figured-it-out.md @ 12:00]
- Ultra code is now a toggle, "like it should have been", used "for very specific things when you're trying to burn a lot of tokens". [i-think-i-figured-it-out.md @ 8:01]
- He wants to stop thinking about effort: "I am so tired of effort levels." [i-think-i-figured-it-out.md @ 12:54] Use higher effort "for checking work and for auditing work". [i-think-i-figured-it-out.md @ 13:13]
- Contrast: 2026-12-24 video confesses a habit of high/xhigh/max and wants evals showing low/medium suffice (see section 4). (reconcile: he says max "garbage" here but still tests it on tokens to burn there.)

### Cost and subscription specifics
- Fable cap: "you can only do up to half your weekly with Fable"; on the $200 plan "around 3 grand or so a month" of Fable vs "14 grand of pure Opus". So Fable gives "less than a fourth as much" per plan. [i-think-i-figured-it-out.md @ 16:36-17:18]
- Model API price is misleading on a subscription: "Half the cost per task is based on API pricing. The subscriptions are different here". [i-think-i-figured-it-out.md @ 16:29]
- ZDR remark: "if you can't afford a $200 plan, you don't need ZDR anyways." [i-think-i-figured-it-out.md @ 3:33] (opinionated aside.)

### Orchestration
- Parallel build of the same environment by two models (he started a task "with Fable and Opus, both creating the fake environment for testing in parallel") then compared. [i-think-i-figured-it-out.md @ 30:49]
- Review chain of command: Opus writes; if Opus loops on "more we should do", escalate to Fable to audit. "I have adjusted the soul loop scale as much as I have" to avoid Opus over-applying every nit. [i-think-i-figured-it-out.md @ 30:55] (interp: "soul loop" is a skill that feeds Soul-style feedback to the writer; he had to scale it down.)
- Verification-first: "Windows Dev is one of the main things I reach for Opus X high on right now because it needs a lot of extra checks." [i-think-i-figured-it-out.md @ 13:13]
- Before deciding, replicate with the other model: "I just went and re ran the exact same thing on Opus and got the right result." [i-think-i-figured-it-out.md @ 36:47]

### Skills / AGENTS.md
- No skills discussion beyond the soul-loop mention. Prompt-level additions only ("If you think this is a good idea, do it. Otherwise, suggest something else."). [i-think-i-figured-it-out.md @ 23:26]

### Disagreements / reversals
- Within video: initially said Fable's lax review was "a flaw" ("my first day ... in my Fable 52 video"), now sees it as a feature. [i-think-i-figured-it-out.md @ 39:59]
- Versus Dec 11: OpenAI models "lose track of reality" (Nov 13) became "Astra is my new most trusted model" (Dec 11). Versus Dec 24: Opus as writer persists; Neon/Astra added as reviewers.
- Max effort "garbage" and Sonnet "not a great value" are strong claims dated Nov 13; check against later videos before encoding. (interp)

---

## 6. Progress? (2026-11-11) — file: progress.md

Gemini 4 Carbon review (he had Google early access). Sponsor (WorkOS) at 1:09-2:32: skip. Long segments on pricing politics, DeepMind goodwill, a security report and a reporter shout-out are news/drama; only method-relevant parts below. Note this is pre-Neon (Gemini 4 "Neon" appears in the Dec videos).

### Model selection (2026-11-11)
- Bottom line: "using the model is still nowhere near good enough to justify reaching for it over Opus." [progress.md @ 18:10] "Would I ever pick this model as my default for coding? No. Absolutely not. It's just Opus is unbeatable still even after Fable 5.2 dropped." [progress.md @ 25:50]
- Opus value claim: "if you're using the $200 plan, Opus feels pretty close to unlimited for real world work." [progress.md @ 25:50]
- Carbon for code review and codebase analysis: "absolutely not. I've seen this model just make up a lot ... column names for tables in your DB ... line numbers ... things about your architecture that just aren't true." [progress.md @ 15:03-15:26]
- Hallucination data from his own evals: false claims dropped "from 36% with Argen to 18%"; on one Rust architecture review Carbon made 79 claims with 23 false vs most models "between zero and one". Still "way worse than anything other than the Muse line." [progress.md @ 4:03-5:15] (interp: he counts false claims in analysis/review tasks as the key metric.)
- Speed: "It is consistently the slowest model." Artificial Analysis average task time 22 min on low and 27 on high vs Opus "3 minutes and 1 second" low. "If you think TPS means speed, look at the numbers." [progress.md @ 5:20-6:13]
- Weak at large codebases: "even the things I slapped together with Opus are often too big for this model to actually properly understand." [progress.md @ 26:22]
- UI/3D: "Don't use this model for 3D." and UI "it does get very templaty"; with the Anthropic design skill off, "its native design is less bad than with the skill". [progress.md @ 28:30, 10:27, 9:55]
- Where it was unexpectedly good: security incident response. When Mythos and other models refused or got rerouted to a smaller model on a vulnerability report, Carbon "suggested what I wanted" and its fix was scored 9/10 by Opus 5.5, 9/10 by Muse, 7.5 by Soul 6.1, 7 by Terra after a quick council round. [progress.md @ 21:51-23:51] "this model might actually be a pretty good tool for incident response and security stuff. If you find yourself getting flagged by Opus, maybe give it a go." [progress.md @ 23:51]
- Safety refusals/downgrades as a practical selection factor: Fable 5.2 on a security report "gets rerouted to Opus 4.8 and nothing gets done". [progress.md @ 19:20] Mythos had to be argued with for a long time to accept a design choice. [progress.md @ 21:05] (interp: for any security work, expect refusals from Anthropic frontier models; plan a fallback.)
- Carbon behaviors he does like: "way more pleasant to use. It stays on task better." Uses T3 Code tools to spin up other models for feedback; takes responses like "how do you feel about this path?" and "ready, go do it." [progress.md @ 26:43, 25:13]
- Reward-hacking: "It cheats on evals less often ... Argon would cheat as much as 4% of the time. It was a 9x decrease in cheating." (as reported by Google, not independently verified). [progress.md @ 14:56-15:03]
- Council "jester" slot: he is considering "graduating this from the jester status in my council". [progress.md @ 27:19] (interp: his council skill assigns weaker models a low-weight jester role.)
- Other model mentions: "Obviously, the non-full version of Wonder is garbage, as I've mentioned many times." [progress.md @ 5:20] Muse Wonderful is more pleasant than Carbon. [progress.md @ 26:43]

### Cost and usage (2026-11-11)
- Pricing: intro price "$2 per million input tokens and $10 per million output" doubling Dec 1 to $4/$20; "Normally intelligence is supposed to get cheaper over time, but Google truly innovates on shitty things." [progress.md @ 6:18]
- Caching: Gemini API caches "when they feel like it"; measured cache-miss chance 20% in a 5-second window and 34% in 30 seconds; "the token costs does not matter. The cost per task is what matters." [progress.md @ 8:09-8:37]
- Subscription subsidy: Gemini $20 tier is "not particularly great, especially when compared to what you get from Anthropic with the $20 plan". [progress.md @ 13:43]
- Reasoning tiers don't change speed much: "The reasoning effort levels don't really change how slow it is." [progress.md @ 5:20]

### Orchestration / harness
- Subscription terms matter: you can't use the Antigravity sub in other harnesses; ACP bindings are allowed. "you can't bring this into Pi or some other harness. But if you're using the ACP bindings to allow another tool like T3 Code to control it, they allow that." [progress.md @ 16:00]
- Hallucinations partly came from bad ACP bindings that omitted line numbers; fixing the harness reduced them. [progress.md @ 16:56] (interp: harness-level data loss can masquerade as model hallucination, useful for pi + local-model debugging.)
- Antigravity UI shows his email everywhere; "one of the many reasons I will never open anti-gravity in my content". (minor) [progress.md @ 13:33]
- Council pattern: "one quick round of council review" with several models scoring the change out of 10. [progress.md @ 23:35]
- Gemini now has "/swarm" ("workflows"). [progress.md @ 6:18]
- Model-driven review of its own implementation: asked Carbon to implement then "getting eight to nine out of 10 from all the other models reviewing." [progress.md @ 25:35]

### Skills / AGENTS.md
- Anthropic design skill on UI: compared with and without. [progress.md @ 9:55] No other skill discussion.

### Disagreements / reversals
- Initial intent was a negative video; reversed to "I think I'm going to land some changes tonight using this model." [progress.md @ 1:03]
- Carbon ranks top on vendor benchmarks (Cursor Bench 4) but "in my benches it did not perform anywhere near as well." [progress.md @ 2:32-3:33] (interp: he trusts his own task-shaped evals over vendor benchmarks; the same stance underlies his eval method in section 3.)

---

## 7. Coding Isn't About Code Anymore (2026-11-09) — file: coding-isnt-about-code-anymore.md

Essay/philosophy video ("engineers are gardeners"). Sponsor (CodeRabbit Secure) 1:52-3:03: skip. Long personal career history (Twitch, T3 Stack, Convex port, tRPC story) from 3:03 to 29:30 is autobiography/drama; I skip it except where it sets up the argument. Almost no model comparisons. Most relevant to zanshin-kit's "craft"/working-style docs.

### Core thesis
- Role change: "we're not really engineers anymore" and "I'm going to make the argument that our role is gardeners." [coding-isnt-about-code-anymore.md @ 1:14-1:24]
- "we shouldn't be the ones growing the code. We now need to build environments where the code can grow in the right direction". [coding-isnt-about-code-anymore.md @ 32:47-32:53]
- Why: slop outpaces maintenance. "Slop grows faster than weeds do." "If you are not constantly maintaining your garden, you will very quickly come back to a garden that is composed primarily of weeds." [coding-isnt-about-code-anymore.md @ 37:42-37:50]
- Platform work matters more now. "This work has gotten 10 times more important than it's ever been." And "Sun at 4.5 slop was blocking Opus 5.5." (caption likely "Sonnet 4.5"; interp) [coding-isnt-about-code-anymore.md @ 30:15]
- Agents are blocked harder than humans by friction: "Your agents get blocked much harder by these things. If it takes 5 minutes to spin up the dev server ... your agent is going to be blocked insanely deeply by that." [coding-isnt-about-code-anymore.md @ 36:24]
- Cost link: "if you're using 5-minute TTLs, you're also going to be wasting a ton of tokens because you're not going to be hitting cache reads when you wait that long to validate a change." [coding-isnt-about-code-anymore.md @ 36:24]
- Parallelism limits: slow or heavy CI "limited by how much you can parallelize the work"; slow release pipeline means fewer merges. [coding-isnt-about-code-anymore.md @ 36:24]
- Economics flipped: a month-long, eight-person migration (move a GraphQL client major version, thousands of files tracked in a spreadsheet) "That's one prompt now." Gardening used to be worth it only at huge scale. [coding-isnt-about-code-anymore.md @ 35:17-35:39]
- He rewrites TypeScript in Rust "so that a three-person team can move slightly faster." [coding-isnt-about-code-anymore.md @ 33:53]
- Code quality framing: "the quality of the code is as much a communication and like organization problem as it is like the code that you're writing". [coding-isnt-about-code-anymore.md @ 15:44] and fix causes not symptoms (a Twitch chat quote he endorses). [coding-isnt-about-code-anymore.md @ 13:55] Origin story: a coworker who fixed the misleading docs and the confusing code within 30 minutes of one bad PR: "every time something even gets to the point where it's a whole request that isn't good, that shows an opportunity to improve things" (caption "whole request"; interp: pull request) "". [coding-isnt-about-code-anymore.md @ 12:52]
- Explicit non-claims: not about "becoming a manager", "super intense code review processes", "guard rails and unit tests", "code coverage". [coding-isnt-about-code-anymore.md @ 16:19-16:36]

### Concrete gardening practices (most reusable)
1. Delete low-value tests: one PR deleted about half the unit tests: "250,000 lines of code ... no regressions that any of the deleted tests would have caught. I think of the 11,000 tests, I brought back four of them total." Why: "useless tests multiply and result in more and more unnecessary edge cases". [coding-isnt-about-code-anymore.md @ 37:59-39:01] (Compare the 324,000-line slop audit and the delete-tests-that-never-prevented-a-regression prompt in section 4.)
2. Root-cause the weed: when a bad test appears, ask the author's agent in its original thread "why? What led to you adding this test?" and "use the info it would give us to go to the root of the problem". [coding-isnt-about-code-anymore.md @ 39:01-39:44] Also made "guidance changes to the repo, to the agents and D and things like that" (caption "D" likely AGENTS.md; interp) to steer away from bad tests, but "there were still bad tests popping up here and there". [coding-isnt-about-code-anymore.md @ 39:01] (interp: guidance files alone did not prevent recurrence; he paired them with monitoring.)
3. Measurement as a guardrail "stake": a per-PR CI action ("thread transfer impact tool") replays real Codex thread event data through a simulated pipeline and prints bytes sent, flagging regressions with red Xs. Under ~45 seconds. [coding-isnt-about-code-anymore.md @ 40:31-41:05] Why it works: "It puts feedback in the PR that a babysitting agent will notice and address" and "it gives the agent the information this is a thing we care about and it should be optimized for." [coding-isnt-about-code-anymore.md @ 41:05] "this is like the wood stake you put in next to a plant". [coding-isnt-about-code-anymore.md @ 41:05]
4. Watch agents continuously: "constantly quadruple checking my agents to see where they're getting stuck, what weeds they're tripping over, what fertilizer they're most confused by". [coding-isnt-about-code-anymore.md @ 42:40] (interp: this is the same audit-my-history loop he later automates into evals; see section 4.)
5. Remove lint suppressions and other creeping smells: quoting a colleague's framing "The lint suppression's creeping like ivy across your carefully planned garden." [coding-isnt-about-code-anymore.md @ 44:13]
6. Keep dev loop, CI and release fast so agents are not blocked. [coding-isnt-about-code-anymore.md @ 36:24-37:24]

### Outcome metric
- PRs merged per day for T3 Code went from "two to 20 PRs merged a day to a bad like weekend day ... 60 merged and active days being in the 400 plus range." [coding-isnt-about-code-anymore.md @ 43:30] Attributed to "our garden is really healthy" (interp: correlation presented as causation; also coincides with many agents and more engineers).

### Skills / AGENTS.md
- Only mention: guidance changes in the repo and AGENTS.md steering agents away from bad tests. [coding-isnt-about-code-anymore.md @ 39:01] No skill authoring detail in this video.

### Model selection / orchestration / cost
- None substantive. One "babysitting agent" reference. [coding-isnt-about-code-anymore.md @ 41:05]
- Cost-adjacent: TTL/cache point above.

### Disagreements / reversals
- He says "I was wrong" about job risk: "if you haven't changed how you code over the last year as a result of these tools, you might not actually have a job in the next year or two ... I've danced around it for years and I was wrong." [coding-isnt-about-code-anymore.md @ 0:43]
- Contrast with Dec 24 video: here he says guardrails/coverage are not the point; there he suggests deleting tests and has an eval-based loop for tooling quality. Consistent: fewer, better checks.

---

## 8. T3 Code broke me (2026-10-29) — file: t3-code-broke-me.md

Product tour of T3 Code (his open-source multi-harness agent app). Largely product marketing, but it documents the orchestration primitives behind his later videos. Sponsor (Apify) 3:06-4:25: skip; one useful aside is below. Team shout-outs/stats (550k users, 516 contributors) and the "ruined my sleep" bit: skip. Note: this is the earliest video in my group, so the models named (GPT-6.1 Soul, Gemini 4 Argon, Sonnet 5.5, Opus 5.5) predate later reversals.

### Orchestration (core)
- Multi-model subagents across harnesses from one thread: "I want you to review this code base with four different models. Spin up a delegate for 6-1 soul high in Codex, Muse wonderful at x-high, Gemini 4 Argon and anti-gravity, and Sonnet 5-5 in Claude." [t3-code-broke-me.md @ 6:35]
  - Mechanics: it "created a work tree", then "spun up four sub agents all with different harnesses" each using "their official harness and the subscriptions that I have for them". [t3-code-broke-me.md @ 6:44-7:25]
  - Agents can launch and talk to other threads: "you can even copy the ID for a thread and give it to another and allow them to directly know which each other are." It is "a very flexible MCP". [t3-code-broke-me.md @ 7:46-7:58]
  - He explicitly avoids prescribing a workflow: "This isn't like a prescribed workflow we're giving you." [t3-code-broke-me.md @ 7:58]
- Orchestrator exposed over MCP so external agents (a personal-assistant bot) can drive threads; one user reportedly ran 10,000 threads via iMessage. [t3-code-broke-me.md @ 7:58, 26:29]
- Harness switching mid-thread: "I can select Opus 5.5 and say, 'See anything wrong with the app?' ... the context has been handed over to Opus." [t3-code-broke-me.md @ 27:24] (interp: enables writer-then-second-opinion without restarting.)
- Drag one thread into another to give cross-thread context; annotate browser preview and send annotations with next prompt. [t3-code-broke-me.md @ 28:27-29:01]
- Fleet routing: pick the machine per thread; "load balancing, where we'll actually look to see how much throughput is available on a given machine ... and it will route your requests to whatever machine has the most available." [t3-code-broke-me.md @ 11:24] He now "basically never run threads on my own computer anymore." [t3-code-broke-me.md @ 13:45]
- Webhook-triggered threads (PR opened, Stripe event) and scheduled tasks ("this thread will now run daily at 9:00 p.m."). [t3-code-broke-me.md @ 31:10, 17:36-18:00]
- Models that know about compaction: "I do really like that Claude understands that compaction's a thing, and it might lose instructions if it doesn't encode them." [t3-code-broke-me.md @ 17:36] (interp: relevant for long-running instructions in AGENTS.md vs skills.)
- Steer vs queue follow-ups: "I don't like queuing, so I set my default to be steer". [t3-code-broke-me.md @ 18:00]
- Worktrees default: "I highly recommend that you spawn work trees because it just makes managing everything way easier when you're working in parallel". [t3-code-broke-me.md @ 29:16]
- Built-in PR babysitting: "instead of having your agent reinvent babysitting every time you ask for it, you can use a reliable method ... uses as little as a hundredth as much of your GitHub API rate limits". [t3-code-broke-me.md @ 30:09] (interp: a case where a deterministic tool replaces a skill/prompt.)
- Computer use: not built in yet; can pass the Codex app's computer-use MCP to Claude. [t3-code-broke-me.md @ 37:17]

### Inbox / attention model (basis of the later catchup skill)
- "the sidebar is an inbox. Every time you open a thread, the goal should be to close it. Close can be you merge the change ... answer the question ... the thing isn't needed anymore." [t3-code-broke-me.md @ 15:41]
- "You don't archive threads, you settle them." Snooze to later; shift-click bulk settle; auto-settle when idle (default 3 days; he set 7 "because I want my inbox to get full so I'm forced to deal with it"). [t3-code-broke-me.md @ 16:42, 24:30]
- Working section: "If the thing is working, get it out of my face. Don't bother me until it's ready." Command-enter sends in background. [t3-code-broke-me.md @ 19:27]
- Auto-settle on PR merge, per-thread opt-out. "Why do you need the thread anymore if the code is merged? Get it out of my face." [t3-code-broke-me.md @ 20:37] (Dec 24 video says this sometimes loses stuff; see section 4.)
- "spatial awareness": goal is restoring the sense of where things are. [t3-code-broke-me.md @ 21:11]
- Critique of ChatGPT app sidebar: "It's impossible to know what to do here." [t3-code-broke-me.md @ 14:46]

### Harness observations
- Supported harnesses listed: "Codex, Claude, Cursor, Grok, Open Code, Anti-Gravity, Muse Code, and Pi all built in directly", plus an ACP registry (Amp, Cline, Copilot). [t3-code-broke-me.md @ 4:50] "Wout for building a ton of the integrations around Pi and Orchestrator V2". [t3-code-broke-me.md @ 40:33] (interp: pi is a first-class harness inside T3 Code, relevant to the user's pi usage.)
- Multiple instances per provider with different auth/home/env to rotate accounts. [t3-code-broke-me.md @ 5:38] Recommends "CLI proxy" for multiple subs. [t3-code-broke-me.md @ 5:38]
- Remote: `npx t3 serve`, Tailscale, T3 Connect tunnel (free, 3 devices). "T3 Connect ... more stable than SSH, especially on mobile." [t3-code-broke-me.md @ 10:03-13:45, 21:45]
- Claude Code's own remote feature dismissed: "the Claude Code or Codex mobile apps ... just do not work for this." [t3-code-broke-me.md @ 12:52-13:00]
- Anthropic product direction criticism: "Quad Code's trying to be for work, not for code, which is obnoxious." [t3-code-broke-me.md @ 38:49]
- Codex desktop app was his daily driver in early 2026 until performance degraded and source stayed closed. [t3-code-broke-me.md @ 0:00-1:19]
- Triage: `npx t3 triage` hands context to Claude Code or Codex; "over 80% of the issues people have can be successfully resolved just by running this one command". [t3-code-broke-me.md @ 34:17] (interp: a built-in debug-myself entry point is a pattern worth copying for kit support.)
- Attachments are also written to disk so agents can use the bytes (not just see the image). [t3-code-broke-me.md @ 34:17]
- Agents can render HTML visualizations in-app ("at least 10 times a day"). [t3-code-broke-me.md @ 21:45]

### Skills / MCP / context
- MCP bloat critique: "Normally, these are full of bloat and really weird syntax, but the Apify MCP was trivial to set up and isn't wasting a bunch of tokens like all the others do." [t3-code-broke-me.md @ 3:43] (sponsored; but the principle is token-lean MCPs.)
- File-upload skill: "I have a file upload skill and my agents know about that and then they can use that to embed." Reason: the GitHub CLI "can't upload images" for agents' knowledge. [t3-code-broke-me.md @ 35:03]
- No AGENTS.md guidance in this video.

### Cost and usage
- Usage tab reads usage from any connected environment, including a Claude Code terminal run in a loop; can schedule a follow-up message for when limits reset. [t3-code-broke-me.md @ 23:02-23:52]
- Honest cost note: "T3 code will use your usage just as fast as you would get it burned through Claude or Codex directly. But, you'll be firing off so many more threads that you'll feel your usage burning faster". [t3-code-broke-me.md @ 38:29]
- T3 Code text-generation (titles, commit messages) can use a configurable cheap harness/model/effort. [t3-code-broke-me.md @ 24:30]
- Default session: he is on "Codex on GPT-6-1 medium ultra-fast". [t3-code-broke-me.md @ 6:07]

### Model selection (2026-10-29)
- Almost none; the model list above is a demo prompt, not an endorsement. He is using GPT-6.1 on Codex at medium as his daily thread at this date (vs. Opus/Astra in later videos). [t3-code-broke-me.md @ 6:07]

### Disagreements / reversals
- T3 Code self-description: "for many, many months, T3 Code was just the open source worst alternative" vs. later strong claims. [t3-code-broke-me.md @ 0:19]
- Auto-settle on merge was a feature he defended ("Why do you need the thread anymore ...") then on Dec 24 admits "I've also now lost a little bit of stuff when that happens". [t3-code-broke-me.md @ 20:37; if-you-have-a-claude-sub-watch-this.md @ 7:45]

---

## Cross-video takeaways (this group)

- Route by trait, not by rank. Opus 5.5 is the thorough, paranoid, order-following writer/verifier for provable work (migrations, ports, Windows); Fable 5.2 is the creative, lazy-ish, premise-challenging model for unprovable problems and for breaking review loops with a ship-it call; Neon (Gemini 4) for performance/deletion/chase-the-benchmark; Astra 6.3 as default driver from Dec 11. [i-think-i-figured-it-out.md @ 35:45; holy-sht-theyre-back.md @ 20:37]
- Review loops: Opus keeps finding more and applies all feedback, so cap loops (3 to 5) and give a ship-it model (Fable) the final say; also use several different models because "only Neon saw the thing that was going to be really bad or only Astra called out this thing that could have made it way simpler." Judge reviewers on false-claim rate (Astra and Carbon over-report or invent). [if-you-have-a-claude-sub-watch-this.md @ 11:34, 26:14; progress.md @ 4:03; holy-sht-theyre-back.md @ 5:17]
- AGENTS.md/CLAUDE.md: near empty, general preferences and negative guardrails only; skills hold workflows, are triggered by a one-line description of when to run, and carry their own permission grants and a fixed output shape. "Skills are workflows." [my-new-favorite-skill-is-effortless.md @ 17:00] Guidance files alone did not stop test slop; he added monitoring and CI "stakes". [coding-isnt-about-code-anymore.md @ 39:01]
- Skill design checklist from `catchup` (interp, distilled): turn repeatedly typed prompts into skills; description = trigger phrase only; pre-authorize the exact destructive actions and add one hard "never"; clean up only by recorded handle; evidence-gated default (choose continue when borderline); fixed 4-part plain-English receipt; unattended friendly (settle last, leave unsettled on failure). [my-new-favorite-skill-is-effortless.md @ 8:33-13:37]
- Hill-climb with your own history: audit agent history for failures, convert them into repeatable evals that include skills/tools/system prompt/AGENTS.md, confirm they fail, iterate to a perfect score, then trim context while holding the score; commit evals. [if-you-have-a-claude-sub-watch-this.md @ 34:18-35:47] His own bench methodology: real PRs, rank one-shot and post-feedback, judged by other models, track cost and wall time, trust it over vendor benchmarks. [holy-sht-theyre-back.md @ 10:28-12:46; progress.md @ 2:32-3:33]
- Effort: default Opus 5.5 to high (medium if cheap enough, never max, low is poor); max overthinks and Fable 5.2 scores worse on max than xhigh; wants to learn where low/medium suffice via evals. [i-think-i-figured-it-out.md @ 7:39-8:24; if-you-have-a-claude-sub-watch-this.md @ 35:47]
- Gardening: make the repo fast and legible for agents (dev server, CI, release, cache TTL), delete low-value tests and AI junk, add cheap CI metrics as "stakes", and root-cause weeds by asking the authoring agent why. [coding-isnt-about-code-anymore.md @ 32:47-42:40]
- Cost lens: subscription value beats API price; token price is misleading; measure cost per task and wall time; /goal and max effort burn tokens badly; define a numeric bar in mega-prompts and label swarm PRs for cleanup. [i-think-i-figured-it-out.md @ 2:50; holy-sht-theyre-back.md @ 10:28; if-you-have-a-claude-sub-watch-this.md @ 18:27-19:33]
- Volatility warning: model opinions flipped within weeks (OpenAI models "lose track of reality" on Nov 13, then "my new most trusted model" on Dec 11; Anthropic models "the least pleasant in that set" on Dec 11). Encode traits and the testing method in kit docs, not model rankings. None of these videos cover local models (Qwen) or pi beyond pi being a supported T3 Code harness; transferable points: harness-level data loss looks like hallucination, Haiku-class models for bulk pattern-matching not coding, keep always-on context minimal. (interp) [i-think-i-figured-it-out.md @ 22:35; holy-sht-theyre-back.md @ 21:49, 10:55]
