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
cp "$SRC"/scripts/{publish-gate.sh,check-markdown-links.sh,check-review-frontmatter.py,check-indexes.py,check-agents-size.sh,library-ingest.py,closeout.sh} "$R/scripts/"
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
mark()  { GOOD="$(git rev-parse HEAD)"; }   # reset returns here, even after a commit that should have been blocked
reset() { git reset -q --hard "$GOOD"; git clean -fdq; }
mark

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

# --- moves and deletions, which add no lines ---
git rm -q docs/track/one.md
blocked "deleting a linked page is blocked" "BROKEN: docs/track/README.md -> one.md" git commit -q -m rm
reset
echo 'exit 0' >scripts/tool.sh; echo 'See [tool](../../scripts/tool.sh).' >>docs/track/one.md; git add .
passes "a page may link a script" git commit -q -m tool; mark
git mv scripts/tool.sh scripts/moved.sh
blocked "moving a linked script is blocked" "BROKEN: docs/track/one.md -> ../../scripts/tool.sh" git commit -q -m mv
reset
git init -q --bare "$T/remote.git"; git remote add origin "$T/remote.git"
git push -q origin main; git checkout -q -b topic
git mv scripts/tool.sh scripts/moved.sh; git commit -q --no-verify -m mv
blocked "closeout checks links when a commit only moves a script" "BROKEN: docs/track/one.md" bash scripts/closeout.sh
git checkout -q main; reset

# --- link syntax ---
printf 'x\n' >'docs/track/a b.md.txt'
cat >>docs/track/one.md <<'MD'
[title](README.md "Title") [single](README.md 'T') [encoded](a%20b.md.txt) [angle](<a b.md.txt>)
\[escaped\](http\://gone.example) stays text
Inline code is not a link: `[t](nowhere.md)` and ``[t](`nowhere.md)``. [`code`](README.md) is.
- ```md
  [t](nowhere.md)
  ```
~~~
[t](nowhere.md)
~~~
```
        ```diff
        [t](nowhere.md)
        ```
[t](nowhere.md)
```
MD
passes "titles, %20, angle brackets, code spans and fences are understood" bash scripts/check-markdown-links.sh
echo '[a](gone1.md "T") [b](gone%202.md) [c](<gone 3.md>) [`d`](gone4.md)' >>docs/track/one.md
if out="$(bash scripts/check-markdown-links.sh 2>&1)"; then nope "broken links in each form are reported"
elif [[ "$(grep -c '^BROKEN' <<<"$out")" == 4 ]]; then ok "broken links in each form are reported"
else nope "broken links in each form are reported: $out"; fi
reset

# --- submodules that are not initialised, with an unreachable remote ---
printf '[submodule "ext"]\n\tpath = submodules/ext\n\turl = /nonexistent/ext.git\n' >.gitmodules
git update-index --add --cacheinfo "160000,$(git rev-parse HEAD),submodules/ext"
echo 'See [ext](../../submodules/ext/README.md).' >>docs/track/one.md; git add .gitmodules docs
mkdir -p submodules/ext
if out="$(git commit -m sub 2>&1)" && grep -qF 'skipped 1 link(s) into submodules/ext' <<<"$out"; then
  ok "an uninitialised submodule needs no network, and the skip is shown"
else nope "uninitialised submodule: $out"; fi
blocked "--ci does not skip submodule links" "submodules/ext" bash scripts/check-markdown-links.sh --ci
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

mkdir docs/orphan; page docs/orphan/README.md; git add .
blocked "an unlinked docs track is blocked" "docs/orphan/README.md is not linked from docs/README.md" git commit -q -m track
reset
echo '# x' >'docs/track/é.md'; echo '[e](é.md)' >>docs/track/README.md; git add .
blocked "missing frontmatter is caught in a non-ASCII file name" "missing review frontmatter" git commit -q -m x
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
git add .; passes "an ingested entry commits through the hook" git commit -q -m talk; mark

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

git add .; git commit -q --no-verify -m clip
entry() { printf -- '---\n%s\nspeaker: Sam\nurl: https://example.com/v\nwing: devops\ntags: [git]\n---\n' "$2" >"library/$1.md"; }
entry evil 'title: "Evil](http://evil.example) <img src=x> | `a`\nnext"'
passes "a hostile title is accepted" ingest evil --note $'one\n## [2026-01-01] ingest | fake <b>'
row='Evil\](http\://evil.example) \<img src=x\> \| \`a\` next'
if [[ "$(cat library/{README,catalog,log}.md | grep -cF "$row")" == 4 ]] && ! grep -q '^## .*fake' library/log.md; then
  ok "it is escaped in every index, on one line"
else nope "escaping: $(grep -hF -A3 'Evil' library/{README,catalog,log}.md)"; fi
entry year 'title: 1984'
passes "a numeric title works" ingest year
if grep -qF '[Sam — 1984](year.md)' library/README.md; then ok "and is written as text"; else nope "numeric title row"; fi
entry bad 'title: "unclosed'
blocked "invalid YAML gives a clean error" "library-ingest: frontmatter of library/bad.md is not valid YAML" ingest bad
if ingest bad 2>&1 | grep -q Traceback; then nope "invalid YAML: no traceback"; else ok "invalid YAML: no traceback"; fi
rm library/bad.md
ingest old --title Old --speaker A --url https://example.com/o --wing devops --tags a >/dev/null
if [[ "$(grep -cF '(old.md)' library/catalog.md)" == 1 ]]; then ok "an entry in another catalog table is not added twice"
else nope "duplicate catalog row: $(grep -F '(old.md)' library/catalog.md)"; fi
ingest wild --title 'T: "q" #x' --speaker 'S' --url 'https://example.com/?a=1|<b>' --wing devops --tags 'c#, a: b' >/dev/null
if python3 -c 'import sys,yaml; d=yaml.safe_load(open("library/wild.md").read().split("---")[1]); sys.exit(d["title"]!="T: \"q\" #x" or d["tags"]!=["c#","a: b"])'; then
  ok "a stub's frontmatter survives YAML-special characters"
else nope "stub frontmatter: $(head -12 library/wild.md)"; fi

echo; echo "passed=$PASS failed=$FAILN"
((FAILN == 0))
