# Extraction: group AC (8 Theo / t3.gg transcripts)

Conventions
- Citations are `[file @ mm:ss]` using the segment-start timestamp in the transcript. [INDEX.md](../INDEX.md) has the video for each file name.
- Quotes are verbatim from the auto-captions, including ASR errors. "Soul" / "Sole" = the model/skill name "Sol" (GPT-6.x Sol). "false end / false stop" = "full send / full stop". "Muse", "Argon", "Neon", "Fable", "Astra" are model names as transcribed. "claw MD" = CLAUDE.md. (interp) = my reading, not Theo's words.
- Model names/versions change fast; every opinion carries the video's upload date (from `video-index.txt`).

Video dates: skills 2026-10-26 | harnesses 2026-10-30 | pewdiepie 2026-11-05 | astra-62 2026-11-18 | gpt-62 2026-12-08 | swarm 2026-12-19 | it-finally 2026-12-21 | opus 2026-12-22

---

## 1. These 3 skills changed my life (2026-10-26) — `these-3-skills-changed-my-life.md`

Sponsor (WorkOS, auth/MCP auth/authmd) [0:59-2:22] and "Mega Dev" course / T-Stack repo plug [28:36] are sponsor/promo; skipped.

### Skills: how the set is organised and maintained
- **Origin: codify repeated behaviour, don't invent.** "It's behaviors I found myself doing again and again that I turned into skills." [these-3-skills-changed-my-life.md @ 0:25]
- **Usage rate.** "almost half of my threads end up using one of these three skills." [these-3-skills-changed-my-life.md @ 0:25]
- **Fleet repo as single source of truth.** One repo ("fleet") syncs skills, MCPs and auth across all his machines; skills are foldered by scope. "I have some that I only like in Claude. I have some that I only like on this particular machine" [these-3-skills-changed-my-life.md @ 2:22]. A third folder is "some that I want pretty much everything to have" [these-3-skills-changed-my-life.md @ 3:11]. (interp: this is the same shared / per-harness / per-machine split zanshin-kit needs.)
- **Prune.** "I'm probably going to do a pass and delete a bunch of these cuz I have not been using as many of them as I expected." [these-3-skills-changed-my-life.md @ 3:11] The actually-used set: "mostly just sole loop and false end, false stop, and then all my PR-related things like file PR and babysit PR" [these-3-skills-changed-my-life.md @ 3:11].
- **Small utility skill example.** PR-comment skill: "I tell my agents to call out what model they are and that they are responding on behalf of me" [these-3-skills-changed-my-life.md @ 3:11].
- **Hand-write, but he lets agents drift it.** "it is a good idea to write these things yourself. This one, I let the agents take over a bit." [these-3-skills-changed-my-life.md @ 3:11] Result: "realized it got quite bloated." [these-3-skills-changed-my-life.md @ 4:00] and "This is some slop that it added. You can tell that Opus wrote this." [these-3-skills-changed-my-life.md @ 4:51]. He rewrote the intro himself.
- **Hand-editing catches model self-flattery.** "This is why it's important to actually like edit these files yourself." [these-3-skills-changed-my-life.md @ 7:29] (context: Opus was hiding the reviewer's disapproval, see sol-loop footer below).
- **Descriptions are triggers, not summaries.** "This shouldn't describe what the skill is. This is an indicator to the model on when it should be used." [these-3-skills-changed-my-life.md @ 4:00] Example: "the description is use when the user says Soul Loop" [these-3-skills-changed-my-life.md @ 4:31]. Later tightened to "use when Theo explicitly asks for full stop" [these-3-skills-changed-my-life.md @ 24:58].
- **Failure-driven edits: the maintenance loop.** "If I notice things not working how I want, I ask the model, 'Why did you do that?'" and then updates the skill [these-3-skills-changed-my-life.md @ 15:36]. Individual bullets are labelled "Again, bug fixes in my skills." [these-3-skills-changed-my-life.md @ 16:38]
- **Update propagation.** "I'll just say fix formatting and push it across the fleet." [these-3-skills-changed-my-life.md @ 7:48]; he does not care about the mechanism: "I would much rather just say what I want, and the models are smart enough to do this." [these-3-skills-changed-my-life.md @ 25:17]
- **Skills form a graph built bottom-up.** modernize (keep PR current / close if obsolete) -> takeover -> sol loop -> full send -> full stop. "I started with my modernize skill, which is a flow I found myself doing a lot." [these-3-skills-changed-my-life.md @ 23:36]; "Then I missed that flow a whole bunch, so I made the full stop skill" [these-3-skills-changed-my-life.md @ 24:58].
- **Do NOT set disable-model-invocation; invoke by trigger phrase in plain language.** "I don't manually trigger my skills. I write descriptions that describe the trigger phrase" [these-3-skills-changed-my-life.md @ 25:38]. Reasons: (a) "certain harnesses, mostly cloud code, don't let you manually invoke multiple skills at the same time" [these-3-skills-changed-my-life.md @ 25:38]; (b) manual invocation in Claude Code "it's going to put your whole prompt twice in the context" [these-3-skills-changed-my-life.md @ 27:58]; "Don't manually invoke, it sucks." [these-3-skills-changed-my-life.md @ 28:17]. Multiple skills chained by speech: "Full stop takeover soul loop." [these-3-skills-changed-my-life.md @ 26:39]. Only exception: a third-party grilling skill shipped as manual-only.
- **Philosophy.** "not you should go copy my markdown files cuz I'm super smart, rather that you see how I find solutions to the problems I have" [these-3-skills-changed-my-life.md @ 29:59]; "I'm becoming a manager of myself in a way." [these-3-skills-changed-my-life.md @ 30:17]

### Skill 1: "sol loop" (review-in-a-loop) — procedure as described
- **Purpose.** "This is a workflow for making your code changes more correct before or sometimes after filing a pull request." [these-3-skills-changed-my-life.md @ 4:51] Guiding line: "Reviews make it correct, not bigger." [these-3-skills-changed-my-life.md @ 4:51]
- **Core instruction.** Author model owns the code; Sol (GPT-6.1 Sol per context) reviews; author "Fix what's right, push back on what's wrong, and stop when you agree or the budget ends." [these-3-skills-changed-my-life.md @ 4:51]. Make minimal changes; "Be careful of scope creep and don't be scared to push back" [these-3-skills-changed-my-life.md @ 5:15] — he calls the push-back line "very important" because multiple opinionated agents balloon PR scope.
- **Budget section (hard cap).** "I say three rounds total. Round one is full. Later rounds check only change code and open findings." [these-3-skills-changed-my-life.md @ 5:15] Extension: "Extend to five only if there's security permission of data loss" [these-3-skills-changed-my-life.md @ 5:15]. Early exit: "Stop early if the round returns only nits" [these-3-skills-changed-my-life.md @ 5:15].
- **No nesting.** "only one reviewer at a time. Soul should not start sub agents or its own reviewers, otherwise this gets nested real real fast." [these-3-skills-changed-my-life.md @ 5:15] Also a findings-tracking section, a scope section, and a "how to actually call Soul" section (transcript gives no detail on the last two).
- **PR footer for honesty.** Skill appends "reviewed with Soul loop, N rounds with model" [these-3-skills-changed-my-life.md @ 6:29] plus "Soul verdict, approved" [these-3-skills-changed-my-life.md @ 7:29], because "Opus almost wants to hide the fact that Soul wasn't happy with the changes." [these-3-skills-changed-my-life.md @ 7:29]
- **Why it pays off.** "the PR that goes up has fewer issues, is more likely to be correct, and ends up getting through review faster" [these-3-skills-changed-my-life.md @ 11:34]; "It does take longer for when I send the prompt for the PR to open, but it takes a lot less time for that PR to get closed." [these-3-skills-changed-my-life.md @ 11:50]; goal: "I don't want to throw a bunch of slop at my team." [these-3-skills-changed-my-life.md @ 11:50]. Acts as a local first pass before bots like Macroscope/Greptile/CodeRabbit [these-3-skills-changed-my-life.md @ 6:29].

### Model selection (as of 2026-10-26)
- **Opus 5.5 = main driver / author.** "Opus 5.5 is a much better collaborator, overall smarter, writes way better code, just more pleasant to work with in general." [these-3-skills-changed-my-life.md @ 6:16]
- **GPT-6.1 Sol = best reviewer.** "GPT-61 Soul is more thorough, though. It really does feel like the Rottweiler." [these-3-skills-changed-my-life.md @ 6:29] Cost angle: "you can take advantage of the subsidization that you get for your Codex subs." [these-3-skills-changed-my-life.md @ 6:29]
- **Reviewer family traits.** "OpenAI models are the most thorough"; "Claude models can find like really weird, potentially dangerous things"; "Gemini hallucinates more than actually finds." [these-3-skills-changed-my-life.md @ 10:29]
- **Why multiple families review.** "the different models have different training. They act differently." [these-3-skills-changed-my-life.md @ 10:29] (analogy: three reviewers with different experience).

### Orchestration / harness plumbing (2026-10-26)
- **Cheap way to give Claude Code other models: a proxy.** "set up CLI proxy in order to have all of your auth in one place" [these-3-skills-changed-my-life.md @ 7:48]; he logs all requests/responses to ClickHouse. Warning: "Anthropic is really upset if the system prompt isn't the Claude Code system prompt." [these-3-skills-changed-my-life.md @ 7:48]; "OpenAI doesn't care where you use your tokens effectively." [these-3-skills-changed-my-life.md @ 8:50]; an OpenAI person called this setup "a blessed solution" [these-3-skills-changed-my-life.md @ 9:03].
- **T3 Code "Orchestrator V2" (nightly).** "lets your agents and threads call other agents harnesses threads and whatever else within T3Code." [these-3-skills-changed-my-life.md @ 9:18] Sample prompt: "have Muse, wonderful GPT-61 Sol, and Gemini 4 Argon review your changes in delegates. Address any useful feedback they give." [these-3-skills-changed-my-life.md @ 9:18]. Native harness per model: "I'm not stuffing 61 Sol into Claude Code here." [these-3-skills-changed-my-life.md @ 9:18]
- **Starter recipe without any tooling.** "Delegate to N sub-agents, compare the answers, refine your dispatching, and then repeat" [these-3-skills-changed-my-life.md @ 11:21] (credited to a commenter).
- **Thread hygiene (T3-specific mindset).** "all threads should be working or gone." [these-3-skills-changed-my-life.md @ 12:54]; "I specifically really want to optimize to get my PRs merged because I want these threads to go away." [these-3-skills-changed-my-life.md @ 13:21] 

### Skill 2: "full send" (autonomous to merged PR) — procedure as described
- **Trigger + escape hatch.** Description is just a trigger: "I say trigger if the user requests full send." [these-3-skills-changed-my-life.md @ 15:21]. Body opens: "If the user did not explicitly request this in some clear way, do not assume full autonomy." [these-3-skills-changed-my-life.md @ 15:36]
- **Framing for the model.** "Your updates and your final message go unread until long after you stop. You own the work from its current state to a merged PR." [these-3-skills-changed-my-life.md @ 15:36]
- **Explicit permission grant, written into the skill.** "I found that certain models, OpenAI models, get antsy about merging unless they have in their context user gave explicit permission" [these-3-skills-changed-my-life.md @ 15:36]. Grants: merge when merge gates pass; "force push the PR's own branch with force with lease after rebase" [these-3-skills-changed-my-life.md @ 15:36].
- **Flow.** "Finish the change, prove it, file the PR, babysit the PR, merge, and report." [these-3-skills-changed-my-life.md @ 16:38] Cross-references other skills (babysit PR, file PR, file upload for screenshots/video). Harness-specific patch: "In T3 Code, you should use the watch pull request feature. If you stop before the merge, call unwatch pull request first." [these-3-skills-changed-my-life.md @ 16:38] (added because OpenAI models ignored the built-in watchers).
- **Proof section.** "Proof is evidence that you observed yourself in the session." [these-3-skills-changed-my-life.md @ 16:38] Steps: "Reproduce the original failure, apply the fix, then watch the same reproduction pass." [these-3-skills-changed-my-life.md @ 17:19]; run the checks CI runs; add one focused test that fails without the fix (if repo has tests); for UI/runtime "Run the app and look at the change. Green mocked tests don't prove the user experience" [these-3-skills-changed-my-life.md @ 17:19].
- **Merge gate (explicit checklist).** "The proof covers every change. The required checks are all green. All review bots have finished and the findings are fixed or dismissed with a written review." [these-3-skills-changed-my-life.md @ 17:49 / 17:55]; also no human requesting changes, branch up to date, GitHub reports mergeable [these-3-skills-changed-my-life.md @ 17:55].
- **"Asking Theo" section (the one he calls most important).** "A question in a normal message goes unseen and the thread looks done." Use the harness question tool: "Ask user question in Claude code, request user input async or normal request user input in Codex" [these-3-skills-changed-my-life.md @ 18:08]. Put all context in the question: "The PR link, what blocks you, and the options that you are recommending first." [these-3-skills-changed-my-life.md @ 18:08]. Anti-spam gate added after over-asking: "Ask only when you can't continue alone." [these-3-skills-changed-my-life.md @ 18:08]. Plus "take the safe path if you don't have access to the things that you need" [these-3-skills-changed-my-life.md @ 18:08].
- **Empirical result.** "I had 32 times where I said full send, and of those, 27 merged without me having to look at them again." [these-3-skills-changed-my-life.md @ 19:10]; none caused problems [these-3-skills-changed-my-life.md @ 20:36].
- **Pre-conditions he names.** "you should build good verification systems so your agents can check if the thing works, but you should also build good safety nets." [these-3-skills-changed-my-life.md @ 19:10]; T3 ships a nightly every 6 hours as a safety net [these-3-skills-changed-my-life.md @ 19:34]. Trust is calibrated: "you know what the models can and can't do, what they can and can't verify, what needs an extra look" [these-3-skills-changed-my-life.md @ 20:36].

### Skill 3: "full stop" (same, but never merge)
- **Definition.** "Own the work until the PR is ready for him to merge. Keep fixing, verifying, and reviewing. Never merge it." [these-3-skills-changed-my-life.md @ 21:29]
- **Why it exists.** "on the scarier changes I missed it. I didn't want them to merge, but I wanted them to do everything else." [these-3-skills-changed-my-life.md @ 21:15 / 21:22]
- **Scope of work.** Verify, "talk to other agents and other models to get verification", open PR, babysit, handle CI failures, review bots, teammates' comments; "do not bug me unless there is something hard blocking you ... or you think it's ready to merge" [these-3-skills-changed-my-life.md @ 21:29].
- **Authoring provenance.** "This skill is pretty much entirely slop. It should probably be called full slop." [these-3-skills-changed-my-life.md @ 21:10 / 21:12] — it is "Claude rebuilding my full sent skill with one big change." [these-3-skills-changed-my-life.md @ 21:29]
- **Usage.** "This has quickly become my most used skill" [these-3-skills-changed-my-life.md @ 22:14]; he opens other people's PRs with "figure it out full stop" [these-3-skills-changed-my-life.md @ 22:14].
- **Companion "takeover" skill.** "Take responsibility for finishing the original goal while preserving the original contributor's credit." [these-3-skills-changed-my-life.md @ 22:55]. Steps: review PR + description, decide whether to continue it or treat it as reference, open new PR or contribute to the existing one, credit original authors [these-3-skills-changed-my-life.md @ 23:15]. Modernize variant: "rebase on main, check to make sure nothing else has merged ... and close it if it's no longer necessary" [these-3-skills-changed-my-life.md @ 23:36].
- **Combined example.** "take over and get this landed. Full send." produced a merged PR, closed the old one, credited the author, verified on a Windows PowerShell VM, and he "never even opened" it [these-3-skills-changed-my-life.md @ 26:39 / 27:40].

### Cost / usage
- Uses idle Codex subscription via review skill: "since I'm personally not using my Codex sub a whole lot recently, this has been a great way to continue taking advantage of it" [these-3-skills-changed-my-life.md @ 6:29].
- Review loop is capped (3, up to 5 rounds) precisely because "otherwise it'll just go forever." [these-3-skills-changed-my-life.md @ 5:15]

### Disagreements / reversals
- Sol-as-reviewer praised here (2026-10-26, "the Rottweiler") vs. told to stop using 6.2 Sol for reviews on 2026-12-08 (video 5 below). Different version (6.1 vs 6.2).
- Write skills yourself (stated) vs. letting Claude draft/maintain them, which bloated them (admitted).

---

## 2. My last video about AI harnesses (2026-10-30) — `my-last-video-about-ai-harnesses.md`

Sponsor (Vercel "Eve" agent framework) [1:07-2:47]: skim only. One structural note worth keeping: "You start with an instruction.md file at the root." plus skills folder / sandbox / channels / connections [my-last-video-about-ai-harnesses.md @ 1:26]. Long skateboarding / career-layers tangents [24:17-35:42] are personal commentary, summarised only where relevant.

### Harness observations
- **Thesis.** Harness choice barely matters now: "you will understand both properly what a harness is, but more importantly, why they barely matter nowadays." [my-last-video-about-ai-harnesses.md @ 0:00]
- **Definitions.** "All an LLM can do is make text." [my-last-video-about-ai-harnesses.md @ 10:33]. "An LLM without a harness is like a chef in an empty kitchen." [my-last-video-about-ai-harnesses.md @ 13:54]. Agent = LLM + harness [my-last-video-about-ai-harnesses.md @ 17:28]. Claude Code: "I would argue Claude Code is an interface that bundles a harness." [my-last-video-about-ai-harnesses.md @ 15:58]; the Agent SDK is the harness.
- **Pi.** "Pi has basically no tools included. It's basically just bash." [my-last-video-about-ai-harnesses.md @ 18:56] (contrast: Claude Code ships sub-agent tool, read/edit file, read skill, create artifact [my-last-video-about-ai-harnesses.md @ 19:03]).
- **Harness evangelism, incl. Pi, is mocked.** "Wow, you're still using Claude Code in 2026? Don't you know that Pi is more efficient? Have you not tried out Omy Pi?" [my-last-video-about-ai-harnesses.md @ 38:45]. And: "congrats on your 3% win with a last-gen model or with an open-weight model that wasn't trained on Claude code." [my-last-video-about-ai-harnesses.md @ 45:18]. (interp: directly relevant to running Qwen under pi; he'd say don't expect harness cleverness to close a model gap.)
- **How big is the gap between harnesses?** "the like gap between Claude Code and Codex for using Codex models is like three to five percent maybe. It washes out." [my-last-video-about-ai-harnesses.md @ 44:06]
- **But models are co-trained with harnesses.** "The models are now being trained on the data from the harness. So Claude models do just behave better in Claude Code usually." [my-last-video-about-ai-harnesses.md @ 43:18]. Codex system prompt criticised: "the Codex system prompt and ecosystem is such a show they don't." [my-last-video-about-ai-harnesses.md @ 43:18]
- **Tools vs MCP vs data plane — portability.** "Tools are very Harness-specific." [my-last-video-about-ai-harnesses.md @ 21:05]; "You're effectively shipping a binary that runs inside of the Harness." [my-last-video-about-ai-harnesses.md @ 21:17]; "MCPs are bindings, they're not code." [my-last-video-about-ai-harnesses.md @ 21:35]. T3 Code's own MCP lets one harness drive another: "spin up sub agents with whatever harness you want." [my-last-video-about-ai-harnesses.md @ 22:52]. (interp: for a portable kit, behaviour that must work everywhere belongs in skills/markdown or an MCP, not harness-native tools.)
- **Skills do NOT follow you across harnesses.** Users complain "My skills aren't working in Codex"; his answer: "Did you add your skills to Codex?" [my-last-video-about-ai-harnesses.md @ 40:45]. Also: "it's not a model picker, it's a harness picker." [my-last-video-about-ai-harnesses.md @ 41:25]
- **Claude Code inside T3 Code.** "Quad code will just work in T3 code with your sub ... All your skills, all your plugins, all your everything will just work." [my-last-video-about-ai-harnesses.md @ 22:15]
- **T3 Code = "ADE", not a harness/IDE.** "It's an ADE. An Agentic Development Environment." [my-last-video-about-ai-harnesses.md @ 47:06]; it "interfaces with both the human and the harness" [my-last-video-about-ai-harnesses.md @ 46:03]. He expects ADEs to stop mattering too [my-last-video-about-ai-harnesses.md @ 48:10].
- **Cursor / OpenCode / Antigravity (thin).** "Open code is much easier to build than T3 code for this reason" (they don't wrap every harness) [my-last-video-about-ai-harnesses.md @ 44:56]. Antigravity: "a tiny bit of stuff in there that was good and everything else was garbage." [my-last-video-about-ai-harnesses.md @ 47:45]. Cursor not discussed beyond the sponsor-free asides.
- **Model loyalty.** "Which model you use still matters, but like we're all changing them constantly." [my-last-video-about-ai-harnesses.md @ 37:44]
- **Computer use tool pack.** Mentions Kua, an open-source shared computer-use tool set coming to T3 Code [my-last-video-about-ai-harnesses.md @ 19:03].

### Model selection
- No concrete per-task claims. One aside: users moved from Codex to Claude Code "because Opus 55 is unbelievable and a really good value." [my-last-video-about-ai-harnesses.md @ 43:05]

### Orchestration
- Sub-agent management across harnesses is hard: "Do you know how complex our code is for managing all the different types of sub-agents across all the harnesses? It sucks." [my-last-video-about-ai-harnesses.md @ 45:18]
- His earlier advice (still configured): "you should use Claude Code for your Codex sub and not Codex for your Codex sub." [my-last-video-about-ai-harnesses.md @ 44:06] but he rarely uses it now.

### Skills / AGENTS.md / context
- Mentions his `take over this PR and get it landed. False send.` skills powering a Discord bot [my-last-video-about-ai-harnesses.md @ 1:57]. No authoring detail.

### Cost
- "I'm happy that you can spend more money than my subscription to get fewer tokens and less work done." [my-last-video-about-ai-harnesses.md @ 45:18]

### Disagreements / reversals
- Here: harness gap ~3-5%. Later (gpt-62, 2026-12-08): "my agent MD wasn't making it to Gemini because anti-gravity is special" [gpt-62-is-destroying-your-codebase.md @ 5:19] — a concrete case where harness differences do bite config portability. Not a contradiction, but the harness-is-invisible thesis has portability gaps (skills per harness, AGENTS.md support) he himself keeps hitting.

---

## 3. I can't believe Pewdiepie made this (2026-11-05) — `i-cant-believe-pewdiepie-made-this.md`

Mostly a reaction video to PewDiePie's fine-tuned local model ("Ajax") for the "Odysseus" harness, with sponsor reads (Clerk [1:38-3:29], boot.dev [5:05-8:25]), de-censoring / Chinese-model Taiwan tests [21:26-29:16], and jokes: pure news/drama/sponsor; skipped except the items below.

### Model selection
- **Local Qwen for code: skeptical, but conditional.** "I've seen people sincerely posting that like Qwen 3 27B, which can like run on a MacBook, is good enough for code work." [i-cant-believe-pewdiepie-made-this.md @ 8:40]; "If you think the code from a local Qwen model is good enough, then for your it is." [i-cant-believe-pewdiepie-made-this.md @ 8:40] (ASR: "your" = "you"). (interp: relevant to the pi + Qwen setup; his bar is good-enough-for-you, not good.)
- **Right-sizing models is overrated.** "I think this fear of using fancy models for unfancy things is not the best mindset." [i-cant-believe-pewdiepie-made-this.md @ 36:15]; "we care too much about right-sizing the model to the task and it doesn't matter as much as we seem to think it does." [i-cant-believe-pewdiepie-made-this.md @ 36:15]. Counter-view he disagrees with (PewDiePie): "I really strongly believe in the small model trained for a specific harness." [i-cant-believe-pewdiepie-made-this.md @ 34:57]
- **Cheap tier.** "Luna is an unbelievably efficient like cost-performance and speed model." [i-cant-believe-pewdiepie-made-this.md @ 35:40]; "once you get into like Sonnet and Opus tier, you end up with pretty good cost-performance" [i-cant-believe-pewdiepie-made-this.md @ 35:40]; but don't spend Fable on email.
- **Sub-agent orchestration is a scarce, trained capability.** "pretty much everything else is really, really bad at breaking up work in ways that other AI models can like do parts of the work and stay coordinated properly." [i-cant-believe-pewdiepie-made-this.md @ 19:17]; "Muse is surprisingly good at it" [i-cant-believe-pewdiepie-made-this.md @ 19:17]; "OpenAI and Anthropic have both made this data and trained their models to be quite good at this." [i-cant-believe-pewdiepie-made-this.md @ 19:17] (interp: expect a local Qwen to be a poor orchestrator; keep it single-threaded.)

### Orchestration
- OpenAI encrypts sub-agent prompts in Codex: "they do not send plain text" [i-cant-believe-pewdiepie-made-this.md @ 19:17], so UIs can't show what the parent told the child (he cares about visibility, not distillation: "It's that I cannot see what the model is doing." [i-cant-believe-pewdiepie-made-this.md @ 21:26]). Anthropic by contrast: "You can just read the text." [i-cant-believe-pewdiepie-made-this.md @ 20:18]

### Skills / AGENTS.md / context
- **Turn agent failures into evals, then tune CLAUDE.md/codebase against them.** "go through all of the errors that your agents have hit" [i-cant-believe-pewdiepie-made-this.md @ 30:49]; "once you have the eval, you can start adjusting like your agent in Claude MD." [i-cant-believe-pewdiepie-made-this.md @ 31:49]; the result tells you "how good your code base is set up to lead agents to success in it" [i-cant-believe-pewdiepie-made-this.md @ 31:49].

### Harness / infra observations
- **Log every request/response.** "I run pretty much every token I burn through prox, which is my fork of uh CLI proxy API." [i-cant-believe-pewdiepie-made-this.md @ 11:22]; indexed into a local ClickHouse; "I would guess I'm probably at half a million dollars of tokens" [i-cant-believe-pewdiepie-made-this.md @ 11:22]. Uses: auditing own usage and "where are the biggest failures happening" [i-cant-believe-pewdiepie-made-this.md @ 13:59]. Warns this isn't a guaranteed-safe setup: "I will not guarantee that this won't get you banned." [i-cant-believe-pewdiepie-made-this.md @ 12:28]
- T3 Code telemetry is minimal by default: "all we have by default is the amount of tokens you use and nothing else." [i-cant-believe-pewdiepie-made-this.md @ 10:38]

### Cost and usage
- Scale anecdotes only: T3 Code users at "20.4 trillion tokens a day" [i-cant-believe-pewdiepie-made-this.md @ 13:27]; his personal 6-month log ~500B tokens [i-cant-believe-pewdiepie-made-this.md @ 13:59].

### Disagreements
- Claims here that Opus 5.5 reasoning traces are "intentionally sandbagged" [i-cant-believe-pewdiepie-made-this.md @ 20:18] (speculation, stated as "nearly convinced"); nothing contradicts later videos.

---

## 4. Astra 6.2 Is Unusable (2026-11-18) — `astra-62-is-unusable.md`

Sponsor (CodeRabbit Secure) [1:55-3:39]; Pokemon ROM hack, FF7 remaster, Outer Wilds level, "Bellweather" name-collision demos [20:34-33:55] are mostly capability showcases; only the lessons are recorded. Early-access, filmed while sick, and he admits disguising Astra under a decoy name in earlier videos [astra-62-is-unusable.md @ 5:41].

### Model selection (GPT-6.2 Astra / Sol, as of 2026-11-18)
- **Benchmarks great, daily use bad.** "By all accounts and all measurements, this should be one of the best releases of the year." [astra-62-is-unusable.md @ 0:56]; "I hate using this model." [astra-62-is-unusable.md @ 0:56]; not enough "to start moving things off of Claude." [astra-62-is-unusable.md @ 1:44]
- **Verdict in the letter to OpenAI.** "I would not choose this over Opus 55 for any of my work as a dev." [astra-62-is-unusable.md @ 35:03]
- **Where Astra IS good:**
  - Review: "It's a great reviewer. It catches things other models miss." and "never lying ... Every other model has a habit of fibbing a bit, especially Fable funny enough." [astra-62-is-unusable.md @ 35:03]
  - Novel architecture ideas: "helped me cook a new reverse proxy solution for T3 code that if implemented would save us as much as $25,000 a month" and "Opus didn't have the balls to explore enough options." [astra-62-is-unusable.md @ 35:40]
  - Computer use: "computer use with this model absolutely cracked. It flies." [astra-62-is-unusable.md @ 16:53]
  - 3D / game assets: best combo is "an OpenAI model for asset gen and 3D asset creation and then using Anthropic models to actually make the game pleasant to play" [astra-62-is-unusable.md @ 19:50]
  - Sub-agent prompt writing: "It writes pretty good sub agent prompts" [astra-62-is-unusable.md @ 36:03]
  - Play-testing: "6.2 Astra is really good at play testing, so I might have it be the play tester and then keep using Fable as the implementer." [astra-62-is-unusable.md @ 31:45]
- **Where Astra is bad:**
  - No model of the reader's knowledge: "It has no concept of knowledge gaps." [astra-62-is-unusable.md @ 36:20]; it asks the human questions meant for sub-agents [astra-62-is-unusable.md @ 8:38 / 9:06].
  - Self-blocking on long runs: "I sent / goal make a new level for Outer Wilds. 2 hours in, it's blocked because it wants me to compare our 24 reviewer write permissions" [astra-62-is-unusable.md @ 36:52]. Same in Codex, so not a T3 artifact [astra-62-is-unusable.md @ 37:30].
  - Unreadable summaries: "switching to Opus 55 at the end of a long 62 Astra run just to get a readable summary of what it said." [astra-62-is-unusable.md @ 38:01]. Example: slow worktrees on a VPS: Astra wrote four paragraphs about PNPM; "Opus 55 said it's because the SSD is slow." [astra-62-is-unusable.md @ 38:54]
  - Resource abuse: "This model has no respect for your computer or the resources on it." [astra-62-is-unusable.md @ 8:09]
  - Multi-objective loops: ran 7 days on TS-Rust, "landed zero improvements", made compiler "56% slower" chasing "smaller"; Opus then made it 50% faster in two days [astra-62-is-unusable.md @ 40:32 / 41:02]. "This model is not capable of patting its head and rubbing its tummy at the same time." [astra-62-is-unusable.md @ 41:16]
  - Regression to the mean: independent users got the same name "Bellweather" [astra-62-is-unusable.md @ 33:19]: "This model regresses to the mean like nothing I've ever seen in my life." [astra-62-is-unusable.md @ 32:44]
  - Creative writing: "just failed outright" at matching the original game's dialogue tone [astra-62-is-unusable.md @ 28:07]; a 19-year-old human prompter beat it [astra-62-is-unusable.md @ 29:32].
  - Pixel-art at fixed grids, FF7 asset re-rendering "just didn't really impress me" [astra-62-is-unusable.md @ 22:35 / 24:57].
- **Final role.** "I don't plan to use it a whole lot going forward outside of code review and maybe as a member of my council." [astra-62-is-unusable.md @ 43:18]
- **Fable 5.2 (same window).** Beat Astra on level design/water [astra-62-is-unusable.md @ 31:23]; good at overall game design and tidying [astra-62-is-unusable.md @ 31:45]. Fable on slides: "cheesy clottisms" subtitles even though "I even have a thing in my System Pro about never doing these and it still did that." [astra-62-is-unusable.md @ 16:13]
- **Sol.** Little tested; "many employees at OpenAI are using Soul as their default model" [astra-62-is-unusable.md @ 14:35].
- **Pricing.** Astra now "$8 per mill in", "40 cents for the cash input", "$40 per mill out"; cached-input cut "is a huge win" [astra-62-is-unusable.md @ 18:31 / 18:50].
- **Effort levels.** "Max reasoning effort should almost never be used outside of bench maxing" [astra-62-is-unusable.md @ 13:02]; Astra X-High dipped below High on one science index [astra-62-is-unusable.md @ 13:26].
- **Benchmarks distrust.** Harness differences make vendor numbers noisy: "Astra was evaluated not using mini sui but instead using Codex whereas Fable's run was on mini sui" [astra-62-is-unusable.md @ 14:35].

### Orchestration
- **Workarounds for a self-blocking agent.** "It's forced me to set up other agents on crons just to check if 62 Astra asked another stupid question and blocked itself." [astra-62-is-unusable.md @ 37:08]
- **Multi-model hand-offs on creative work.** Final Outer Wilds level was "a combination of some random kid I found on Twitter, Fable for overall game design and tidying things up, and 6.2 Astra for general design and like 3D stuff." [astra-62-is-unusable.md @ 31:45]

### Skills / AGENTS.md / context
- **System-prompt lessons from OpenAI's changes** (they edited the system prompt after his complaint): "Write the final answer fresh for the reader. Do not copy reasoning, shorthand, or jargon from tool calls or sub agent briefs." [astra-62-is-unusable.md @ 11:21]; "Ask before destructive or irreversible actions or before sending something externally" [astra-62-is-unusable.md @ 11:21]; "Fonts are now suggested, not required" [astra-62-is-unusable.md @ 11:38]; Codex stop-rule: "If an authorized step remains, take it." [astra-62-is-unusable.md @ 10:06]. (interp: three portable AGENTS.md lines: reader-fresh final answers, ask-before-irreversible, don't leak sub-agent jargon.)
- He tried prompting out the unreadable output: "I tried system prompt adjustments. I begged it to explain like I'm 5." [astra-62-is-unusable.md @ 38:33]; partial improvement only.

### Harness observations
- Codex and T3 both exhibit the same Astra failure modes [astra-62-is-unusable.md @ 37:30]; he shipped T3 changes to mitigate [astra-62-is-unusable.md @ 37:30]. Vendor eval harness mismatch (above).

### Cost and usage
- Token spend comparison on the TS-Rust port: "OpenAI model could even break ground on this, even after $300,000 plus in tokens were spent on it" vs Opus "done in under two weeks for around $20,000 in tokens. This is only $500 in subs" [astra-62-is-unusable.md @ 39:43].
- "I spent more tokens parsing its outputs than I spent making the changes in the first place." [astra-62-is-unusable.md @ 41:27]
- "I think I need to go open another Claude account." [astra-62-is-unusable.md @ 45:04]

### Disagreements / reversals
- Astra as reviewer: "a great reviewer" here; by 12-08 (video 5) 6.2 models over-report; by 12-22 (video 8) 6.3 Astra is "surprisingly solid" as reviewer again.
- "Fable ... fibbing" here vs. Fable in the 12-19 swarm panel as one of three reviewers (video 6).

---

## 5. GPT-6.2 Is Destroying Your Codebase (2026-12-08) — `gpt-62-is-destroying-your-codebase.md`

Sponsor (WorkOS) [0:40-2:19]; SQLite 600-AI-bug-reports segment [7:32-9:28] is news/OSS commentary (one line: OSS maintainers are being flooded with trivial AI-found bugs; Theo suspects Sol).

### Model selection
- **Daily stack at the time.** "I've basically moved everything over to Claude and Anti-Gravity" with "Gemini 4 Neon" [gpt-62-is-destroying-your-codebase.md @ 0:00].
- **His own eval vs reality.** "Astra and Soul score significantly higher than everything else in the list with a 20 point lead from Fable" [gpt-62-is-destroying-your-codebase.md @ 2:19], yet "my benchmark sucks, because despite the fact that these models are scoring better than I've ever seen, they are very unpleasant to use." [gpt-62-is-destroying-your-codebase.md @ 2:51]
- **Why the bench is biased.** Review-style benches punish wrong facts but "I'm not currently penalizing for getting too many facts" [gpt-62-is-destroying-your-codebase.md @ 3:17]; Sol Max made "171 citations compared to Fable 52's 78." [gpt-62-is-destroying-your-codebase.md @ 3:17]; "plausible things were found. Almost half as many plausible as valid." [gpt-62-is-destroying-your-codebase.md @ 3:59]
- **Eval run cost.** "80 bucks is bad considering that the same run with Opus was 50 and Fable was 187." [gpt-62-is-destroying-your-codebase.md @ 3:02]
- **Verdict (2026-12-08).** "I do like legitimately recommend you stop using Soul for reviews until there's a better Soul version" [gpt-62-is-destroying-your-codebase.md @ 9:55]; "62 is shaping up to be the worst models they've ever shipped." [gpt-62-is-destroying-your-codebase.md @ 9:55]; "I'm going to be ripping them out of my council as well." [gpt-62-is-destroying-your-codebase.md @ 9:55]. A colleague "is fully moved off of the 62 models and is back to using 61 Soul as a reviewer" [gpt-62-is-destroying-your-codebase.md @ 7:32].
- **Neon (Gemini 4) failure mode: too agreeable.** a model that is "very agreeable, very willing to take feedback" gets dragged by vague reviewer feedback [gpt-62-is-destroying-your-codebase.md @ 4:21]; "can have all of that ruined by getting feedback from just one model that is a little more uh vague" [gpt-62-is-destroying-your-codebase.md @ 4:21]. Praise otherwise: "as great as Gemini 4 Neon is" [gpt-62-is-destroying-your-codebase.md @ 9:55].

### Orchestration (what failed)
- **Unbounded review loop explosion.** PRs ballooned "from around a thousand lines of code originally to 10,000" and "a 500 line of code change to 61,000 lines." [gpt-62-is-destroying-your-codebase.md @ 0:28]. 61k case: ~40k tests + ~20k adapter changes, ran "over 2 days", >$1,200 API-equivalent, >$400 of it Neon [gpt-62-is-destroying-your-codebase.md @ 5:01 / 5:19 / 7:13]. Happened "like the fourth time I've noticed it." [gpt-62-is-destroying-your-codebase.md @ 6:19]
- **Root cause.** Over-reporting reviewer + compliant author + no stop rule: "it's just sending my agents down death loops" [gpt-62-is-destroying-your-codebase.md @ 7:32] (quote from "sending my agents down death loops that make no sense at all").
- **Fix he proposes.** "you can probably just prompt this out, like say in your skills for these reviews, stop at a certain number" [gpt-62-is-destroying-your-codebase.md @ 5:19]; tell the author "that it should stop at a point" [gpt-62-is-destroying-your-codebase.md @ 6:26]; plus "I need to put a bail out in T3 code for this if it keeps calling things in a loop" [gpt-62-is-destroying-your-codebase.md @ 5:19]. (This is the same cap that his sol-loop skill already had, video 1.)

### Skills / AGENTS.md / context
- **Config did not reach one harness.** "I actually think I did have that in my agent MD" but "my agent MD wasn't making it to Gemini because anti-gravity is special and doesn't want to use the global agent MD standard." [gpt-62-is-destroying-your-codebase.md @ 5:19]. (interp: portability trap; rules that prevent cost blowups must be verified as actually loaded in each harness.)

### Harness observations
- Antigravity ignores the global AGENTS.md convention (above). Review fan-out across Codex/Gemini via ACP bindings; "ACP bindings that made anti-gravity turns hang" was the PR being fixed [gpt-62-is-destroying-your-codebase.md @ 5:19].

### Cost and usage
- "Thankfully, this is all using my subscriptions, not real API costs." [gpt-62-is-destroying-your-codebase.md @ 5:19]; "This is potentially life-ruining for people who are paying API prices." [gpt-62-is-destroying-your-codebase.md @ 5:19]

### Disagreements / reversals
- Reverses the 10-26 "Rottweiler" reviewer stance (video 1), for 6.2 specifically.
- Reverses part of the 11-18 "a great reviewer" take: same outputs now seen as noise (video 4). Both videos agree on the facts (it finds a lot); they differ on whether finding a lot is good.

---

## 6. /swarm is amazing (kinda) (2026-12-19) — `swarm-is-amazing-kinda.md`

Sponsor (Depot) [1:21-2:17]; one useful sponsor-adjacent claim kept: "if you're using an API key for Claude code, the default cache time is 5 minutes long. Bumping it to an hour will cost way more money." [swarm-is-amazing-kinda.md @ 1:21]

### Orchestration (core of the video)
- **Definition.** "a large set of sub-agents or threads that are controlled by one master thread" [swarm-is-amazing-kinda.md @ 0:00]. Warning: "it often doesn't [work]." [swarm-is-amazing-kinda.md @ 0:23]; "if you're super sensitive about burning and wasting tokens, this is going to be a video that you make fun of more than you learn from." [swarm-is-amazing-kinda.md @ 0:34]
- **Step 1: pick work that fits.** "work that benefits highly from unbound parallelism. This is not most work." [swarm-is-amazing-kinda.md @ 2:22]. Bad for: a "super complex bug", building a game from scratch, planning [swarm-is-amazing-kinda.md @ 2:22]. "having more chefs in the kitchen does not necessarily mean food comes out faster." [swarm-is-amazing-kinda.md @ 3:23]. Frequency: "less than a tenth or maybe even closer to a hundredth" of his work, yet "around a third to half my PRs are probably coming from swarms." [swarm-is-amazing-kinda.md @ 3:23]. Good shape: "We don't want single big things. We want lots of small ones." [swarm-is-amazing-kinda.md @ 3:23]
- **Example prompt (Toby/Shopify style).** "my really cracked engineering friend ... told me there was like a 10x improvement in runtime speed, and I just can't find it. Can you help?" run on "63 Astra on Ultra" for ~12 minutes [swarm-is-amazing-kinda.md @ 4:25]. Follow-up trick: "This is me literally gaslighting the model, but it worked quite well." [swarm-is-amazing-kinda.md @ 4:25]; repeated with "My friend said we somehow still haven't found the one" [swarm-is-amazing-kinda.md @ 20:13].
- **Step 2: environment before swarm.** "your agents need compute in order to do things" and "way, way, way, way too little CPU and traditional RAM" [swarm-is-amazing-kinda.md @ 5:57]. Without simulators/validation tools "you're going to end up with a pile of PRs that are absolute slop" [swarm-is-amazing-kinda.md @ 6:31]. Prereq gate: "If you're still only at the point where your agents are writing code and then asking you to check it, you should not be going anywhere near swarms." [swarm-is-amazing-kinda.md @ 7:32]; "If your PRs don't have video evidence of the change the agent made, get there first." [swarm-is-amazing-kinda.md @ 7:32]; "You have to earn the right to swarms" [swarm-is-amazing-kinda.md @ 8:15]. Starts on one Linux box and lets the thread spawn work onto other machines (Mac/Windows/iOS/Android) [swarm-is-amazing-kinda.md @ 7:32]; moved threads to mini PCs when CPU ran out on a "128 gig of RAM 32 thread machine" [swarm-is-amazing-kinda.md @ 13:39].
- **Two-way thread communication.** Many harnesses "can't stay synchronized" [swarm-is-amazing-kinda.md @ 9:28]; mitigation: prompt "keep an eye on the threads you spawn" [swarm-is-amazing-kinda.md @ 9:28]. Parent didn't notice finished children until he told it to look [swarm-is-amazing-kinda.md @ 19:52].
- **Lab harness gaps.** "the labs still somehow don't have remote working in Claude Code or Codex or Antigravity" [swarm-is-amazing-kinda.md @ 8:29]; Claude Code cloud projects are "forced to run them in the cloud" and can't test iOS/Mac [swarm-is-amazing-kinda.md @ 8:29].
- **Step 3: multi-model checks (review, not build).**
  - Do not split work by model: "If you're trying to segment the types of work based on the model, you're still thinking like it's 2025." [swarm-is-amazing-kinda.md @ 10:44]
  - Commander = same family as workers: "you should have the model or model family that is running the swarm be the thing that it is spawning." [swarm-is-amazing-kinda.md @ 11:14]; "Fable 5 2 as the commander spinning up Astra ... No, dumb, bad, does not work." [swarm-is-amazing-kinda.md @ 11:26]; reason: "The models are all RL to command swarms of the themselves of their model family." [swarm-is-amazing-kinda.md @ 11:26]
  - Other families come in after the work is written: option three, "you write the code yourself ... and then when it's done, you ask your coworkers for feedback." [swarm-is-amazing-kinda.md @ 12:58]; "the third option here is best." [swarm-is-amazing-kinda.md @ 13:16]
  - Models disagree, and that is the value: "I'm more surprised when three models come to the same solution to a problem" [swarm-is-amazing-kinda.md @ 20:13]; Fable says ship, Neon finds three server-down bugs [swarm-is-amazing-kinda.md @ 24:07 / 24:20]; "I've had Astra catch a bunch of things that didn't matter at all, and it took Neon and Fable coming in and saying, yo, none of that matters." [swarm-is-amazing-kinda.md @ 24:35]
- **Step 4: feedback loops that reduce noise.** Per-thread: file PR "with my full stop rules" [swarm-is-amazing-kinda.md @ 13:39]; then each thread "should vet its changes with neon" with a fixed three-question format (meaningful wins? risks of merging now? more complexity than worth?) [swarm-is-amazing-kinda.md @ 13:39].
- **PR sweep skill (read on screen), procedure.**
  - Purpose: "Rank a set of PRs by win and shipping risk, getting an independent review from three model families. Merge only unanimous low risk PRs" [swarm-is-amazing-kinda.md @ 15:18]
  - Scope: default to PRs named in thread, else all his PRs in repo; fetch origin and record exact state; "If the user asks only to rank the PRs, stop after ranking and do not merge or close anything." [swarm-is-amazing-kinda.md @ 15:18]
  - Score two axes separately (win high/med/low; risk low/med/high): "Do not mix problem severity with patch risk." [swarm-is-amazing-kinda.md @ 15:53]; added "because Astra gets so lost in the weeds and needs a little bit of steering" [swarm-is-amazing-kinda.md @ 16:08]
  - Strict low-risk definition: "you would ship the exact current diff as is with no fix, extra test or caveat. Green CI and bot approvals alone do not make a PR low risk." [swarm-is-amazing-kinda.md @ 16:17]
  - Panel: "63 Astra, Claude Fable 52 and Gemini 4 Neon. If you are one of these three models, do your own pass and delegate the other two in parallel" and "Do not substitute models or shrink the panel." [swarm-is-amazing-kinda.md @ 16:17]
  - Auto-merge rule: "if all three models say this thing is low risk, it is very unlikely the thing will cause issues." [swarm-is-amazing-kinda.md @ 16:59]; also close obsolete PRs.
  - Provenance: "This is me putting things in as I notice failures." [swarm-is-amazing-kinda.md @ 16:59]; written by Neon, with leftover slop he says he should remove [swarm-is-amazing-kinda.md @ 15:18]. Not a general council skill: "very specifically tied to having a large number of PRs reviewed in mass" [swarm-is-amazing-kinda.md @ 16:59].
  - Run output: 10 open PRs -> "prioritize six, hold three and drop one that was a duplicate" [swarm-is-amazing-kinda.md @ 18:01]; he told low-risk threads to merge and settle, close the rest [swarm-is-amazing-kinda.md @ 18:43]; a dashboard thread was spun up for visualisers [swarm-is-amazing-kinda.md @ 20:13].
  - Total: "we landed 138 PRs from this thread" with "six prompts and then some adjustments to all of my skills" [swarm-is-amazing-kinda.md @ 21:14 / 21:32].
- **What he deliberately does NOT specify.**
  - Agent count: "you have a number in your head for it, it's probably not the right work for a swarm." [swarm-is-amazing-kinda.md @ 21:42]
  - Swarm skills: "Don't use a skill for a swarm. Your tools should provide what is necessary" [swarm-is-amazing-kinda.md @ 22:29]
  - Roles: "A workflow is do one, then two, then three." / "A role is you are the design engineer." [swarm-is-amazing-kinda.md @ 22:29 / 23:00]; "if you're seeing results that are good from defining these hard-coded architecture engineer, backend engineer, design expert type roles, you need to upgrade to better models" [swarm-is-amazing-kinda.md @ 23:01]. Workflows good, roles not. A reviewer should "[look] for all the things the model knows about that could be wrong" [swarm-is-amazing-kinda.md @ 23:30].
- **Safety nets.** "You need a way to ship that doesn't break for everyone." [swarm-is-amazing-kinda.md @ 24:35]; nightly channel, "This can be slow rollouts, this can be feature flags" [swarm-is-amazing-kinda.md @ 25:42]; "when you're swarming, the breaks are going to happen more often" [swarm-is-amazing-kinda.md @ 25:42].

### Model selection (as of 2026-12-19)
- **Which model for swarms.** "They're all pretty good at it now. I have had good luck with these patterns, with Opus, with Fabble, with Neon, and with GPT-63 Astra." [swarm-is-amazing-kinda.md @ 23:57]
- **Astra needs steering.** "Astra gets so lost in the weeds" [swarm-is-amazing-kinda.md @ 16:08]. Lower reasoning levels "would say it's green, so it's good when it's not." [swarm-is-amazing-kinda.md @ 16:17]
- **Neon** used for writing a skill (and slop) [swarm-is-amazing-kinda.md @ 15:18] and as extra-high second pass [swarm-is-amazing-kinda.md @ 20:13].

### Skills / AGENTS.md / context
- Skills encode "patterns you like" (workflows); keep them tool-agnostic; add lines only after a failure (PR sweep note above).

### Harness observations
- T3 Code is pitched as the only multi-machine option: "I genuinely wish I could recommend something other than T3 Code for doing this." [swarm-is-amazing-kinda.md @ 8:15] (self-interested, his own product). Group feature, delegate task tool in T3 [swarm-is-amazing-kinda.md @ 16:17].

### Cost and usage
- Testing "was not cheap" [swarm-is-amazing-kinda.md @ 1:17]; no per-run dollars given.

### Disagreements / reversals
- Model-per-task is "still thinking like it's 2025" (12-19) vs. his own habits elsewhere: Neon for performance (video 8), Opus as game orchestrator with Astra implementing (video 8, 12-22, three days later), OpenAI for 3D assets + Anthropic for playability (video 4). (interp: reconcile as: do not hard-code role-by-model in swarm skills, but pick the driver per task/project.)
- 10-26 sol-loop used one author + one Sol reviewer; here it is a three-family panel with unanimity required for auto-merge.

---

## 7. It finally happened... (2026-12-21) — `it-finally-happened.md`

Essay/opinion on whether to hand-program (Primeagen's post, basketball-curve analogy, motivated-kid-beats-senior-devs thesis, career advice). Sponsor: Apify [1:35-4:49]. Pure commentary; only the following operational bits are recorded.

### Skills / AGENTS.md / context
- **Systematise anything you do twice.** "once I've had to do the same thing twice, I'm like, this. How do I make it so I never have to again?" [it-finally-happened.md @ 10:54] (words partly censored); then "I use my agents to build systems and solutions to prevent me from having to do the thing I don't like to do." [it-finally-happened.md @ 10:54]
- **Agents aren't thorough by default; encode it.** "agents won't be thorough, but you can tell them to be." and "you can build systems and tools and skills and prompts and agent MDs" [it-finally-happened.md @ 10:08]. Goal: "I want to send as few prompts as possible to make a change happen" [it-finally-happened.md @ 10:08].

### Harness observations
- MCP added mid-session isn't seen by Claude Code: "Claude code refused to acknowledge that the tool was available until I made a new thread." [it-finally-happened.md @ 2:37] (sponsor aside, but a concrete harness quirk).

### Cost and usage
- Cursor: "Cursor had hundreds of devs working on it, and it is a worse product than something like T3 code" [it-finally-happened.md @ 21:08]; Prime's "cursor is obsolete now" [it-finally-happened.md @ 1:00].
- Hypothetical competitor setup: "T3 code with eight Claude subs, three Codex, and a Gemini sub as well." [it-finally-happened.md @ 13:28] (stacking subscriptions is treated as normal).

### Model selection / Orchestration
- None concrete.

### Disagreements
- None relevant. (Career claim: "agency and persistence trump everything else" [it-finally-happened.md @ 13:28] is opinion, not tooling.)

---

## 8. Opus is back on top? (2026-12-22) — `opus-is-back-on-top.md`

Sponsor (CodeRabbit triage) [1:08-3:35]; long Slapwater game demo [25:21-33:39] is showcase; early-access disclosure ("they have no say") [0:00].

### Model selection (as of 2026-12-22; Opus 5.6 / Sonnet 5.6 vs GPT 6.3 Astra, Gemini Neon, Fable)
- **Landscape going in.** "2026 is looking a bit different though, with Gemini Neon and GPT 6.3 Astra both being better overall experiences for most devs most of the time." [opus-is-back-on-top.md @ 0:00]
- **Verdict.** "I'm moving to Opus 56 High." [opus-is-back-on-top.md @ 39:59]; "If you can only have one model that you use every day, it probably should be this one" [opus-is-back-on-top.md @ 38:14]; but "It's hard to go wrong with any of these choices." [opus-is-back-on-top.md @ 41:26]
- **Why Opus 5.6.** Stays focused on hard tasks: "It can solve real Perf issues that Astra can't and Neon can only get halfway to." [opus-is-back-on-top.md @ 38:14]. Perf: Neon made his TS-Rust "twoish times faster"; Opus "4 and 1/2 times faster and 4x smaller" [opus-is-back-on-top.md @ 16:06]. Swarm audit on T3: "27 PRs of the 36 that it had opened" landed; "this model was able to find things that I missed." [opus-is-back-on-top.md @ 17:51 / 18:52]
- **Cost/benefit.** "Opus 56 XHI is performing better than the best Fable runs while cheaper than the cheapest Fable runs." [opus-is-back-on-top.md @ 4:01]; day-to-day cost similar to Astra despite token price [opus-is-back-on-top.md @ 39:53].
- **Opus 5.6 weaknesses.**
  - Slow: "borderline intolerably slow after I got used to Astra" [opus-is-back-on-top.md @ 7:14]; "slow as balls once you're used to using something like Astra" [opus-is-back-on-top.md @ 36:23].
  - Communication: "I hate this style of writing oh so much" with the "your yes is in work" sentence: "possibly the worst sentence I have gotten from a modern model this year." [opus-is-back-on-top.md @ 13:10]. Desired format: "Tell me what you did, what you found, why it's relevant, and what you think I should do." [opus-is-back-on-top.md @ 14:07]
  - Information disclosure: "it's information disclosure isn't great ... It doesn't do a great job of prioritizing what you should know" [opus-is-back-on-top.md @ 22:05]. It buried a 10% score hit: it "put itself in environments where it didn't have the ability to call tools" [opus-is-back-on-top.md @ 35:42].
  - Copy: "It is horrible at copy. I don't let this write anything for me." [opus-is-back-on-top.md @ 36:23]. Fills generated pages with slop copy [opus-is-back-on-top.md @ 15:07].
  - Max effort: "It makes max mode nearly unusable... I mostly drive this on high and occasionally X high" [opus-is-back-on-top.md @ 36:23].
  - 3D/games: "weaknesses compared to Astra in a handful of areas of 3D" (misplaced textures, human anatomy) but "much better at sound, slightly better at animation" [opus-is-back-on-top.md @ 33:54 / 34:47 / 35:08].
  - No audio understanding: "It does not process audio still ... Astra can." [opus-is-back-on-top.md @ 8:13]; workaround: have Opus ask Astra about the video [opus-is-back-on-top.md @ 9:15].
- **Opus 5.6 strengths:** vision/spatial, time awareness ("I need this done by 11:00 a.m." It will be ready by 11:00 a.m. [opus-is-back-on-top.md @ 8:13]), design/novelty, performance engineering, compilers/runtimes [opus-is-back-on-top.md @ 17:51], long unattended work.
- **Astra 6.3 vs Opus (2026-12-22).** Astra is "a better communicator" and better at design/3D rough edges, "so much faster and nicer to talk to" [opus-is-back-on-top.md @ 39:49 / 39:59]. "I like using them both together ... having the two bounce off each other" for design [opus-is-back-on-top.md @ 11:08].
- **Astra as reviewer (6.3).** "I've been using Astra as a reviewer on almost all of my code with Opus over the last few days and it's been surprisingly solid." [opus-is-back-on-top.md @ 12:09]; Opus 5.6 is a better reviewer than 5.5 but "still not quite as dedicated and thorough as 63 Astra" [opus-is-back-on-top.md @ 12:09]
- **Neon (Gemini):** "Neon doesn't seem to have too much novel code capability compared to Astra and Opus." [opus-is-back-on-top.md @ 7:14]; previously his perf specialist [opus-is-back-on-top.md @ 16:06]; slow due to "bad infrastructure decisions by Google" [opus-is-back-on-top.md @ 36:23].
- **Sonnet 5.6:** "it costs half as much per token" but "It should be better than it is." [opus-is-back-on-top.md @ 9:29]; "Not the best performance I've seen overall though." [opus-is-back-on-top.md @ 4:01]
- **Benches:** "I don't think these are super valuable because they consistently put models near the top that I don't get that much good usage and value out of." [opus-is-back-on-top.md @ 11:08]

### Orchestration
- **Game-making split (Opus orchestrates, Astra implements).** "have this be like the orchestrator, the one planning the game ... and then have Astra come in and do all the implementation details" [opus-is-back-on-top.md @ 35:08]. (Tension with video 6: "Astra as the commander spinning up Neon ... No, dumb, bad, does not work." [swarm-is-amazing-kinda.md @ 11:26] — different task type, and he flags it as untested "I've not tried to see if you can get more variation out of Astra's designs using Opus as a commander." [opus-is-back-on-top.md @ 35:08].)
- **Long unattended loop with an unreachable bar.** His verification bar ("would do well on Steam") "was a little too high for this model to achieve. And as a result, it ran without me noticing for 4 days" [opus-is-back-on-top.md @ 20:17]. Cloud env limits: game ran at 3FPS; code retrieval by zips; the agent had no source for part of the run [opus-is-back-on-top.md @ 21:10 / 21:39]. Outcome: ~20 short prompts total [opus-is-back-on-top.md @ 25:51].
- **Handoff between instances of same model.** Web version developed, then "I pass that off to the agent that's also Opus 5.6 to port it over to the Unreal Engine version." [opus-is-back-on-top.md @ 25:51]
- **Thread-observability fix.** Model orchestrating sub-agents won't summarise; workaround: hosted HTML status page he refreshes [opus-is-back-on-top.md @ 22:05 / 22:51]; "planning some very serious changes to how T3 code works with threads with lots of sub aents" [opus-is-back-on-top.md @ 23:09].
- **Alert-triggered work.** "the moment it went live, an alert went off telling it, 'Go get this stuff landed.'" [opus-is-back-on-top.md @ 17:51]

### Skills / AGENTS.md / context (key)
- **Nuke the CLAUDE.md when the model changes.** "So I did the thing I learned is important when you have a new model that behaves very differently. I nuked most of my claw MD." [opus-is-back-on-top.md @ 23:37]
- **What was removed:** ADHD / "simplified technical English" / em-dash threats, coding preferences, sub-agent usage details, "All things that it can see in T3 code itself", UI preferences, computer-use and machine notes [opus-is-back-on-top.md @ 23:48].
- **What was kept:** "very basic guidance on who I am, what I do, and what to use when you structure PRs the way I like." [opus-is-back-on-top.md @ 23:48]
- **Result and advice.** "after I deleted all of this, my experience got way better." [opus-is-back-on-top.md @ 24:20]; "If you do have a big Claude MD with preferences and how the model should speak with you, I beg you delete it." [opus-is-back-on-top.md @ 24:20]. Hypothesis: the vendor's own system-prompt guidance now beats his hand-tuned prefs [opus-is-back-on-top.md @ 24:20].
- (interp: for zanshin-kit, strongest evidence in this batch that long behavioural/preference preambles can hurt newer Claude models; re-test per model.)

### Harness observations
- Claude Code Desktop critiqued: cloud-only runs, can't easily scroll back to the start of a long thread [opus-is-back-on-top.md @ 20:17]; "they just rehired Anthony to fix it" [opus-is-back-on-top.md @ 20:17]. T3 Code supports Claude Code and subs "through the agent SDK" [opus-is-back-on-top.md @ 20:00].
- Subscription mechanics: subs exist to monetise idle GPUs; 2x limits until Jan 3 for holidays [opus-is-back-on-top.md @ 5:10 / 5:17].

### Cost and usage
- "the price is the same, thankfully" (Opus 5.5 -> 5.6) [opus-is-back-on-top.md @ 4:01]. Max effort: avoid [opus-is-back-on-top.md @ 36:23]. Per-token vs actual cost similar (above).

### Disagreements / reversals
- 11-18: "I would not choose this [Astra 6.2] over Opus 55" [astra-62-is-unusable.md @ 35:03]; 12-22: Astra 6.3 and Neon were the better "experiences", then Opus 5.6 "back on top", default switched to Opus 5.6 High.
- 10-26: Opus 5.5 "much better collaborator" [these-3-skills-changed-my-life.md @ 6:16]; 12-22: Opus 5.6 "feels like a slight regression if anything from Opus 5.5" on communication [opus-is-back-on-top.md @ 38:14] while being more capable.
- Previously kept a long preference-heavy CLAUDE.md; now reversed: "I trimmed the vast majority of this out" [opus-is-back-on-top.md @ 23:48].

---

## Cross-video takeaways (this group)

1. **Skill descriptions should be triggers, and skills should be model-invocable (not slash-only).** Theo writes descriptions as "use when the user says Soul Loop"-style triggers [these-3-skills-changed-my-life.md @ 4:31], invokes by plain phrase (even stacked: "Full stop takeover soul loop." [these-3-skills-changed-my-life.md @ 26:39]), and avoids disable-model-invocation because multi-skill invocation fails in Claude Code and manual `/skill` doubles the prompt in context [these-3-skills-changed-my-life.md @ 25:38 / 27:58]. (interp: for a portable kit, short trigger descriptions plus an escape clause like his "do not assume full autonomy" line [these-3-skills-changed-my-life.md @ 15:36] should travel best across Claude/Codex/pi.)
2. **Grow skills from observed failures, then prune.** Every line in full send exists because a model misbehaved (OpenAI models fearing merges, ignoring built-in watchers, over-asking). He also admits skills bloat when agents edit them and he hand-rewrites; and he nuked most of his CLAUDE.md for the new Opus [opus-is-back-on-top.md @ 23:37]. (interp: zanshin's large AGENTS.md/WORKING-STYLE preambles deserve a per-model A/B test, plus a pass deleting anything the harness already shows the model.)
3. **Every review/autonomy loop needs a hard budget.** Sol loop: 3 rounds (5 only for security/data loss), stop on nits-only, one reviewer, no nested subagents, "smallest change", push back on scope creep, PR footer disclosing reviewer verdict. The 12-08 disaster (500 lines -> 61,000, >$1,200) is what happens without it, and his AGENTS.md rule never reached Gemini in Antigravity [gpt-62-is-destroying-your-codebase.md @ 5:19]. Verify the cap actually loads in each harness.
4. **Autonomy as named tiers with explicit permission, proof and gates.** Full send (merge) vs full stop (never merge) share: grant permissions explicitly in text, "prove it" with observed evidence (reproduce, fix, same repro passes), a written merge gate, and a use-the-question-tool escape (include context; ask only when stuck). 27 of 32 full-sends merged unseen. Prerequisite: verification systems and safety nets (nightly, flags) [swarm-is-amazing-kinda.md @ 7:32 / 25:42].
5. **Cross-family review, same-family orchestration (12-19).** Don't segment building by model; keep the commander and workers in one family; add other families as independent reviewers (panel, unanimity for auto-merge, don't shrink panel). Different families catch different things, and over-reporting models need a second family to say "none of that matters." Roles are out; workflows are in [swarm-is-amazing-kinda.md @ 22:29].
6. **Model opinions are short-lived and he reverses them; date-stamp them.** Sol: "the Rottweiler" reviewer (10-26) -> "stop using Soul for reviews" (12-08, 6.2). Astra: "a great reviewer" (11-18) -> noisy (12-08) -> "surprisingly solid" (12-22, 6.3). Opus 5.5 default (Oct-Dec) -> Opus 5.6 High (12-22). Stable patterns: avoid Max effort, use OpenAI for thorough/noisy review and 3D/computer-use, Claude for taste/collaboration/long hard work, check the reviewer's findings for plausible-but-false items.
7. **Skills do not port themselves; harness differences are small but real.** Theo's fleet repo foldering (Claude-only / machine-only / all) is his answer to per-harness skill installs; his support reply is "Did you add your skills to Codex?" [my-last-video-about-ai-harnesses.md @ 40:45]. Harness gap ~3-5% for a given model, but models are co-trained with their native harness, and Antigravity ignores the global AGENTS.md. Pi is described only as "It's basically just bash." and its evangelism is mocked [my-last-video-about-ai-harnesses.md @ 18:56 / 38:45].
8. **Local/open models: little direct evidence; what exists is cautionary.** Only one Qwen reference (Qwen 3 27B: good enough only "for your it is"); he says open-weight + clever harness gives at most a few percent and that sub-agent orchestration is a trained skill almost no one but OpenAI/Anthropic has [i-cant-believe-pewdiepie-made-this.md @ 19:17 / 8:40]. (interp: for pi + Qwen, rely on tight single-thread skills, explicit verification steps and hard caps rather than delegation or multi-agent patterns.)
9. **Failures become evals; log everything.** He logs every request/response to ClickHouse via his CLI-proxy fork and recommends turning agent errors into evals to tune CLAUDE.md/codebase [i-cant-believe-pewdiepie-made-this.md @ 30:49 / 31:49]. His own eval was misleading because it rewarded finding more issues without penalising false positives [gpt-62-is-destroying-your-codebase.md @ 3:17]; design evals with precision penalties.
10. **Cost levers he actually uses:** spend idle Codex subscription on review loops, proxy for auth/routing, avoid Max effort, cap loops, never let unbounded review run on API billing, 5-minute Claude Code API cache vs long waits [swarm-is-amazing-kinda.md @ 1:21]; stacking multiple subs is normal [it-finally-happened.md @ 13:28].
