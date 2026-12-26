#!/usr/bin/env bash
# Tests for check-markdown-links.sh, check-indexes.py, check-agents-size.sh,
# library-ingest.py and their place in the pre-commit hook, in a throwaway repo.
# Run: bash tests/markdown-checks.test.sh   (needs python3 with PyYAML)
set -euo pipefail

unset SKIP_PRE_COMMIT SKIP_PUBLISH_GATE SKIP_LINK_CHECK
export PUBLISH_GATE_GITLEAKS=0 PUBLISH_DENYLIST=/nonexistent

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
PASS=0; FAILN=0
ok()   { PASS=$((PASS + 1)); echo "ok   - $1"; }
nope() { FAILN=$((FAILN + 1)); echo "FAIL - $1"; }

# passes <name> <cmd...>          the command must succeed
# blocked <name> <text> <cmd...>  the command must fail and print <text>
passes()  { local n="$1" out; shift; if out="$("$@" 2>&1)"; then ok "$n"; else nope "$n: $out"; fi; }
blocked() {
  local n="$1" want="$2" out; shift 2
  if out="$("$@" 2>&1)"; then nope "$n: not blocked"
  elif grep -qF -- "$want" <<<"$out"; then ok "$n"
  else nope "$n: wrong message: $out"; fi
}

R="$T/repo"; mkdir -p "$R"/{scripts,.githooks,docs/track,library,research/topic}
cp "$SRC"/scripts/{publish-gate.sh,check-markdown-links.sh,check-review-frontmatter.py,check-indexes.py,check-agents-size.sh,library-ingest.py} "$R/scripts/"
cp "$SRC/.githooks/pre-commit" "$R/.githooks/"
cd "$R"
git init -q -b main
git config user.email t@example.invalid; git config user.name test; git config core.hooksPath .githooks

page() { printf -- '---\nreview:\n  status: unreviewed\n---\n\n# Page\n' >"$1"; }
words() { printf 'word %.0s' $(seq "$1") >AGENTS.md; }
words 999
page docs/README.md; echo '[track](track/README.md)' >>docs/README.md
page docs/track/README.md; echo '[one](one.md)' >>docs/track/README.md
page docs/track/one.md
echo '| `topic/` | Topic |' >research/README.md; echo '# Topic' >research/topic/README.md
cat >library/README.md <<'MD'
# Library

## Enriched Entries

| Entry | Type | Tags | Added |
|---|---|---|---|
| [Old](old.md) | Book | a | 2026-01-01 |

## Wing Index

### `devops`

| Entry | Subtopic | Added |
|-------|----------|-------|
| [Old](old.md) | a | 2026-01-01 |

## Related
MD
cat >library/catalog.md <<'MD'
# Catalog

## Books

| Title | Author | Year | URL | Tags | Entry |
|---|---|---|---|---|---|
| Old | A | 2020 | u | a | [enriched](old.md) |

## YouTube / Video

| Title | Creator | Year | URL | Tags | Entry |
|---|---|---|---|---|---|
| Uncached | B | 2020 | u | a | — |

## Other
MD
printf '# Log\n\n## [2026-01-01] ingest | Old\n- **Entry:** [old.md](old.md)\n' >library/log.md
echo '# Old' >library/old.md
git add .
passes "a consistent repo commits through the hook" git commit -q -m base
reset() { git reset -q --hard; git clean -fdq; }

# --- AGENTS.md size ---
words 1000; git add AGENTS.md
blocked "AGENTS.md at the limit is blocked at commit" "must stay under 1000" git commit -q -m big
words 10   # smaller on disk, but the staged version is what gets committed
blocked "size check reads the staged version" "1000 words" bash scripts/check-agents-size.sh --staged
reset

# --- links outside devops/ and docs/ ---
git mv docs/track/one.md docs/track/two.md; sed -i 's/one\.md/two.md/' docs/track/README.md
echo 'See [one](../docs/track/one.md).' >>library/old.md; git add .
blocked "a rename that leaves a link in library/ is blocked" "BROKEN: library/old.md -> ../docs/track/one.md" git commit -q -m mv
reset

# --- indexes ---
page docs/track/new.md; git add .
blocked "an unindexed docs page is blocked" "docs/track/new.md is not linked from docs/track/README.md" git commit -q -m new
reset
mkdir research/other; echo x >research/other/README.md; git add .
blocked "an unlisted research directory is blocked" "research/other/ is not listed" git commit -q -m new
reset
echo '# New' >library/new.md; echo '[new](new.md)' >>library/README.md; git add .
blocked "a library entry missing from the catalog is blocked" "library/new.md is not linked from library/catalog.md" git commit -q -m new
reset

# --- library-ingest ---
ingest() { python3 scripts/library-ingest.py "$@"; }
cat >library/talk.md <<'MD'
---
title: "A | B"
speaker: Sam
channel: Conf
date: 2026-03-02
url: https://example.com/v
wing: devops
tags: [git, ci]
review:
  status: unreviewed
---

# Sam — A | B
MD
passes "ingest registers an entry" ingest talk --added 2026-04-01 --note "One line."
if grep -qF '| A \| B | Sam / Conf | 2026 | https://example.com/v | git, ci | [enriched](talk.md) |' <(sed -n '/^## YouTube/,/^## Other/p' library/catalog.md); then
  ok "catalog row: right columns, pipe escaped"
else nope "catalog row: $(cat library/catalog.md)"; fi
if [[ "$(grep -c '(talk.md)' library/README.md)" == 2 && "$(tail -1 library/log.md)" == "- **Note:** One line." ]]; then
  ok "both README tables and the log updated"
else nope "README or log: $(cat library/README.md library/log.md)"; fi
before="$(cat library/*.md | cksum)"; passes "a second run succeeds" ingest talk
if [[ "$before" == "$(cat library/*.md | cksum)" ]]; then ok "a second run changes nothing"; else nope "second run edited files"; fi
git add .; passes "an ingested entry commits through the hook" git commit -q -m talk

mkdir -p research/topic/sources
printf '# Transcript: Clip\n\n- **Channel:** Chan\n- **URL:** https://example.com/c\n\n---\n\nhi\n' >research/topic/sources/clip.md
blocked "a stub needs a speaker; the channel is not assumed" "missing in flags: speaker" \
  ingest clip --transcript research/topic/sources/clip.md --wing devops --tags a
passes "a stub is written from a transcript" ingest clip --transcript research/topic/sources/clip.md --speaker Lee --wing devops --tags a
if grep -qF '[cached](../research/topic/sources/clip.md)' library/clip.md; then ok "stub links the transcript"; else nope "stub: $(cat library/clip.md)"; fi
before="$(cat library/*.md | cksum)"
blocked "an unknown wing is refused" "no '### \`nope\`' section" ingest other --title T --speaker S --url u --wing nope --tags a
passes "dry run succeeds" ingest other --title T --speaker S --url u --wing devops --tags a --dry-run
if [[ "$before" == "$(cat library/*.md | cksum)" && ! -e library/other.md ]]; then ok "refusal and dry run write nothing"; else nope "files written"; fi

echo; echo "passed=$PASS failed=$FAILN"
((FAILN == 0))
