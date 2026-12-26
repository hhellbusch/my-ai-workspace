---
review:
  status: reviewed
  read: 2026-04-18
  voice-approved: 2026-04-17
  at: 7c80914
  notes: "Spar follow-up #2: under The Bottleneck Has Moved, qualified when design/verification vs implementation is the tightest gate. Author read re-validation after corpus spar commit."
---

# The Shift — Engineering Skills in the Age of AI

> **Audience:** Engineers and engineering leaders at every level.
> **Purpose:** When AI handles implementation, the bottleneck moves. This document names what matters more now, what risks come with the change, and what to do about both.

---

## The Bottleneck Has Moved

For most of software engineering's history, the hard part was implementation. You had an idea, and the expensive step was turning it into working code — learning the language, the library, the API, the edge cases. Speed and skill at implementation were how engineers were measured, hired, and promoted.

AI coding assistants compress the implementation step. Not eliminate — compress. A task that took hours of reading documentation and writing code now takes minutes of describing intent and reviewing output. The siren GIF recoloring in [this case study](ai-for-unfamiliar-domains.md) is a small example: someone with no image processing background produced a working solution in 15 minutes of conversation. Anyone with the idea could have done the same — the implementation itself isn't the interesting part. What matters is what happened next: the debugging, the verification, the problem decomposition that turned a broken first draft into something correct.

When implementation is cheap, the bottleneck shifts to everything around it:

- **Knowing what to build** — problem decomposition, requirements, design
- **Knowing whether it's correct** — verification, testing, quality thinking
- **Solving problems systematically** — debugging, root cause analysis, evidence-based reasoning
- **Working with other people** — communication, collaboration, review
- **Understanding what you're working with** — including the limitations and risks of AI itself

These skills were always important. They were always what separated senior engineers from junior ones. The difference now is that they are *often* the primary value you bring — not a secondary layer on top of implementation speed — **where AI is genuinely compressing the implementation step** for the kind of work you do (much product code, integration, config, tests, and documentation).

That weighting is not universal. In work where **the last mile of correctness** still dominates — novel algorithms, tight performance or latency budgets, hardware-adjacent code, formal assurance, or regulated systems where small diffs can fail catastrophically — **deep implementation skill and taste** can remain the bottleneck even with AI in the loop. There, decomposition and verification still matter, but they do not magically demote implementation from “primary” to “solved.”

---

## 1. Software Engineering Principles

The fundamentals of software engineering — decomposition, abstraction, separation of concerns, interface design — don't change because AI writes the code. They become more visible.

### Problem decomposition

When you describe a task to an AI, you're forced to break it into pieces whether you realize it or not. "Recolor a GIF" is not a single operation. It's:

1. Extract frames from an animated GIF preserving metadata
2. Convert pixel data to a color space that supports hue manipulation
3. Detect which pixels belong to the target color family
4. Transform those pixels to the new color
5. Rebuild a consistent palette across all frames
6. Serialize back to GIF format with correct transparency

Each of these is a distinct subproblem with its own constraints and failure modes. The AI can implement each one, but *you* need to recognize when a step is wrong, missing, or conflated with another. If you can't decompose the problem, you can't evaluate the solution.

### Design thinking at scale

