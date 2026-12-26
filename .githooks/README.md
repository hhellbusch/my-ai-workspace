# Git hooks (optional)

Tracked hooks for this repository. Git does not use this directory until you install it locally.

## Install (once per clone)

```bash
bash scripts/install-githooks.sh
```

That sets `core.hooksPath` to `.githooks` for **this repo only** (local git config).

## Pre-commit

Every commit runs the **publish gate** first (`scripts/publish-gate.sh --staged`), on added lines only:

1. Conflict markers (`<<<<<<< `, a lone `=======`, `>>>>>>> `).
2. Private denylist: case-insensitive whole-word match against `~/.config/publish-denylist.txt` (override with `PUBLISH_DENYLIST=/path`). One term per line, `#` comments. The list stays outside the repo, so this check is local-only; CI cannot run it. A hit prints `file:line` and never the term. If the file is missing you get a one-line notice and the check is skipped.
3. Secrets: `gitleaks` if installed, otherwise built-in patterns (private key blocks, `sk-ant-`, `sk-proj-`, `ghp_`/`github_pat_`, AWS access keys).

Then it runs:

1. `python3 scripts/check-review-frontmatter.py --staged` — when markdown or a check script is staged
2. `bash scripts/check-agents-size.sh --staged` — when `AGENTS.md` is staged; fails at 1,000 words or more
3. `python3 scripts/check-indexes.py` — on every commit. Every `library/` entry is in `library/README.md`, `catalog.md` and `log.md`; every `research/` directory in `research/README.md`; every `docs/` page in its nearest `README.md`
4. `bash scripts/check-markdown-links.sh` — on every commit, over all tracked markdown, because moving or deleting any file can break a link elsewhere. It needs no network: links into submodules you have not initialised are skipped with a notice. CI checks those too

The link, index and frontmatter checks read file contents from the working tree, not the staged version. If you stage part of a change, they can pass or fail on the part you left out; CI checks what was committed.

### Bypass

| Goal | Command |
|------|---------|
| Skip all hooks once | `git commit --no-verify` |
| Skip entire pre-commit | `SKIP_PRE_COMMIT=1 git commit` |
| Skip publish gate only | `SKIP_PUBLISH_GATE=1 git commit` |
| Skip link check only | `SKIP_LINK_CHECK=1 git commit` |

CI still runs the markdown checks on all pull requests and pushes to `main`, plus conflict markers and gitleaks (`.github/workflows/publish-gate.yml`).

## closeout.sh

`scripts/closeout.sh` runs the checks, lists uncommitted changes and unpushed commits for the repo and each submodule, and prints GitHub URLs for files changed on the branch. `--push` pushes the current branch (setting an upstream if needed) and refuses on `main`/`master` or a diverged branch. It never commits.

Tests: `bash tests/publish-gate.test.sh` and `bash tests/markdown-checks.test.sh`.

## Uninstall

```bash
git config --unset core.hooksPath
```
