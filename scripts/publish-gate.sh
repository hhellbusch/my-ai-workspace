#!/usr/bin/env bash
# publish-gate.sh — block unsafe content before it is committed or merged.
#
# Checks ADDED lines only (so old content never blocks unrelated work):
#   1. conflict markers   (<<<<<<< , ======= alone on a line, >>>>>>> )
#   2. private denylist   (whole-word, case-insensitive; local-only, see below)
#   3. secrets            (gitleaks if installed, else a small built-in regex set)
#
# Usage:
#   scripts/publish-gate.sh --staged            # pre-commit (default)
#   scripts/publish-gate.sh --range A..B        # committed range, e.g. origin/main..HEAD
#   scripts/publish-gate.sh --ci --range A..B   # CI: skip denylist, skip gitleaks (CI runs its own)
#
# Denylist: $PUBLISH_DENYLIST, else ~/.config/publish-denylist.txt. One term per
# line, '#' comments. The list is private, so it is checked locally only, and a
# hit prints file:line but never the matched term. Missing file: one-line notice.
#
# Bypass once: SKIP_PUBLISH_GATE=1 (or git commit --no-verify).
# PUBLISH_GATE_GITLEAKS=0 ignores an installed gitleaks and uses the built-in regexes.
set -euo pipefail

MODE=staged
RANGE=""
CI_MODE=0
while (($#)); do
  case "$1" in
    --staged) MODE=staged ;;
    --range)
      [[ -n "${2:-}" ]] || { echo "publish-gate: --range needs A..B" >&2; exit 2; }
      MODE=range; RANGE="$2"; shift ;;
    --ci) CI_MODE=1 ;;
    -h|--help) sed -n '2,20p' "$0"; exit 0 ;;
    *) echo "publish-gate: unknown argument: $1" >&2; exit 2 ;;
  esac
  shift
done

if [[ "${SKIP_PUBLISH_GATE:-}" == "1" ]]; then
  echo "publish-gate: skipped (SKIP_PUBLISH_GATE=1)"
  exit 0
fi

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
META="$TMP/meta"   # one line per added line: file<TAB>lineno
TEXT="$TMP/text"   # the added line content, same line order as META
: >"$META"; : >"$TEXT"

if [[ "$MODE" == staged ]]; then
  DIFF_ARGS=(--cached)
else
  DIFF_ARGS=("$RANGE")
fi

# Split the diff into META/TEXT. 'inhdr' guards against an added line that
# itself starts with "++ " being mistaken for a "+++ b/path" header. The prefixes
# are pinned because the awk below strips "b/", whatever diff.noprefix says.
git -c core.quotepath=off diff "${DIFF_ARGS[@]}" -U0 --no-color --no-ext-diff \
    --src-prefix=a/ --dst-prefix=b/ --diff-filter=ACMR |
  awk -v meta="$META" -v text="$TEXT" '
    /^diff --git / { inhdr = 1; next }
    inhdr && /^\+\+\+ / {
      f = substr($0, 7); sub(/\t.*$/, "", f)
      if ($0 ~ /^\+\+\+ \/dev\/null/) f = ""
      next
    }
    /^@@ / {
      inhdr = 0
      if (match($0, /\+[0-9]+/)) n = substr($0, RSTART + 1, RLENGTH - 1) + 0
      next
    }
    !inhdr && f != "" && /^\+/ {
      line = substr($0, 2); sub(/\r$/, "", line)
      print f "\t" n >> meta
      print line >> text
      n++
    }
  '

if [[ ! -s "$TEXT" ]]; then
  exit 0
fi

FAIL=0

# report <kind> <label> <grep -n output file>: print file:line for each hit.
report() {
  local label="$1" hits="$2" idx
  while IFS= read -r idx; do
    [[ -n "$idx" ]] || continue
    IFS=$'\t' read -r f n < <(sed -n "${idx}p" "$META")
    echo "  $f:$n  [$label]"
  done < <(cut -d: -f1 "$hits" | sort -un)
}

# --- 1. conflict markers ---
if grep -nE '^(<<<<<<< |=======$|>>>>>>> )' "$TEXT" >"$TMP/hits" 2>/dev/null; then
  echo "publish-gate: FAIL conflict markers in added lines:"
  report "conflict marker" "$TMP/hits"
  FAIL=1
fi

# --- 2. denylist (local only) ---
if ((CI_MODE == 0)); then
  DENY="${PUBLISH_DENYLIST:-$HOME/.config/publish-denylist.txt}"
  if [[ ! -f "$DENY" ]]; then
    echo "publish-gate: no denylist at $DENY, skipping name check"
  else
    # strip comments, CRs, blank lines; terms are fixed strings, not regex
    sed -e 's/\r$//' -e '/^[[:space:]]*#/d' -e '/^[[:space:]]*$/d' "$DENY" >"$TMP/terms"
    if [[ -s "$TMP/terms" ]] && grep -niwF -f "$TMP/terms" "$TEXT" >"$TMP/hits" 2>/dev/null; then
      echo "publish-gate: FAIL denylist match (term not shown; see $DENY):"
      report "denylist" "$TMP/hits"
      FAIL=1
    fi
  fi
fi

# --- 3. secrets ---
if ((CI_MODE == 0)) && [[ "${PUBLISH_GATE_GITLEAKS:-1}" != 0 ]] && command -v gitleaks >/dev/null 2>&1 &&
   [[ "$MODE" == staged ]]; then
  # 'git' replaced 'protect' in gitleaks 8.19. Pick one by what exists, never by
  # exit status: a real finding also exits non-zero and must not trigger a retry.
  if gitleaks git --help >/dev/null 2>&1; then GL=(git); else GL=(protect); fi
  if ! gitleaks "${GL[@]}" --staged --redact --no-banner -v >"$TMP/gl" 2>&1; then
    echo "publish-gate: FAIL gitleaks found secrets (redacted):"
    sed 's/^/  /' "$TMP/gl"
    FAIL=1
  fi
else
  # Fallback set. Pieces are split so this file does not match itself.
  SECRET_RE='-----BEGIN[ A-Z]*PRIVATE KEY'
  SECRET_RE+='|sk-ant-[A-Za-z0-9_-]{20,}'
  SECRET_RE+='|sk-proj-[A-Za-z0-9_-]{20,}'
  SECRET_RE+='|gh[pousr]_[A-Za-z0-9]{36,}'
  SECRET_RE+='|github_pat_[A-Za-z0-9_]{22,}'
  SECRET_RE+='|(AKIA|ASIA)[0-9A-Z]{16}'
  if grep -nE -e "$SECRET_RE" "$TEXT" >"$TMP/hits" 2>/dev/null; then
    echo "publish-gate: FAIL possible secrets (value not shown):"
    report "secret" "$TMP/hits"
    FAIL=1
  fi
fi

if ((FAIL)); then
  echo "publish-gate: blocked. Fix the lines above, or bypass once with SKIP_PUBLISH_GATE=1."
  exit 1
fi
echo "publish-gate: ok"
