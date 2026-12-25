---
review:
  status: unreviewed
  notes: "AI-generated synthesis (Claude Code, Claude Opus 5.5) from auto-caption transcripts, a Gemini 4 Neon map and four Claude Sonnet extractions. Quotes and timestamps grep-checked against sources/; interpretation and zanshin-kit implications are not. Needs read + sources-checked."
---

# Theo Browne (t3.gg), Oct–Dec 2026: cross-checked findings

> **Audience:** the maintainer of zanshin-kit (portable skills plugin for Claude Code and Codex, also a pi extension).
> **Purpose:** decide what to adopt, test, or ignore from two months of Theo's practice, and which summary of it to trust.

Sources: 34 auto-caption transcripts in [`sources/`](sources/), listed in [INDEX.md](INDEX.md).
Citations are `[slug @ mm:ss]`, slug = filename without `.md`; a bare `[mm:ss]` refers to the last file cited.
Captions garble names: "Soul" is GPT-6.x Sol, "claw MD" is CLAUDE.md.
His opinions are dated and he says so: "this is how I feel about the models right now. When these came out, I felt different." [the-last-model-tier-list-of-2026-i-hope @ 7:21]
He speaks from T3 Code (his product), six or seven Claude subs and lab early access: one heavy user, not a benchmark.

---

## Most decision-relevant

1. **Codebase, then linters, then prose; global instruction files near empty.** Deleting most of his CLAUDE.md made Opus 5.6 better, by his account (c).
2. **Trigger-only descriptions are a control mechanism.** They stop skills firing unless named. Good for on-demand workflows; wrong for zanshin's ambient postures (c).
3. **Same-family execution, cross-family review, every loop capped.** His own bench found Opus got *worse* after taking cross-model feedback, which matters when Claude is the author (b).
4. **Hill-climb context:** mine history into evals, reach 100% on every model, then delete text while holding the score (d).
5. **Model names and effort levels are the highest-churn text in a skill.** He rewrote every skill when one reviewer model fell out (a).

---

## (a) Model selection over time

| Date | Default or verdict | Cite |
|---|---|---|
| 10-26 | Opus 5.5 writes; GPT-6.1 Sol reviews, "the Rottweiler". Next day: "I am almost exclusively using Opus 5.5" | [these-3-skills-changed-my-life @ 6:16, 6:29]; [the-hard-truth-about-token-spend @ 6:05] |
| 11-03 | Council: Opus 5.5, Muse Wonderful, 6.1 Sol; Gemini 4 Argon as unweighted "jester" | [agents-sucked-at-ui-until-today @ 7:25, 9:43] |
| 11-06 | "banned all Gemini models from landing code" | [how-claude-fixes-its-own-code @ 4:22] |
| 11-13 | "everything else is cope": Opus 5.5 for most work, Fable 5.2 for hard or unprovable work | [i-think-i-figured-it-out @ 0:53, 4:48, 35:45] |
| 11-13 | Gemini 4 Carbon: "Friends, don't let friends use Gemini" | [its-so-much-worse-than-i-thought @ 18:58] |
| 11-18 | GPT-6.2 Astra: "I would not choose this over Opus 55" | [astra-62-is-unusable @ 35:03] |
| 11-20 | **Reversal 1.** Neon "might be my favorite model right now" | [where-was-google-hiding-this @ 0:40] |
| 12-08 | "stop using Soul for reviews"; 6.2 models out of the council | [gpt-62-is-destroying-your-codebase @ 9:55] |
| 12-09 | Neon: 87k merged lines vs Fable 30k, Opus 13k | [i-think-im-addicted-to-neon @ 2:41] |
| 12-11 | **Reversal 2.** GPT-6.3 Astra "is now my default model", 90%+ of threads | [holy-sht-theyre-back @ 6:43] |
| 12-16 | S 6.3 Astra; A+ Neon; A Opus 5.5, Fable 5.2; C Sonnet 5.5 (title generation); 6.2 Sol "between a C or a D"; D Terra, Luna, Muse Wonderful; G Carbon, Grok; Haiku untiered, above Luna. "Opus has been replaced with Neon and Fable has been replaced with Astra." | [the-last-model-tier-list-of-2026-i-hope @ 4:48, 5:39, 8:30, 10:43, 11:53, 12:29, 18:13, 24:11, 26:43] |
| 12-22 | **Reversal 3.** "I'm moving to Opus 56 High", tipped by holiday 2x limits and T3 Code hiding latency; otherwise "I would probably be sticking with Astro" | [opus-is-back-on-top @ 39:59] |
| 12-24 | Opus writes; Neon and Astra review: "They shouldn't do more than three loops of reviews" | [if-you-have-a-claude-sub-watch-this @ 11:34, 28:16] |

