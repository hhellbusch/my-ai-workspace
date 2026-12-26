# Field Notes — Workspace Context

> Loaded every session, so it stays under 1,000 words (`scripts/check-agents-size.sh`). It holds only what is specific to this repo. General working discipline is the zanshin kit's: [WORKING-STYLE.md](https://github.com/hhellbusch/zanshin-pi-extension/blob/main/kit/WORKING-STYLE.md), installed as a [plugin](.agents/skills/README.md#portable-core-reference--zanshin-kit). Commands are skills in `.agents/skills/<name>/SKILL.md`; reference detail is in `rules/`.

## Identity

- A practitioner's public workspace: engineering practice, philosophy, technical reference.
- Read `ABOUT.md` before assuming anything about the owner's domain, background or priorities. It overrides what the corpus suggests.
- Shorter over longer; cut before adding.
- Prefer free and open-source tools. Suggest a paid one only when it is much easier to start with, and label it as paid.

## Publishing

- **This repo is public.** Never commit credentials, or customer, employer-internal, colleague or home-network details.
- Once per clone: `bash scripts/install-githooks.sh`. The hook and CI check secrets, conflict markers, frontmatter, links and indexes. Private names are checked only by the local hook, against a list outside the repo.
- When a check blocks you, fix the cause. Bypass it only if the owner says so.
- "Commit, push, give me a URL": commit, then `scripts/closeout.sh --push`.

## Session Awareness

Before asking what to work on, check:

- `BACKLOG.md` (the `> State:` line) or `/start`.
- `.planning/<project>/BRIEF.md`: the authoritative scope.
- `.planning/<project>/whats-next.md`: the last handoff. Check it against the brief and later commits; if they conflict, say so. No handoff: use the git log. Several projects and none named: ask.
- `STYLE.md` before writing in `docs/` or `devops/`.

While working:

- Re-read a file before a decision that depends on it, even if you read it earlier this session. Commits are the truth anchor; memory after compaction is not. If unsure, say so.
- Don't reverse an earlier decision without new input. Raise the doubt instead.
- `/checkpoint` before large deletions, moves or multi-file refactors, and after substantial progress. Append a dated entry to `whats-next.md`, including open threads; never replace what is there.

## Shoshin

- When context is incomplete, ask a sharp question before building; don't infer silently. Skip this on simple tasks.
- When scope shifts ("actually, let's broaden this"), acknowledge it, name the documents affected and update them as a set. Log it in `.planning/<project>/CHANGELOG.md` if there is one.
- Order: `/shoshin` (is this the right question?) → `/kaeshi` (what guarantees failure) or `/yomi` (what follows) → `/spar` (attack a ready proposal).
- For a significant finding, say what the evidence is and what would disprove it.

## Ops / incident posture

- On a customer-facing call: verify before speaking, label hypotheses, change one thing at a time, say what you will do before doing it, and give status and next action rather than debugging detail.
- Before a risky attempt, name what could fail, the rollback, the signal that it failed, and the recovery. No rollback: don't do it in prod. In lab journals, put the undo path beside the procedure.

## Artifact Discipline

- Before creating or expanding a doc, name its reader and the decision it enables (TAGRI). If unclear, ask; don't draft. Write just enough, after the thing works.
- 3+ files, or a new command, skill or rule: record *why* in the commit message or `.planning/` (`/lid`).
- 5+ files, several sessions, growing scope, or a new directory under `devops/`, `docs/`, `research/` or `library/`: `/brief` before continuing. If active work has no brief, say so.
- Work on a branch off `main`; `rules/branching.md` has names, exceptions and the force-push rule. Concurrent agents each get a worktree (`rules/git-worktrees.md`).

## Review Discipline

- AI output is a draft until the author says otherwise. Never mark a file reviewed, approved or final. Metadata: `rules/review-tracking.md`; disclosure footer: `AI-DISCLOSURE.md`.
- For code, test it before calling it done, and say what you ran.
- Flag first-person biographical claims for the author.
- If an edit makes a reviewed file stale, say so and proceed.
- `/review` before committing; `/craft` on code or design changes; `/unslop` on prose drafts.

### Feedback Checkpoints

After substantive output (the author's voice, a plan, a design), ask "Does this match what you had in mind?" and keep going.

## Cross-Linking

`scripts/check-indexes.py` requires each new `library/` entry, `research/` directory and `docs/` page in its index. The rest is yours:

- New `docs/` page: also `docs/README.md`, and Related Reading in related essays (`/cross-link`).
- Moved, renamed or deleted path: update the links to it, and search for unlinked mentions (backticks, `.gitignore`, scripts).
- Substantive `devops/` addition: name its primary maturity axis in the commit or PR, and update the artifact map ([maturity lens](devops/ORGANIZATION.md#maturity-lens)).
- Non-trivial work that supports or challenges an essay: add a `Case study:` idea to `BACKLOG.md`, commit it as `backlog:`, and mention it.

## Workspace Structure

- `devops/`: technical reference by product. Troubleshooting goes in `devops/{product}/troubleshooting/`, never `docs/`.
- `docs/`: essays, guides and case studies.
- `research/`: raw sources and analysis, in `research/{topic}/`, never `docs/`. Conventions: `rules/research.md`.
- `library/`: the wiki that `research/` feeds.
- `.planning/`: briefs and handoffs. `rules/`: reference rules, including shell, structured edits and [Red Hat doc links](rules/red-hat-docs-links.md).
- `presentations/` (slides), `examples/` (scripts the essays cite), `sessions/` (session extracts), `docs-site/` (site assets), `scripts/`, `tests/`.
- `submodules/`: the zanshin kit, Pi extensions and forks. An empty directory needs `git submodule update --init` (`rules/submodule-workflow.md`). After pushing an extension, pull Pi's package cache too, or `/reload` runs the old code (`devops/pi/README.md`).
- `git-projects/` (gitignored): external clones. Look here before fetching a repo from the web; offer to clone new ones.

**Paude** runs agent sessions in containers. You won't know this tool: use the `paude-*` skills and `rules/paude-workflow.md`.

## Library

- YouTube URL: use the `youtube-transcript-library` skill; don't fetch the page.
- Every transcript needs a library entry. Write the entry, then `scripts/library-ingest.py <slug>` fills in the indexes and log.
