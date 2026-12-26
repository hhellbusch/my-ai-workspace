#!/usr/bin/env bash
# Check internal markdown links in every tracked markdown file, so a moved or
# renamed file fails wherever it was linked from.
# Excludes scraped research sources, planning artifacts, per-guide _meta/ process
# docs, and docs-site/ (its links resolve only after staging).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

# Not grep -q: it closes the pipe early, and pipefail then reads as "no match".
if [ -f .gitmodules ] && git submodule status | grep '^-' >/dev/null; then
  git submodule update --init --recursive --depth 1
fi

tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT

while IFS= read -r file; do
  links=$(perl -0777 -pe 's/```.*?```//gs' "$file" 2>/dev/null \
    | grep -oP '\]\(\K[^)]+(?=\))' \
    | grep -v '^https\?://' \
    | grep -v '^http' \
    | grep -v '^mailto:' || true)
  if [ -z "$links" ]; then
    continue
  fi
  while IFS= read -r link; do
    [ -z "$link" ] && continue
    dir=$(dirname "$file")
    target="${link%%#*}"
    [ -z "$target" ] && continue
    if [ ! -e "$dir/$target" ]; then
      echo "BROKEN: $file -> $link"
    fi
  done <<< "$links"
done < <(
  git ls-files '*.md' \
    | grep -v '^research/.*/sources/' \
    | grep -v '/_meta/' \
    | grep -v -e '^\.planning/' -e '^docs-site/'
) | sort -u | tee "$tmp"

if [ -s "$tmp" ]; then
  echo "Link check failed ($(wc -l < "$tmp") broken links)."
  exit 1
fi

echo "Link check passed (all tracked markdown, excluding sources/, _meta/, .planning/, docs-site/)."