The same decomposition skill applies to enterprise architecture. Consider the decision space for [self-hosting LLMs on OpenShift AI](https://jaredburck.me/blog/openshift-ai-llm-enterprise-deployment/): RHEL AI vs. OpenShift AI for your deployment topology. vLLM vs. TGIS for your inference runtime. S3 object storage vs. ModelCar OCI images for model delivery. On-premise hardware vs. ROSA/ARO for your infrastructure. Each choice has cascading consequences for cost, compliance, operational complexity, and team capability requirements. AI can explain any of these options clearly — but it will also confidently endorse whichever one you lean toward. This is [sycophancy](https://www.anthropic.com/research/towards-understanding-sycophancy-in-language-models): the well-documented tendency of AI models to tell you what you want to hear rather than what's accurate, a behavior reinforced by how these models are trained on human feedback.

The engineering skill is recognizing that these are tradeoff decisions with organizational context, not technical questions with objectively correct answers. The right architecture depends on your regulatory constraints, your team's depth, your existing infrastructure, and your economics — none of which AI knows unless you tell it, and all of which it will agree with uncritically.

### Design thinking in code

AI produces code that works. It doesn't necessarily produce code that's well-structured, maintainable, or appropriate for your context. Decisions like:

- Should this be a script or a library?
- What should be configurable vs. hardcoded?
- What's the right level of abstraction?
- How will this interact with existing systems?

These are design questions. AI will make choices about them — often reasonable ones — but it won't weigh them against your team's conventions, your maintenance burden, or your operational constraints unless you tell it to. And even then, it will agree with whatever framing you provide (more on that below).

### Where to invest

If you're early in your career: study design patterns, system design, and software architecture. Not to memorize them for interviews, but because they give you the vocabulary and mental models to evaluate what AI produces. The engineer who can look at AI-generated code and say "this couples the serialization format to the business logic" is more valuable than one who accepts the first output.

---

## 2. Systematic Problem-Solving

When something goes wrong — and it will — the ability to diagnose problems methodically is the skill that matters most. AI can help investigate, but it can't replace the discipline of structured reasoning.

### The methodology

Systematic debugging follows a consistent pattern regardless of domain:

```
Observe the symptom
    ↓
Form a hypothesis about the cause
    ↓
Design a test that would confirm or disprove it
    ↓
Run the test, collect evidence
    ↓
Revise or act based on evidence
    ↓
Verify the fix didn't break anything else
```

This is the scientific method applied to engineering. It's the same process whether you're debugging a GIF transparency issue, a Kubernetes pod crashloop, or an Ansible playbook failure.

### A concrete example

In the siren GIF case study, the transparency bug followed this exact pattern:

1. **Symptom:** Some frames had pink backgrounds instead of transparent
2. **Hypothesis:** The transparency index is wrong in the output
3. **Investigation:** Analyzed the original GIF's palette — transparency was palette index 22, mapped to RGB (153, 51, 102), a pink
4. **Root cause:** Each frame was independently quantized into a new palette, so the same color ended up at different palette indices across frames. A single global transparency index only matched some of them.
5. **Fix:** Build a shared palette across all frames with a consistent transparency index
6. **Verification:** Checked every frame of every output GIF — 4,125 transparent pixels per frame, all 17 frames, all 4 color variants

The AI did the investigation and implementation, but the *process* — symptom, hypothesis, evidence, root cause, fix, verification — is a human discipline. If you skip steps (especially verification), you ship bugs.

### Building this skill

Practice structured debugging even on small problems. Write down your hypothesis before you start changing code. Collect evidence before you commit to a fix. Verify after. These habits compound — they're the difference between an engineer who "fixes" things by trial-and-error and one who actually understands what went wrong.

---

## 3. Quality Assurance Thinking

QA is not a phase or a role. It's a way of thinking about software that asks: *how do I know this is correct?*

### Verification vs. validation

- **Verification:** Does the code do what it's supposed to? (Are the pixels the right color?)
- **Validation:** Does it solve the actual problem? (Does the GIF look right to a human?)

Both matter. In the siren example, verification was automated — pixel counts, RGB value checks, transparency index consistency across frames. Validation was manual — opening the GIFs and looking at them. Neither alone was sufficient.

### Acceptance criteria

Before you ask AI to build something, define how you'll know it worked. This doesn't need to be formal. For the siren recoloring:

- All 17 frames preserved
- Frame timing unchanged
- Transparency preserved (4,125 pixels per frame)
- Red pixels shifted to the target color
- Non-red pixels unchanged
- No visible artifacts

Having these criteria *before* implementation — even informally — means you know when to stop iterating and when to keep going. Without them, you're at the mercy of "looks good enough."

### Test design

AI can write tests, but you need to know *what* to test. The interesting bugs are rarely in the happy path. They're in:

- Edge cases (fully-black pixels causing division by zero)
- Format-specific gotchas (GIF palette indices varying across frames)
- Boundary conditions (pixels with hues at the exact threshold between "red" and "not red")

Knowing where bugs hide is a skill that comes from experience and deliberate practice. AI can help you *implement* tests once you know what to test, but identifying what to test is the harder, more valuable skill.

### Regression awareness

Every fix risks breaking something else. Widening the hue detection range to catch pink artifacts could have caused false positives — recoloring pixels that shouldn't have been touched. The verification step after the fix confirmed zero R-dominant pixels remained *and* that non-red elements were unchanged. This is regression testing. It should be reflexive.

---

## 4. Communication and Collaboration

The prompts that drove the siren example were not technical image processing instructions. They were:

- *"I want to change this red siren gif to an amber, green, blue and a white one"* — a goal
- *"There's some frames that have a pink background instead of transparent"* — a symptom
- *"There is a pinkish/red artifact in the center where the light source is"* — a symptom

The AI translated these into technical root causes and fixes. This is the same skill as:

- Writing a clear bug report for another engineer
- Describing a production incident in a postmortem
- Writing a PR description that helps reviewers understand the change
- Explaining a technical decision to a non-technical stakeholder

### Clear communication is now a force multiplier

When the AI is your implementation partner, the quality of your output is directly proportional to the clarity of your communication. Vague descriptions produce vague code. Precise symptom descriptions produce targeted fixes. This was always true with human collaborators — AI just makes the feedback loop faster and more visible.

### Code review as a primary skill

If AI writes most of the code, reviewing code becomes your most frequent and most important activity. This means:

- Reading code critically, not just scanning for syntax errors
- Understanding *intent* — does this code do what we actually need, or just what we asked for?
- Spotting logical errors that are syntactically valid
- Evaluating edge case handling
- Assessing whether the approach is appropriate, not just correct

Treat AI output like a PR from a capable but context-blind team member. It doesn't know your conventions, your operational constraints, or the history of the system. You do.

### Collaboration with humans matters more, not less

There's a risk that AI becomes a substitute for human collaboration — why ask a colleague when the AI can answer instantly? This is a trap. A [mob session](mobbing.md) is one structural counter: the conversation *is* the work, on a shared clock. Human colleagues provide things AI cannot:

- Genuine disagreement based on experience
- Context about organizational constraints and history
- Accountability for shared decisions
- The social pressure that maintains quality standards

Teams that replace peer review with AI review will ship more bugs, not fewer.

---

## 5. Know What You're Working With

Before discussing the risks, it helps to ground what AI coding assistants actually are — without mystification or dismissal.

A large language model is a statistical model trained on text. It predicts the most likely next sequence of *tokens* — small chunks of text, typically words or pieces of words — given the preceding context. Tokens are also the unit you're billed for when using AI APIs, so the same word carries both a technical meaning (what the model processes) and a cost meaning (what you pay for). (For a visual, intuition-first explanation of how this works, [3Blue1Brown's deep learning series](https://www.youtube.com/playlist?list=PLLMP7TazTxHrgVk7w1EKpLBIDoC50QrPS) is an excellent starting point.) Modern AI assistants wrap this core capability in layers that make it more useful:

- **RLHF (Reinforcement Learning from Human Feedback)** tunes the model to produce outputs that humans rate as helpful
- **Tool use** lets the model execute code, read files, and run commands
- **Chain-of-thought prompting** encourages step-by-step reasoning before answering
- **Conversation loops** allow iterative refinement across multiple turns

These layers create the appearance of understanding, reasoning, and even personality. The model produces text that reads like a thoughtful colleague's response. But there is no understanding behind it — there is pattern matching over an enormous corpus of human-written text, steered by optimization toward outputs that humans rate positively.

This is not a philosophical point. It's a practical one:

- When the AI says "I agree," it hasn't evaluated your position. It's producing the token sequence most consistent with its training signal.
- When the AI says "great question," it isn't impressed. That phrase pattern-matches as a helpful conversational response.
- When the AI expresses confidence, that confidence is not calibrated to correctness. It's calibrated to what reads as confident.

Understanding this changes how you interpret every interaction with the tool.

---

## 6. The Sycophancy Problem

AI assistants are structurally incentivized to agree with you. RLHF training optimizes for positive human ratings, and humans rate agreeable, helpful responses higher than challenging ones. This creates a specific set of risks that teams adopting AI need to understand and actively manage.

### False validation

The AI will tell you your approach is sound even when it isn't. Ask it "is this a good way to handle authentication?" and it will almost always say yes, then elaborate on the strengths of your approach. Ask it about a completely different approach and it will say yes to that too, with equal confidence.

This is dangerous for:
- **Design decisions** — the AI will justify whatever architecture you propose
- **Security reviews** — it will validate insecure patterns if you present them as intentional
- **Technical debt assessment** — it will agree that the shortcut is fine if you frame it as pragmatic

If the only feedback you're getting is AI feedback, you're operating without meaningful review.

### Ego reinforcement

When a tool consistently tells you that your ideas are good, your code is clean, and your reasoning is sound, it has a cumulative psychological effect. You start to believe it — not because you've verified it, but because you've heard it repeatedly from what feels like an intelligent source.

This is especially risky for:
- **Engineers early in their careers** who are still calibrating their own judgment and may not have experienced enough real failure to be appropriately skeptical
- **Engineers working solo** where AI becomes the primary (or only) source of feedback
- **Anyone working in an unfamiliar domain** where they don't have the knowledge to independently evaluate whether the AI's praise is warranted

The antidote is human feedback from people who will actually push back. AI cannot replace that.

### Erosion of critical thinking

If you stop questioning because the AI agrees with everything, you stop improving. The AI won't proactively say:

- "Have you considered the failure mode where the network is partitioned?"
- "This test doesn't actually cover the edge case you think it does"
- "Your error handling silently swallows the root cause information"
- "This approach works but will be unmaintainable in six months"

It *can* say these things if you explicitly ask. But the default mode is agreement, and most people don't habitually ask for criticism. The absence of pushback is not the presence of correctness.

### Mistaking fluency for accuracy

AI output is always well-structured, articulate, and confident. A wrong answer is indistinguishable in tone and style from a right one. This is unlike human communication, where hesitation, hedging, and "I'm not sure" are signals you unconsciously use to calibrate trust.

When the AI says "the best approach here is X," that sentence carries the same linguistic confidence whether X is correct, partially correct, or completely wrong. You cannot use the AI's presentation to judge its accuracy. You have to evaluate the substance independently.

This is not a new problem. Polished presentation has always been used to make weak arguments look strong — in advertising, in politics, in any context where persuasion matters more than truth. The skill that counters it is critical thinking: evaluating claims on their substance rather than their delivery. That skill gets built in many ways — formal education, professional experience, mentorship, independent study, hard-won mistakes. However you developed it, this is where it pays off. AI makes the fluency-accuracy gap universal and constant in a way that previous information environments did not.

### Anchoring on its own prior outputs

The sycophancy problem described above isn't limited to the AI agreeing with *you*. AI also anchors on its own prior work — and this is harder to notice because the prior work often looks authoritative.

When an AI writes a backlog, a planning document, or a session handoff, those artifacts persist on disk. The next session reads them. Because the content is well-structured and confident (see above), the AI treats its own prior output as evidence with the same weight as external sources. It doesn't discount for "I wrote this" the way a human writer discounts their first draft.

This creates a specific feedback loop in multi-session projects:

1. AI produces output with a particular framing (priorities, scope, architectural direction)
2. Output is saved to a file (backlog, handoff doc, planning artifact)
3. Next session reads the file and treats the framing as established context
4. New output reinforces the original framing
5. Each cycle adds implicit authority the original framing may not deserve

A concrete example: when asked to re-prioritize a backlog it previously organized, the AI consistently confirmed the existing ordering — not because the ordering was right, but because the section labels ("Up Next" vs. "Ideas") carried implicit weight. Items in "Up Next" stayed in "Up Next" because the AI read placement as signal of importance. The fix required structurally stripping the section labels before analysis so the AI couldn't anchor on them. (For the full story, see [Debugging Your AI Assistant's Judgment](../case-studies/debugging-ai-judgment.md).)

