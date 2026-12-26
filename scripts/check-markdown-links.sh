#!/usr/bin/env bash
# Check that internal links in tracked markdown point at something that exists.
#
#   scripts/check-markdown-links.sh
#
# Reads the whole tree, because a moved or deleted file breaks links in files
# that did not change. Never touches the network.
# Excludes scraped research sources, planning artifacts, per-guide _meta/ process
# docs, and docs-site/ (its links resolve only after staging).
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

python3 - <<'PY'
import os
import re
import subprocess
import sys
from urllib.parse import unquote

EXCLUDE = re.compile(r"^research/.*/sources/|/_meta/|^\.planning/|^docs-site/")
FENCE = re.compile(r"^[ \t>]*(?:(?:[-*+]|\d+[.)])[ \t]+)*(`{3,}(?=[^`]*$)|~{3,})")
# A code span: the same number of backticks on both sides, within one paragraph.
CODE = re.compile(r"(?<!`)(`+)(?!`)(?:(?!\n[ \t]*\n).)+?(?<!`)\1(?!`)", re.S)
# <dest> or dest, then an optional title. Anything else is taken as written.
LINK = re.compile(
    r"""(?<!\\)\]\([ \t]*(?:
        (?:<([^<>\n]*)>|((?:[^\s()<]|\([^\s()]*\))(?:[^\s()]|\([^\s()]*\))*))
        (?:\s+(?:"[^"]*"|'[^']*'|\([^()]*\)))?\s*\)
        |([^)\n]+)\)
    )""",
    re.X,
)


def prose(text):
    """The text without fenced code blocks and inline code."""
    kept, fence, indent = [], None, 0
    for line in text.split("\n"):
        if fence:
            # A closing fence is indented at most 3 more than the opening one.
            if re.fullmatch(rf"[ \t>]{{0,{indent + 3}}}{fence[0]}{{{len(fence)},}}\s*", line):
                fence = None
        elif opened := FENCE.match(line):
            fence, indent = opened.group(1), opened.start(1)
        else:
            kept.append(line)
    return CODE.sub("", "\n".join(kept))


def git(*args):
    return subprocess.run(["git", *args], check=True, capture_output=True, text=True).stdout


broken = set()

for path in sorted({p for p in git("ls-files", "-z").split("\0") if p.endswith(".md")}):
    if EXCLUDE.search(path) or not os.path.isfile(path):
        continue
    with open(path, encoding="utf-8", errors="replace") as f:
        text = prose(f.read())
    for match in LINK.finditer(text):
        link = next(g for g in match.groups() if g is not None)
        target = unquote(link.split("#")[0])
        if not target or re.match(r"[a-z][a-z0-9+.-]*:|//", link, re.I):
            continue
        base = "" if target.startswith("/") else os.path.dirname(path)
        resolved = os.path.normpath(os.path.join(base, target.lstrip("/")))
        if not os.path.exists(resolved):
            broken.add(f"BROKEN: {path} -> {link}")

if broken:
    print("\n".join(sorted(broken)))
    print(f"Link check failed ({len(broken)} broken links).")
    sys.exit(1)
print("Link check passed (all tracked markdown, excluding sources/, _meta/, .planning/, docs-site/).")
PY
