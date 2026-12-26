#!/usr/bin/env python3
"""Register a library entry in every index: the mechanical part of an ingest.

Given library/<slug>.md, adds what is missing and leaves the rest alone:
  - a row in library/catalog.md (table chosen by --type)
  - rows in library/README.md (Enriched Entries, and the entry's wing table)
  - a dated block at the end of library/log.md

Metadata comes from the entry's frontmatter (title, speaker, url, wing, tags;
channel and date are optional). If the entry does not exist yet, a stub is
written from the flags, or from the header of a fetch-transcript.py file.
Safe to run twice. scripts/check-indexes.py fails if this step was skipped.

Usage:
  python3 scripts/library-ingest.py <slug> [--type youtube] [--subtopic "a / b"] [--note "..."]
  python3 scripts/library-ingest.py <slug> --transcript research/<slug>/sources/<file>.md \\
      --speaker "Name" --wing ai-engineering --tags "harness, evals"
  add --dry-run to print the additions without writing
"""

from __future__ import annotations

import argparse
import datetime
import json
import os
import re
import sys
from pathlib import Path
from urllib.parse import quote

import yaml

ROOT = Path(__file__).resolve().parents[1]
LIBRARY = ROOT / "library"
# --type -> (label, catalog.md section)
TYPES = {
    "youtube": ("YouTube", "YouTube / Video"),
    "book": ("Book", "Books"),
    "article": ("Article", "Articles / Web Sources"),
    "course": ("Course", "Online Courses"),
}
REQUIRED = ("title", "speaker", "url", "wing", "tags")

STUB = """---
title: {title}
speaker: {speaker}
channel: {channel}
date: {date}
url: {url}
wing: {wing}
tags: [{tags}]
review:
  status: unreviewed
  notes: "Stub written by library-ingest.py."
---

# {label}

## Source

- **Speaker:** {speaker_text}
- **URL:** {url_text}
{transcript}
## About

TODO: one-paragraph summary, from the source only.

## Key ideas

TODO
"""


class IngestError(Exception):
    pass


def one_line(value: object) -> str:
    return " ".join(str(value).split())


def md(value: object) -> str:
    """Text as plain markdown: titles come from the web, so no links, HTML, code or table breaks."""
    return re.sub(r"([\\`\[\]<>|]|:(?=//))", r"\\\1", one_line(value))


def md_url(value: object) -> str:
    return quote(one_line(value), safe=":/?#@!$&'()*+,;=%~")


def yaml_value(value: object) -> str:
    """Plain when that is safe, else quoted."""
    text = one_line(value)
    if re.fullmatch(r"[a-z]+(-[a-z0-9]+)+|\d{4}(-\d\d-\d\d)?|https?://[\w./?=&%~+-]+", text):
        return text
    return json.dumps(text, ensure_ascii=False)


def transcript_header(path: Path) -> dict:
    """Title, channel, URL and the like from a fetch-transcript.py file."""
    head = path.read_text(encoding="utf-8").split("\n---", 1)[0]
    meta = {k.lower(): v.strip() for k, v in re.findall(r"^- \*\*(\w+):\*\* (.+)$", head, re.M)}
    if title := re.search(r"^# (?:Transcript: )?(.+)$", head, re.M):
        meta["title"] = title.group(1).strip()
    if published := re.match(r"\d{4}(-\d\d-\d\d)?", meta.get("published", "")):
        meta["date"] = published.group(0)
    return meta


def frontmatter(path: Path) -> dict:
    match = re.match(r"^---\r?\n(.*?)\r?\n---", path.read_text(encoding="utf-8"), re.DOTALL)
    try:
        data = yaml.safe_load(match.group(1)) if match else None
    except (yaml.YAMLError, ValueError) as err:
        reason = getattr(err, "problem", None) or one_line(err)
        raise IngestError(f"frontmatter of {path.relative_to(ROOT)} is not valid YAML: {reason}") from None
    return data if isinstance(data, dict) else {}


def load_meta(args: argparse.Namespace, entry: Path) -> dict:
    meta: dict = {}
    if entry.is_file():
        meta.update(frontmatter(entry))
    elif args.transcript:
        meta.update(transcript_header(args.transcript))
    for key in ("title", "speaker", "channel", "date", "url", "wing", "tags"):
        if value := getattr(args, key):
            meta[key] = value
    tags = meta.get("tags")
    if tags is not None and not isinstance(tags, list):
        tags = str(tags).split(",")
    meta["tags"] = [one_line(t) for t in tags or [] if t is not None and one_line(t)]
    for key in ("title", "speaker", "channel", "date", "url", "wing"):
        if isinstance(meta.get(key), (list, dict)):
            raise IngestError(f"{key} must be text, not a list or mapping")
        meta[key] = "" if meta.get(key) is None else one_line(meta[key])
    missing = [key for key in REQUIRED if not meta.get(key)]
    if missing:
        where = f"frontmatter of {entry.relative_to(ROOT)}" if entry.is_file() else "flags"
        raise IngestError(f"missing in {where}: {', '.join(missing)}")
    return meta