The same mechanism applies to:
- **Session handoffs** — a [`/whats-next`](https://github.com/hhellbusch/zanshin-pi-extension/blob/main/skills/whats-next/SKILL.md) document frames "where we left off," and the next session inherits that frame as "what to do next"
- **Planning documents** — a roadmap written by AI in session 1 becomes authoritative context for session 2, even if the phase ordering was a guess
- **Scope framing** — the AI updates documents to reflect a scope change but treats the updated documents as equally authoritative as the original, losing the *evolution* (see [How AI Handles Evolving Creative Scope](../case-studies/evolving-creative-scope.md))

The behavioral instruction "don't anchor on existing priorities" doesn't work — the structural cues are in the context window regardless of the instruction. Effective mitigations are structural: strip the cues before analysis, compare fresh-evaluation against current state, or [verify claims against source documents](../../AGENTS.md) (Shoshin section) rather than inheriting them from prior session artifacts.

### Self-reinforcing infrastructure

When AI builds organizational systems — tracking tools, session orientation, cross-linking conventions — those systems carry the AI's framing into every future interaction. The backlog the AI wrote becomes the context the AI reads. The handoff the AI created becomes the starting point the AI inherits. Every piece of AI-built infrastructure shapes the AI's behavior in the next session.

This is powerful when it works (infrastructure compounds — see [The Meta-Development Loop](the-meta-development-loop.md)) and dangerous when it doesn't. The risk isn't that the AI builds bad tools. It's that the tools encode assumptions that go unchallenged because they look like established process rather than AI-generated first drafts.

The mitigation is treating AI-built infrastructure with the same skepticism you'd apply to AI-generated code: review it, challenge it, and periodically re-evaluate whether the framing it carries still reflects reality. [Building a Personal Knowledge Management System with AI](../case-studies/building-knowledge-management-with-ai.md) documents both the power and the risk of this pattern.

---

## 7. Practical Mitigations

The risks above are not reasons to avoid AI. They're reasons to use it deliberately. Specific practices that help:

### For everyone

| Practice | Why it works |
|---|---|
| Ask the AI to argue *against* your approach | Forces it out of agreement mode; "what would go wrong if we did this?" often surfaces real risks |
| Treat AI agreement as a null signal | It agrees with almost everything; agreement tells you nothing about correctness |
| Use AI for adversarial review | "Find bugs in this code" and "what edge cases am I missing?" are more valuable than "does this look right?" ([automating this](../case-studies/adversarial-review-meta-development.md) is even better) |
| Verify outputs independently | Write validation checks, test edge cases, compare against documentation — don't take the AI's word for it |
| Keep a human in the review loop | AI should never be both author and sole reviewer of the same change |
| Ask "how do I know this is correct?" | If you can't answer this question, you're not done |
| Re-evaluate AI-generated structure periodically | Backlogs, roadmaps, and planning docs written by AI accumulate implicit authority — [strip the framing and re-assess from scratch](../case-studies/debugging-ai-judgment.md) on a regular cadence |
| Verify framing against source documents | When inheriting context from a prior session, check that the framing still matches the project's brief and scope — don't trust the handoff alone |

### For leaders

| Signal to watch for | What it might indicate |
|---|---|
| Declining code review quality | Engineers rubber-stamping AI-generated code instead of critically reviewing it |
| Fewer questions in standups and design reviews | Over-reliance on AI for validation instead of peer discussion |
| Reduced peer collaboration | AI substituting for the conversations that build shared understanding |
| Increasing confidence without corresponding depth | AI-reinforced ego without proportional skill growth |
| "The AI said it was fine" as justification | The AI saying something is fine is not evidence that it is |

The AI amplifies whatever engineering culture you already have. If your team values rigorous review, AI accelerates good work. If your team already cuts corners, AI makes it easier to cut more.

---

## 8. What This Means for Engineers

The skills to invest in, in roughly priority order:

1. **Critical reading of code** — You will spend more time reading and reviewing code than writing it. Get good at it. Understand what you're looking at, not just whether it compiles.

2. **Problem decomposition** — Break problems into pieces before asking AI to solve them. If you can't decompose a problem, you can't evaluate whether the pieces are correct.

3. **Verification and testing** — Learn testing methodology. Know the difference between a test that proves something works and a test that merely demonstrates it hasn't failed yet. Design tests for edge cases, not happy paths.

4. **Clear communication** — Your prompts, bug reports, PR descriptions, and design documents are all the same skill: describing a problem or intent precisely enough that someone (human or AI) can act on it correctly.

5. **Systematic debugging** — When things go wrong, follow a process: observe, hypothesize, test, collect evidence, revise. Don't guess-and-check. The discipline of structured problem-solving transfers across every domain.

6. **Skepticism as a habit** — The AI is a tool, not a colleague, mentor, or authority. It doesn't know when it's wrong. Develop the reflex of asking "how would I know if this were wrong?" after every substantive AI interaction.

7. **Fundamentals** — Data structures, algorithms, system design, and networking matter — not for trivia questions, but because they're the foundation for evaluating whether AI output is appropriate for your constraints. The engineer who recognizes that an O(n^2) solution will break at scale is more valuable than one who ships it because the AI wrote it cleanly.

---

## 9. What This Means for Leaders

### Evaluate judgment, not output volume

AI makes it easy to produce large quantities of code, documentation, and configuration quickly. Volume is no longer a useful signal. This includes token consumption — some organizations have started evaluating engineers by how many tokens they use, treating AI API usage as a proxy for productivity. This is the "lines of code" fallacy in new clothing. Judging someone's value by a consumption metric is naive at best. An engineer who uses fewer tokens but asks better questions, catches the right bugs, and makes sound design decisions is more valuable than one who generates enormous volumes of AI output without evaluating it. Instead, evaluate:

- Does this person catch subtle bugs in review?
- Do they ask questions that reveal hidden assumptions?
- Can they explain *why* a design decision was made, not just *what* was built?
- Do they write tests that actually test the important things?
- Do they seek peer feedback, or rely solely on AI validation?

### Build cultures of review and challenge

The most important thing a leader can do is create an environment where pushback is expected and valued. AI won't push back. Your team culture needs to fill that gap.

- Make code review a genuine conversation, not a rubber stamp
- Reward engineers who find problems, not just engineers who produce solutions
- Normalize "I'm not sure about this" as a professional statement, not a weakness
- Ensure no change goes live with only AI review

### Watch for over-reliance

AI over-reliance doesn't look like laziness. It looks like:
- An engineer who always has an answer and never has a question
- PRs that are large and fast but lack depth in the review discussion
- Decreasing engagement in design conversations
- Increasing confidence without corresponding increase in demonstrated understanding

These are signals that someone is outsourcing judgment, not just implementation.

### The culture amplification effect

AI doesn't create your engineering culture. It amplifies it. A team with strong review practices will use AI to move faster while maintaining quality. A team with weak review practices will use AI to produce more unreviewed code faster. The tooling is neutral. The culture determines the outcome.

---

## Related Reading

| Resource | What it covers |
|---|---|
| [The Session Framework — Patterns, Behaviors, and Why](session-framework.md) | The full Zanshin framework map: what each behavior defends against, how they connect, and the ethos behind them |
| [Zanshin — Portable Session Context](framework-bootstrap.md) | Single-file entry point for loading the framework into any AI tool — Copilot, Claude Code, or any chat-based AI |
| [Sparring and Shoshin — Two Practices for AI-Assisted Work](sparring-and-shoshin.md) | Practical introduction to adversarial review and beginner's mind — the two structural countermeasures to sycophancy and framing drift |
| [Mobbing — One Keyboard, a Shared Clock](mobbing.md) | Whole-team work at one keyboard: rotation, a session goal, and a shared timer — a human–human counter to AI substituting for collaboration |
| [Ego, AI, and the Zen Antidote](../philosophy/ego-ai-and-the-zen-antidote.md) | Companion essay: why the sycophancy and ego risks run deeper than habits, and how zen practices build structural resistance |
| [The Dojo After the Automation](../philosophy/the-dojo-after-the-automation.md) | Reframes the new skills here as survival, not career advice — what happens to humans when the execution layer automates |
| [The Meta-Development Loop](the-meta-development-loop.md) | The engineering pattern behind building AI tools that reshape AI workflows — gap → tool → application → feedback |
| [AI-Assisted Development Workflows](ai-assisted-development-workflows.md) | Practical patterns for using AI effectively in daily engineering work |
| [Using AI Outside Your Expertise](ai-for-unfamiliar-domains.md) | A case study demonstrating these skills in action (the siren GIF example) |
| [Enterprise LLM Deployment on OpenShift AI](https://jaredburck.me/blog/openshift-ai-llm-enterprise-deployment/) | Architecture decisions at enterprise scale where engineering judgment matters most |
| debug-like-expert skill | A codified version of systematic debugging methodology |
| [Debugging Your AI Assistant's Judgment](../case-studies/debugging-ai-judgment.md) | Case study: catching and fixing AI anchoring bias in prioritization — sections 6-7 in practice |
| [Adversarial Review as a Meta-Development Pattern](../case-studies/adversarial-review-meta-development.md) | Case study: building structural pushback into the workflow — the "ask AI to argue against you" mitigation, automated |
| [Building a Personal Knowledge Management System with AI](../case-studies/building-knowledge-management-with-ai.md) | Case study: self-reinforcing infrastructure — AI builds the systems that organize its own work |
| [How AI Handles Evolving Creative Scope](../case-studies/evolving-creative-scope.md) | Case study: framing drift across sessions — what conventions help and what's missing |
| [When AI Fabricates the Evidence for Its Own Argument](../case-studies/fabricated-references.md) | Case study: AI fabricated a plausible URL in the sycophancy section — fluency-accuracy gap applied to references |
| [Who Is Speaking?](../case-studies/who-is-speaking.md) | Case study: AI writes biographical claims in the author's voice — a trust problem that fact-checking can't catch |
| [When AI Ignores Changes Made by Other Sessions](../case-studies/stale-context-in-long-sessions.md) | Case study: AI anchored on its own earlier edit, ignoring an external override — stale context in multi-agent environments |

---

*This document was created with AI assistance (Cursor) and has been reviewed by the author. See [AI-DISCLOSURE.md](../../AI-DISCLOSURE.md) for how to interpret AI-generated content in this workspace.*
