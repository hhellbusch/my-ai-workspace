#!/usr/bin/env bash
# closeout.sh — "run precommit, show me what is left, give me a URL".
#
#   scripts/closeout.sh          # checks + status + URLs + commit-group suggestions
#   scripts/closeout.sh --push   # same, then push the current branch
#
# Never commits. --push refuses on main/master, on a detached HEAD, when checks
# fail, and when the branch has diverged from its upstream. It sets an upstream
# (git push -u origin <branch>) when there is none.
set -euo pipefail

PUSH=0
case "${1:-}" in
  "") ;;
  --push) PUSH=1 ;;
  -h|--help) sed -n '2,9p' "$0"; exit 0 ;;
  *) echo "closeout: unknown argument: $1" >&2; exit 2 ;;
esac

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"

BRANCH="$(git symbolic-ref --quiet --short HEAD || true)"
REMOTE=origin
UPSTREAM="$(git rev-parse --abbrev-ref --symbolic-full-name '@{u}' 2>/dev/null || true)"
CHECKS_OK=1

hdr() { printf '\n== %s ==\n' "$1"; }

# DEFAULT is origin's default branch: what a PR compares against.
DEFAULT=""
for cand in "$(git symbolic-ref --quiet --short "refs/remotes/$REMOTE/HEAD" 2>/dev/null || true)" \
            "$REMOTE/main" "$REMOTE/master"; do
  if [[ -n "$cand" ]] && git rev-parse --verify --quiet "$cand" >/dev/null; then DEFAULT="$cand"; break; fi
done
# BASE is what the checks cover: commits not yet on upstream, else not yet on DEFAULT.
BASE="${UPSTREAM:-$DEFAULT}"

# ---------- 1. checks ----------
hdr "Checks"
echo "branch: ${BRANCH:-(detached HEAD)}  upstream: ${UPSTREAM:-none}  base: ${BASE:-none}"

if [[ -x .githooks/pre-commit ]]; then
  echo "-- pre-commit hook on staged changes"
  bash .githooks/pre-commit || CHECKS_OK=0
fi

