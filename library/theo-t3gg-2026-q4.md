---
title: "Theo (t3.gg) — videos, Oct–Dec 2026"
speaker: Theo Browne
channel: Theo - t3.gg
date: 2026-10-26 to 2026-12-24
url: https://www.youtube.com/@t3dotgg
wing: ai-engineering
tags: [ai-engineering, model-selection, orchestration, skills, agents-md, evals, hill-climbing, code-review, swarms, t3-code, local-llm, pi]
review:
  status: unreviewed
  notes: "AI-generated corpus summary (Claude Code, Opus 5.5) from 34 auto-caption transcripts, a Gemini 4 Neon map and four Sonnet extractions. Quotes grep-checked; interpretation not. Model opinions are dated and reverse within weeks."
---

# Theo Browne (t3.gg) — videos, Oct–Dec 2026

## Source

- **Speaker:** Theo Browne (t3.gg), creator of T3 Code
- **Channel:** Theo - t3.gg
- **URL:** https://www.youtube.com/@t3dotgg
- **Window:** 2026-10-26 to 2026-12-24. 34 videos; Shorts under 3 minutes are excluded.
- **Video list with links:** [INDEX.md](../research/theo-t3gg-2026-q4/INDEX.md)
- **Transcripts:** [cached](../research/theo-t3gg-2026-q4/sources/)
- **Cross-checked findings:** [findings.md](../research/theo-t3gg-2026-q4/findings.md)

---

## About

This is one corpus-level entry, not 34, on purpose.
The value is the arc: his default model changes three times in two months, and his practice firms up across videos.
Per-video entries would repeat the same themes and go stale together.
Single videos are linked from the INDEX.

He speaks as a very heavy user.
He runs T3 Code (his own multi-harness app), six or seven Claude subscriptions, and has lab early access.
His numbers mostly come from T3 Code usage and his own benches.
He says every model view is a snapshot.

The corpus was read twice: once by Gemini 4 Neon in a single pass, and once by four Sonnet subagents in groups of about eight.
The findings file grep-checks 15 claims where the two disagreed or mattered most.
Gemini's quotes were all real.
Its errors were compression: hedges turned into rules, dropped conditions, and one recommendation the source contradicts.

---

## Key ideas

### Fix in code first; keep global files near empty

Following Lauren Tan, he fixes recurring agent mistakes in the codebase first, then with linters and checks, and only then in prose (CLAUDE.md, AGENTS.md, skills).
Global instruction files should be "near empty if not empty".
He deleted most of his CLAUDE.md for Opus 5.6 and says the model got noticeably better.

### Skills are scripts; descriptions are triggers

> "Skills are scripts. You execute them once in the time you want to and you ignore them otherwise."

Descriptions name the trigger phrase ("use when the user says Soul Loop"), so a skill fires only when called.
He avoids `disable-model-invocation`: Claude Code can't stack manual skills, and manual invocation doubles the prompt.
Every line in his skills traces to a failure: explicit merge permission, proof the agent observed itself, the harness question tool, cleanup by recorded handle only.
His named skills are sol loop, full send, full stop, council, pr-sweep, catchup, takeover and modernize.

### Same-family execution, cross-family review, capped loops

Let a model family command its own sub-agents, and bring other families in only to review.
Every review loop needs a round cap (3 to 5), diff-only re-reviews, and a scope guard.
Uncapped, his loops grew a 500-line change to 61,000 lines.
His own bench complicates this: Opus got worse on average after taking cross-model feedback.

### Hill-climb context against your own history

Keep agent history.
Mine its failures into an eval that includes the real skills, tools and system prompt.
Reach a perfect score on every model you care about, then delete text while holding that score.
He cut T3 Code's tool-description tokens by 52% this way.
Evals must penalize false positives: his review bench rewarded volume and crowned a model that wrecked PRs.

### Model opinions expire in weeks

Opus 5.5, then Gemini 4 Neon, then GPT-6.3 Astra, then Opus 5.6.
He rewrote all his skills when one reviewer model fell out of favour.
Stable advice: avoid Max effort, default to high, and test whether low or medium is enough.

---

## What he dismisses

- **Local and open models.** He has "fully stopped betting" on open weights.
  His evidence: 0.5% of T3 Code turns, contaminated public benchmarks, and no open model that holds long multi-agent tasks.
  He also mocks local Qwen 3 27B for code, without testing it.
  The sample is frontier subscribers, and he never weighs privacy or offline use.
- **pi.** "Basically just bash" is a tool-inventory line.
  The scorn is for harness evangelism ("congrats on your 3% win").
  He grants that pi beat the official harnesses on tokens in early to mid 2025, and says a model outside its trained harness may do better, the same, or worse.

---

## Related

- [Lauren Tan — All Code Is Slop](lauren-tan-all-code-is-slop.md) — the codebase → lint → prose pyramid he cites
- [Mario Zechner — Pi in a World of Slop](mario-zechner-pi-world-of-slop.md) — the minimal-harness case he is skeptical of
- [Matt Pocock — Fixing the PR Bottleneck](matt-pocock-fixing-pr-bottleneck.md) — review-path skills; Theo uses Pocock's grilling skill