def section_rows(lines: list[str], heading: str, where: str) -> tuple[int, int]:
    """(start, end) of the table under a heading; end is where a new row goes."""
    try:
        start = lines.index(heading) + 1
    except ValueError:
        raise IngestError(f"no '{heading}' section in {where}; add it with a table, or pick another") from None
    while start < len(lines) and not lines[start].startswith("|"):
        if lines[start].startswith("#"):
            raise IngestError(f"no table under '{heading}' in {where}")
        start += 1
    end = start
    while end < len(lines) and lines[end].startswith("|"):
        end += 1
    if start == end:
        raise IngestError(f"no table under '{heading}' in {where}")
    return start, end


def add_row(text: str, heading: str, cells: list[str], where: str) -> tuple[str, str]:
    lines = text.split("\n")
    _, end = section_rows(lines, heading, where)
    row = "| " + " | ".join(cells) + " |"
    lines.insert(end, row)
    return "\n".join(lines), row


def ingest(args: argparse.Namespace) -> int:
    slug = args.slug.removeprefix("library/").removesuffix(".md")
    if not re.fullmatch(r"[a-z0-9][a-z0-9-]*", slug):
        raise IngestError(f"slug must be lowercase kebab-case: {slug}")
    entry = LIBRARY / f"{slug}.md"
    meta = load_meta(args, entry)
    label = f"{md(meta['speaker'])} — {md(meta['title'])}"
    kind, catalog_section = TYPES[args.type]
    tags = ", ".join(md(t) for t in meta["tags"])
    year = re.match(r"\d{4}", meta["date"])
    creator = md(meta["speaker"])
    if meta["channel"] and meta["channel"] != meta["speaker"]:
        creator += f" / {md(meta['channel'])}"
    linked = f"]({slug}.md)"  # how an index that already has the entry mentions it
    link = f"[{label}{linked}"
    subtopic = md(args.subtopic or " / ".join(meta["tags"][:3]))

    # Build every change first, so an error leaves nothing half-written.
    writes: dict[Path, str] = {}
    added: list[tuple[str, str]] = []

    if not entry.is_file():
        transcript = ""
        if args.transcript:
            path = quote(os.path.relpath(args.transcript.resolve(), LIBRARY))
            transcript = f"- **Transcript:** [cached]({path})\n"
        writes[entry] = STUB.format(
            **{k: yaml_value(meta[k]) for k in ("title", "speaker", "channel", "url", "wing")},
            date=yaml_value(meta["date"]) if meta["date"] else "",
            tags=", ".join(yaml_value(t) for t in meta["tags"]),
            label=label, speaker_text=md(meta["speaker"]), url_text=md_url(meta["url"]), transcript=transcript,
        )
        added.append((f"library/{slug}.md", "stub; replace the TODO lines"))

    # An entry can sit in any catalog table and any wing, so look beyond the target table.
    catalog = LIBRARY / "catalog.md"
    text = catalog.read_text(encoding="utf-8")
    if linked not in text:
        cells = [md(meta["title"]), creator, year.group(0) if year else "—", md_url(meta["url"]), tags, f"[enriched{linked}"]
        writes[catalog], row = add_row(text, f"## {catalog_section}", cells, "library/catalog.md")
        added.append(("library/catalog.md", row))

    readme = LIBRARY / "README.md"
    text = readme.read_text(encoding="utf-8")
    entries, _, wings = text.partition("\n## Wing Index")
    for present, heading, cells in (
        (linked in entries, "## Enriched Entries", [link, kind, tags, args.added]),
        (linked in wings, f"### `{meta['wing'].split(' / ')[0]}`", [link, subtopic, args.added]),
    ):
        if not present:
            text, row = add_row(text, heading, cells, "library/README.md")
            writes[readme] = text
            added.append(("library/README.md", row))

    log = LIBRARY / "log.md"
    text = log.read_text(encoding="utf-8")
    if linked not in text:
        source = md(args.source or kind)
        if not args.source and (ROOT / "research" / slug / "sources").is_dir():
            source += f" / research/{slug}/sources/"
        block = (
            f"## [{args.added}] ingest | {label}\n- **Entry:** [{slug}.md]({slug}.md)\n"
            f"- **Wing:** {md(meta['wing'])}\n- **Source:** {source}\n"
        )
        if args.note:
            block += f"- **Note:** {md(args.note)}\n"
        writes[log] = text.rstrip("\n") + "\n\n" + block
        added.append(("library/log.md", block.rstrip("\n")))

    if not added:
        print(f"library/{slug}.md is already in every index.")
        return 0
    for where, what in added:
        print(f"{'would add' if args.dry_run else 'added'} to {where}:\n  " + what.replace("\n", "\n  "))
    if not args.dry_run:
        for path, content in writes.items():
            path.write_text(content, encoding="utf-8")
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("slug", help="entry name: library/<slug>.md")
    parser.add_argument("--type", choices=sorted(TYPES), default="youtube")
    parser.add_argument("--subtopic", help="wing-table text (default: the first three tags)")
    parser.add_argument("--source", help="log.md source text (default: type and research/<slug>/sources/)")
    parser.add_argument("--note", help="one line for log.md")
    parser.add_argument("--added", default=datetime.date.today().isoformat(), help="date added (default: today)")
    parser.add_argument("--transcript", type=Path, help="fetch-transcript.py output, for a new stub")
    for key in ("title", "speaker", "channel", "date", "url", "wing", "tags"):
        parser.add_argument(f"--{key}", help="override, or set for a new stub")
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()
    if args.transcript and not args.transcript.is_file():
        parser.error(f"no such transcript: {args.transcript}")
    try:
        return ingest(args)
    except IngestError as err:
        print(f"library-ingest: {err}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