Stable across the reversals:

- **Effort.** "Max is just garbage. Don't use it." [i-think-i-figured-it-out @ 8:20]. His one exception is someone "actively evalling against smaller reasoning efforts" [nobody-is-competing-with-anthropic @ 12:04]. Default is high ("occasionally X high") [opus-is-back-on-top @ 36:23], reviewers lower: "if it goes too hard, it will find too much" [stop-searching-for-the-perfect-model @ 23:07]. By 12-24 he calls the high habit a mistake, "low and medium are more efficient", and has an agent build evals to find where they suffice [if-you-have-a-claude-sub-watch-this @ 35:47].
- **Small models.** "Most things that Haiku is smart enough to do, Opus, Fable, Neon, Astra, and others are smart enough to write code to have it do it instead" [the-last-model-tier-list-of-2026-i-hope @ 17:00].
- **Traits over rank.** Opus 5.5 "does not stop unless it's told to"; "If you give it feedback, it will apply the feedback", so a 30-line PR "will become 1,000 plus" [i-think-i-figured-it-out @ 21:35, 30:49, 31:11]. His fix: "If you think this is a good idea, do it. Otherwise, suggest something else." [23:26–23:54]

He "rewrote all my skills, including my Soul loop skill, to no longer use 62 Soul" [the-last-model-tier-list-of-2026-i-hope @ 7:21]. Keep model names out of skill bodies.

---

## (b) Orchestration

- **One default, no routing.** "If you're trying to segment the types of work based on the model, you're still thinking like it's 2025" [swarm-is-amazing-kinda @ 10:44].
- **Same-family execution.** "Fable 5 2 as the commander spinning up Astra ... No, dumb, bad, does not work. ... The models are all RL to command swarms of ... their model family" [swarm-is-amazing-kinda @ 11:26].
- **Cross-family review.** Same-family review "feels like asking the same person at different times of the day" [stop-searching-for-the-perfect-model @ 5:49]. For: Opus in a scored council loop rose from 7.4 to 8.9 on average, partly from other models' feedback [12:17]; "only Neon saw the thing that was going to be really bad" [if-you-have-a-claude-sub-watch-this @ 26:14]. Against, from his own bench: "Opus actually ended up on average having worse results after addressing the feedback it got" [holy-sht-theyre-back @ 11:38], and 6.3 Astra still "reports a few too many things that are plausible but not necessarily true" [5:17].
- **Council and capped loops.** Three families score 1–10 until all give "9.5 out of 10 or higher" [stop-searching-for-the-perfect-model @ 9:28]. Sol loop: "three rounds total. Round one is full. Later rounds check only change code and open findings"; five only for security or data loss; stop on nits; one reviewer, no nested sub-agents [these-3-skills-changed-my-life @ 5:15]. Uncapped, a 500-line change became 61,000 lines and over $1,200 of API-equivalent [gpt-62-is-destroying-your-codebase @ 0:28, 5:19]. Gate on a score plus a tap-out, not on "no more feedback" [stop-searching-for-the-perfect-model @ 22:06]. A cap only works if it loads: "my agent MD wasn't making it to Gemini" [gpt-62-is-destroying-your-codebase @ 5:19].
- **pr-sweep.** Score win and shipping risk separately; "Green CI and bot approvals alone do not make a PR low risk"; merge only unanimous low-risk [swarm-is-amazing-kinda @ 15:18, 16:17].
- **Swarms** only for "unbound parallelism. This is not most work" [swarm-is-amazing-kinda @ 2:22], and only once PRs carry "video evidence" [7:32]. No personas: "A workflow is do one, then two, then three. A role is you are the design engineer." [22:29–23:00]
- **Worktrees and clean threads.** "I highly recommend that you spawn work trees" [t3-code-broke-me @ 29:16]. Extra context makes long loops "much more likely to stop early", so review runs in another thread [i-think-im-addicted-to-neon @ 6:46].

