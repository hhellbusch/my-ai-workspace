#!/usr/bin/env bash
# check-agents-size.sh — keep the always-loaded AGENTS.md under its word limit.
#
#   scripts/check-agents-size.sh            # working tree (CI)
#   scripts/check-agents-size.sh --staged   # the staged version (pre-commit)
set -euo pipefail

LIMIT=1000   # AGENTS.md must stay under this many words

cd "$(git rev-parse --show-toplevel)"
if [[ "${1:-}" == "--staged" ]]; then
  words=$(git show :AGENTS.md | wc -w)
else
  words=$(wc -w <AGENTS.md)
fi

if ((words >= LIMIT)); then
  echo "AGENTS.md is $words words; it must stay under $LIMIT."
  echo "Every session loads it. Turn the rule into a check, or move it to a skill or rules/, and leave a pointer."
  exit 1
fi
echo "AGENTS.md size ok ($words words, limit $LIMIT)."