if [[ -n "$BASE" ]] && [[ -n "$(git rev-list "$BASE..HEAD" 2>/dev/null | head -1)" ]]; then
  echo "-- publish gate on commits not yet on $BASE"
  MB="$(git merge-base "$BASE" HEAD)"
  bash scripts/publish-gate.sh --range "$MB..HEAD" || CHECKS_OK=0
  # quotepath off: otherwise non-ASCII names come back quoted and never match.
  CHANGED_MD="$(git -c core.quotepath=off diff --name-only --diff-filter=ACMR "$MB..HEAD")"
  if grep -qE '\.md$|^scripts/check-' <<<"$CHANGED_MD"; then
    echo "-- markdown checks (branch touches markdown)"
    # --ci off GitHub only sees uncommitted files, so name the committed ones.
    mapfile -t FM_FILES < <(grep -E '^(devops|docs)/.*\.md$' <<<"$CHANGED_MD" || true)
    if ((${#FM_FILES[@]})); then
      python3 scripts/check-review-frontmatter.py "${FM_FILES[@]}" || CHECKS_OK=0
    fi
    python3 scripts/check-indexes.py || CHECKS_OK=0
    bash scripts/check-agents-size.sh || CHECKS_OK=0
    bash scripts/check-markdown-links.sh || CHECKS_OK=0
  fi
fi
if ((CHECKS_OK)); then echo "checks: ok"; else echo "checks: FAILED"; fi

# ---------- 2. uncommitted / unpushed ----------
unpushed() { # run inside a repo
  local up n
  up="$(git rev-parse --abbrev-ref --symbolic-full-name '@{u}' 2>/dev/null || true)"
  if [[ -n "$up" ]]; then
    n="$(git rev-list --count "$up..HEAD")"
    echo "  unpushed vs $up: $n commit(s)"
    ((n == 0)) || git log --oneline "$up..HEAD" | sed 's/^/    /'
  else
    echo "  no upstream configured"
  fi
}

hdr "Repo: $(basename "$ROOT")"
STATUS="$(git status --porcelain)"
if [[ -n "$STATUS" ]]; then
  echo "  uncommitted:"; sed 's/^/    /' <<<"$STATUS"
else
  echo "  uncommitted: none"
fi
unpushed

if [[ -f .gitmodules ]]; then
  hdr "Submodules"
  while IFS= read -r sm; do
    [[ -n "$sm" ]] || continue
    if ! git -C "$sm" rev-parse --git-dir >/dev/null 2>&1 ||
       [[ "$(git -C "$sm" rev-parse --show-toplevel 2>/dev/null)" != "$ROOT/$sm" ]]; then
      echo "-- $sm: not initialised"; continue
    fi
    echo "-- $sm"
    s="$(git -C "$sm" status --porcelain)"
    if [[ -n "$s" ]]; then echo "  uncommitted:"; sed 's/^/    /' <<<"$s"; else echo "  uncommitted: none"; fi
    (cd "$sm" && unpushed)
  done < <(git config -f .gitmodules --get-regexp '^submodule\..*\.path$' | awk '{print $2}')
fi

# ---------- 3. URLs ----------
hdr "GitHub URLs"
RURL="$(git remote get-url "$REMOTE" 2>/dev/null || true)"
WEB=""
if [[ "$RURL" =~ github\.com[:/]([^/]+)/([^/]+)$ ]]; then
  WEB="https://github.com/${BASH_REMATCH[1]}/${BASH_REMATCH[2]%.git}"
fi
if [[ -z "$WEB" || -z "$BRANCH" ]]; then
  echo "  no GitHub remote or detached HEAD; skipping"
else
  echo "  branch:  $WEB/tree/$BRANCH"
  if [[ -n "$DEFAULT" ]]; then
    echo "  compare: $WEB/compare/${DEFAULT#"$REMOTE"/}...$BRANCH"
    MB="$(git merge-base "$DEFAULT" HEAD)"
    CHANGED="$(git -c core.quotepath=off diff --name-only --diff-filter=ACMR "$MB..HEAD")"
    if [[ -n "$CHANGED" ]]; then
      echo "  files changed on branch (links work once the branch is pushed):"
      while IFS= read -r f; do echo "    $WEB/blob/$BRANCH/$f"; done <<<"$CHANGED"
    fi
  fi
fi

# ---------- 4. commit-group suggestions ----------
if [[ -n "$STATUS" ]]; then
  hdr "Suggested commit groups (not run)"
  git -c core.quotepath=off status --porcelain | cut -c4- | sed 's/^.* -> //' | tr -d '"' |
    awk -F/ '{ print (NF > 1) ? ((NF > 2) ? $1 "/" $2 : $1) : "(root)" }' | sort -u |
    while IFS= read -r grp; do
      if [[ "$grp" == "(root)" ]]; then
        echo "  git add <top-level files>"
      else
        echo "  git add $grp  # then: git commit -m '<type>($grp): ...'"
      fi
    done
fi

# ---------- 5. push ----------
if ((PUSH)); then
  hdr "Push"
  if [[ -z "$BRANCH" ]]; then echo "refusing: detached HEAD" >&2; exit 1; fi
  if [[ "$BRANCH" == main || "$BRANCH" == master ]]; then
    echo "refusing: will not push $BRANCH from closeout (use a feature branch)" >&2; exit 1
  fi
  if ((!CHECKS_OK)); then echo "refusing: checks failed" >&2; exit 1; fi
  git fetch "$REMOTE" --quiet
  # A branch cut from origin/main tracks origin/main; that is a base, not a push target.
  PUSH_UP="$UPSTREAM"
  if [[ -n "$PUSH_UP" && "${PUSH_UP#*/}" != "$BRANCH" ]]; then PUSH_UP=""; fi
  CMP="$PUSH_UP"
  if [[ -z "$CMP" ]] && git rev-parse --verify --quiet "refs/remotes/$REMOTE/$BRANCH" >/dev/null; then
    CMP="$REMOTE/$BRANCH"   # same-named remote branch exists but is not tracked
  fi
  if [[ -n "$CMP" ]]; then
    read -r behind ahead < <(git rev-list --left-right --count "$CMP...HEAD")
    if ((behind > 0 && ahead > 0)); then
      echo "refusing: $BRANCH has diverged from $CMP ($ahead ahead, $behind behind); rebase or merge first" >&2; exit 1
    elif ((behind > 0)); then
      echo "nothing to push: $BRANCH is $behind behind $CMP; pull first" >&2; exit 1
    elif ((ahead == 0)); then
      echo "nothing to push: $BRANCH is up to date with $CMP"; exit 0
    fi
  fi
  if [[ -n "$PUSH_UP" ]]; then
    git push "$REMOTE" "$BRANCH"
  else
    git push -u "$REMOTE" "$BRANCH"
  fi
  if [[ -n "$WEB" ]]; then echo "pushed: $WEB/tree/$BRANCH"; fi
fi

if ((CHECKS_OK)); then exit 0; else exit 1; fi