---

## (c) Skills, AGENTS.md and context

- **Triggers, not descriptions.** "This shouldn't describe what the skill is. This is an indicator to the model on when it should be used" [these-3-skills-changed-my-life @ 4:00]; "trigger this if the user says catch up or catch me up" [my-new-favorite-skill-is-effortless @ 8:52]. The point is control: "I do not want skills triggering unless I chose for them to trigger" [8:33]. He still avoids `disable-model-invocation`: Claude Code can't manually invoke several skills at once, and manual invocation puts "your whole prompt twice in the context" [these-3-skills-changed-my-life @ 25:38, 27:58].
- **Skills are scripts; globals near empty.** "Skills are scripts. You execute them once" [my-new-favorite-skill-is-effortless @ 17:18]; "your agent MD and Claude MD Global should be near empty if not empty" [16:48], leaving room for hard negatives [16:36]. Evidence: he "nuked most of my claw MD" and "my experience got way better" [opus-is-back-on-top @ 23:37, 24:20].
- **Codebase → linters → prose**, credited to "Lauren" (Lauren Tan, author of P Stack [stop-searching-for-the-perfect-model @ 1:00]): "The top spot is the code base. ... Then, static analysis ... then you bring in pros. That's when you start touching Claude MDs, Review MDs, Agent MDs. You start building skills." [how-claude-fixes-its-own-code @ 17:42, 17:55]. His repo AGENTS.md changes "because the repo itself changed" [40:20]. Guidance alone did not stop bad tests; a CI "stake" printing a metric into the PR did [coding-isnt-about-code-anymore @ 39:01, 41:05]. See the [Lauren Tan entry](../../library/lauren-tan-all-code-is-slop.md).
- **Lines that earned their place**, each added after a failure: explicit permission grants, because "OpenAI models, get antsy about merging" without them [these-3-skills-changed-my-life @ 15:36]; "Proof is evidence that you observed yourself" [16:38]; "Ask only when you can't continue alone", through the harness question tool [18:08]; clean up "strictly by the recorded handle ... Never by port, process name or pattern" [my-new-favorite-skill-is-effortless @ 11:22]; a fixed 15-second receipt [13:12].
- **Authorship.** He says write skills yourself ("You can tell that Opus wrote this") [these-3-skills-changed-my-life @ 4:51], yet his most-used skill, full stop, "is pretty much entirely slop" by Claude [21:10, 22:14], and Neon wrote pr-sweep [swarm-is-amazing-kinda @ 15:18]. The working rule is read and prune. "Take the lessons from this, not the markdown files" [my-new-favorite-skill-is-effortless @ 21:37].
- **Portability.** "Did you add your skills to Codex?" [my-last-video-about-ai-harnesses @ 40:45]. His `fleet` repo splits skills into all-harness, Claude-only and machine-only folders [these-3-skills-changed-my-life @ 2:22, 3:11].

---

## (d) The hill-climb method

