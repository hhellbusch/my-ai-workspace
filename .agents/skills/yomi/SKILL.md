---
name: yomi
description: >
  Second-order lens (読み — reading ahead): and then what? Use when the user
  says /yomi, "second-order this", "and then what?", or "consequence chain".
argument-hint: "[action | choice | file path | topic]"
allowed-tools: Read Grep Glob Shell SemanticSearch
---

# Yomi — Invoked (Workspace)

<objective>
Consequence-chain reading for this workspace. Follow the portable core; ground actions in Field Notes artifacts when present.
</objective>

## Core process

Follow the zanshin kit's `yomi` skill in full (`zanshin:yomi` in Claude Code). If the kit is not installed, read [its SKILL.md](https://github.com/hhellbusch/zanshin-pi-extension/blob/main/skills/yomi/SKILL.md).

## Workspace grounding

Prefer these over conversation memory when the action lives here:

- `.planning/workstream-portfolio/SKETCH.md`
- `research/agent-memory-workstream-portfolio/assessment.md`
- Active `.planning/<project>/BRIEF.md` and recent `whats-next.md`
- `AGENTS.md` — ordering: shoshin → kaeshi / yomi → spar
