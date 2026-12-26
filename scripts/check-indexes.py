#!/usr/bin/env python3
"""Fail when a file is missing from the index that is supposed to list it.

  library/<entry>.md      -> library/README.md, library/catalog.md, library/log.md
  research/<topic>/       -> research/README.md
  docs/**/<page>.md       -> the nearest README.md above it, inside docs/
  docs/<track>/README.md  -> the next README.md up (a link to the directory counts)

Looks at tracked and staged files (git ls-files), so a new file counts once it
is staged. Used by .githooks/pre-commit, scripts/closeout.sh, CI and
scripts/library-ingest.py.

Usage: python3 scripts/check-indexes.py
"""

from __future__ import annotations

import os
import re
import subprocess
import sys
from pathlib import Path, PurePosixPath

ROOT = Path(__file__).resolve().parents[1]
LIBRARY_INDEXES = ("README.md", "catalog.md", "log.md")


def tracked() -> list[PurePosixPath]:
    out = subprocess.run(
        ["git", "ls-files", "-z", "library", "research", "docs"],
        cwd=ROOT, check=True, capture_output=True, text=True,
    ).stdout
    return [PurePosixPath(p) for p in out.split("\0") if p]


def read(rel: PurePosixPath | str) -> str:
    path = ROOT / rel
    return path.read_text(encoding="utf-8", errors="replace") if path.is_file() else ""


def link_targets(index: PurePosixPath) -> set[str]:
    """Repo-relative paths that an index file links to."""
    targets = set()
    for link in re.findall(r"\]\(([^)\s]+)", read(index)):
        if not re.match(r"[a-z]+:", link):
            targets.add(os.path.normpath(index.parent / link.split("#")[0]))
    return targets


def check_library(files: list[PurePosixPath]) -> list[str]:
    linked = {name: link_targets(PurePosixPath("library") / name) for name in LIBRARY_INDEXES}
    problems = []
    for path in files:
        if path.parent.as_posix() != "library" or path.suffix != ".md" or path.name in LIBRARY_INDEXES:
            continue
        for name, targets in linked.items():
            if path.as_posix() not in targets:
                problems.append(f"{path} is not linked from library/{name}")
    return problems


def check_research(files: list[PurePosixPath]) -> list[str]:
    topics = sorted({p.parts[1] for p in files if p.parts[0] == "research" and len(p.parts) > 2})
    readme = read("research/README.md")
    # The contents table names a directory as `topic/`, or links into it.
    return [
        f"research/{topic}/ is not listed in research/README.md"
        for topic in topics
        if not re.search(rf"[`(]{re.escape(topic)}/", readme)
    ]


def check_docs(files: list[PurePosixPath]) -> list[str]:
    cache: dict[PurePosixPath, set[str]] = {}
    problems = []
    for path in files:
        if path.parts[0] != "docs" or path.suffix != ".md" or path.as_posix() == "docs/README.md" or "_meta" in path.parts:
            continue
        is_readme = path.name == "README.md"
        above = path.parent.parents if is_readme else path.parents
        index = next((d / "README.md" for d in above if (ROOT / d / "README.md").is_file()), PurePosixPath("docs/README.md"))
        if index not in cache:
            cache[index] = link_targets(index)
        names = {path.as_posix(), path.parent.as_posix()} if is_readme else {path.as_posix()}
        if not names & cache[index]:
            problems.append(f"{path} is not linked from {index}")
    return problems


def main() -> int:
    files = tracked()
    problems = check_library(files) + check_research(files) + check_docs(files)
    if problems:
        print("Index check failed. Add the missing entries:", file=sys.stderr)
        for problem in problems:
            print(f"  {problem}", file=sys.stderr)
        if any(p.startswith("library/") for p in problems):
            print("  (scripts/library-ingest.py fills in all three library indexes.)", file=sys.stderr)
        return 1
    print("Index check passed (library/, research/, docs/).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