1. **Keep and mine history.** Claude Code and Codex "trim your history to the last 30 days" [if-you-have-a-claude-sub-watch-this @ 24:21]. "Take all the failure cases you see popping up regularly and help me turn them into an eval" [34:18].
2. **Rebuild the real context**, "everything from the skills to the tools to the system prompt to the cloud and agent MD", and "confirm that they still fail" [34:34].
3. **Reach 100% on every model.** "Get a perfect score ... commit that, stabilize there, make sure all the models we care about get a perfect score" [agents-sucked-at-ui-until-today @ 28:38].
4. **Delete while holding the score.** "Delete as much as you possibly can from the descriptions ... a third the size it was before and still get a perfect score" [28:38]. Tool-description tokens fell 52%, 78% with tool search on [29:50]. Commit the evals [if-you-have-a-claude-sub-watch-this @ 35:47].

Caveats he reports: judge scores are noisy, "the same screenshot to the same model three times and get three different scores" [agents-sucked-at-ui-until-today @ 9:12]; telling judges the target may inflate scores [20:12]; a bench "not currently penalizing for getting too many facts" ranked 6.2 Sol highly while it wrecked PRs [gpt-62-is-destroying-your-codebase @ 2:51, 3:17].
Evals must penalize false positives.
For zanshin-kit: score each skill's trigger and output on Claude, Codex and the local Qwen, then run a deletion pass.

---

## (e) Where he is weak or dismissive

**Local and open models.**
On Qwen: "if your brain is that rotted that you think the code that Qwen 3 is putting out is good, that for you it probably is. If you think the code from a local Qwen model is good enough, then for your it is." [i-cant-believe-pewdiepie-made-this @ 8:40]. A reaction-video aside; no test shown.
"I have fully stopped betting on good open weight models" [if-you-like-open-models-im-sorry @ 2:03] rests on three things: 0.5% of T3 Code turns, with installs that ever tried one down from 16% to 6% [12:23]; open models losing points on perturbed public benchmarks while Opus 5.5 held [15:45]; and no open model staying "coherent with really long chaotic tasks and manage sub agents" [7:55].
The limits: he raises the "not a really representative sample set" objection and answers it with volume, more tokens a day than OpenRouter [13:52], but volume does not fix selection: T3 Code users are frontier-sub holders. He refuses to discuss the local community ("cesspit") [6:07] and runs no local agentic test in this window.
He credits GLM 5.3 Flash for staying "coherent on task" [10:05] and values open weights "as a lever for keeping prices low" [6:07].
His budget argument, a Claude sub over everything [i-think-i-figured-it-out @ 2:50], says nothing about privacy, offline use, or owning the stack.

**pi.**
"Pi has basically no tools included. It's basically just bash" [my-last-video-about-ai-harnesses @ 18:56] is a tool-inventory line beside Claude Code's sub-agent, read, edit and skill tools.
The mockery targets evangelists: "Don't you know that Pi is more efficient? ... It makes dumb models so much smarter" [38:45]; "congrats on your 3% win with a last-gen model or with an open-weight model" [45:18].
His 3–5% harness gap compares Codex models in Claude Code and Codex [44:06], not pi with a local model.
He grants that "Pi and OpenCode were legitimately better and much lower token usage" in early to mid 2025 [google-fixed-your-antigravity-sub-kinda @ 7:34], and that a model outside its trained harness "might perform slightly better, ... the same, ... slightly worse" [8:35].
One of his data points fits pi's bash-first design: Opus 5.5 and Fable 5.2 use read/edit tools "less than 1% of the time" and write scripts instead [if-you-like-open-models-im-sorry @ 23:14]. Untested for a local Qwen.

What transfers to a local setup: harness bugs can look like hallucination, as when Carbon lost line numbers through broken ACP bindings [progress @ 16:56]; and keep a weak model single-threaded, since sub-agent coordination is a trained skill [i-cant-believe-pewdiepie-made-this @ 19:17].

---

## (f) Gemini map vs Sonnet extractions

Gemini 4 Neon read all 34 transcripts in one pass ([gemini-map.md](gemini-map.md)); four Sonnet subagents read about eight each ([extractions/](extractions/)).
I grep-checked 15 claims.

| # | Claim | Gemini | Sonnet | Transcript | Right |
|---|---|---|---|---|---|
| 1 | 6.2 Sol, Haiku tiers | both D | Sol C/D, Haiku untiered (ab) | Sol "between a C or a D"; Haiku above Luna, no tier [the-last-model-tier-list-of-2026-i-hope @ 5:39, 18:13] | Sonnet |
| 2 | Tier headline (S, A+, A, C, G) | correct | correct | [4:48, 24:11, 12:29, 11:53] | both |
| 3 | "Opus replaced with Neon, Fable with Astra" | missing | present (ab) | [26:43] | Sonnet |
| 4 | The 3 skills: sol loop, full send, full stop | correct | correct (ac) | [these-3-skills-changed-my-life @ 0:00] | both |
| 5 | Other skills: leaving PR comments, file upload, catchup, pr-sweep, takeover, modernize | correct | correct | [3:11, 17:19]; [my-new-favorite-skill-is-effortless @ 8:52] | both |
| 6 | Avoiding `disable-model-invocation` | doubled prompt, no stacking | same, plus "unless I chose" (ad) | [these-3-skills-changed-my-life @ 25:38, 27:58]; [my-new-favorite-skill-is-effortless @ 8:33] | both; Sonnet keeps the purpose |
| 7 | Effort | "never Max, default High" as universal | Max exception, 12-24 low/medium shift (ad) | [nobody-is-competing-with-anthropic @ 12:04]; [if-you-have-a-claude-sub-watch-this @ 35:47] | Sonnet |
| 8 | Opus 5.6 switch | on merit, at 40:50 | conditional on 2x limits and T3 Code, 39:59 (ac) | [opus-is-back-on-top @ 39:59] | Sonnet |
| 9 | Hide target score from judges | "Tip" | "I might" (aa) | [agents-sucked-at-ui-until-today @ 20:12] | Sonnet |
| 10 | "Never let agents rewrite skills" (Gemini top-10, #8) | stated practice | full stop by Claude, pr-sweep by Neon (ac) | [these-3-skills-changed-my-life @ 21:10]; [swarm-is-amazing-kinda @ 15:18] | Sonnet; Gemini wrong |
| 11 | Qwen quote | "if your brain is that rotted" | "for your it is" (ac) | one sentence holds both [i-cant-believe-pewdiepie-made-this @ 8:40] | each half |
| 12 | Neon >50% of merged code | correct | correct (aa) | [i-think-im-addicted-to-neon @ 0:57, 2:41] | both |
| 13 | December review panel | Astra + Fable + Neon, no caveat | Astra over-reports; Opus worse after feedback (ad) | [holy-sht-theyre-back @ 5:17, 11:38] | Sonnet |
| 14 | pi-antigravity "caused Google bans" | as fact | "Google cracked down" (aa) | he relays crackdown reports and accepts them: pi-antigravity "was an attempt to work around some auth restrictions" [so-about-antigravity @ 4:58, 5:26] | both; Gemini firmer than the source |
| 15 | Codebase → linters → prose | correct, unattributed | credited to Lauren (aa) | [how-claude-fixes-its-own-code @ 17:27] | both |

Every Gemini quote I checked exists.
Its errors are compression errors: hedges become rules (7, 9), conditions drop out (8), one ranked recommendation contradicts the source (10), and nuances that cut against a headline vanish (3, 13).
The Sonnet extractions held on every claim checked, apart from one-segment timestamp offsets, but each sees only its group (ab never meets catchup), so none has the arc.
Use the Gemini map for the timeline and overview; check any Gemini *recommendation* against an extraction or the transcript before acting on it.

---

*This document was created with AI assistance (Claude Code, Claude Opus 5.5, cross-checking output from Gemini 4 Neon and Claude Sonnet) and has not been reviewed by the author. See [AI-DISCLOSURE.md](../../AI-DISCLOSURE.md) for how to interpret AI-generated content in this workspace.*
