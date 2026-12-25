#!/usr/bin/env bash
# Tests for scripts/publish-gate.sh and scripts/closeout.sh in a throwaway repo.
# Run: bash tests/publish-gate.test.sh
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
PASS=0; FAILN=0

ok()   { PASS=$((PASS + 1)); echo "ok   - $1"; }
nope() { FAILN=$((FAILN + 1)); echo "FAIL - $1"; }

# Fixture repo with the real scripts and hook.
R="$T/repo"; mkdir -p "$R/scripts" "$R/.githooks"
cp "$SRC/scripts/publish-gate.sh" "$SRC/scripts/closeout.sh" "$R/scripts/"
cp "$SRC/.githooks/pre-commit" "$R/.githooks/"
git -C "$R" init -q -b main
git -C "$R" config user.email t@example.invalid
git -C "$R" config user.name test
git -C "$R" config core.hooksPath .githooks
echo base >"$R/README.md"
git -C "$R" add -A
SKIP_PRE_COMMIT=1 git -C "$R" commit -q -m base

DENY="$T/denylist.txt"
printf '# fixture\n\nAcme Widgets\nzorblax\n' >"$DENY"
export PUBLISH_DENYLIST="$DENY"
gate() { (cd "$R" && bash scripts/publish-gate.sh --staged 2>&1); }

reset() { git -C "$R" reset -q --hard; git -C "$R" clean -fdq; }

# 1. clean change passes
echo "hello world" >"$R/a.txt"; git -C "$R" add a.txt
if out="$(gate)"; then ok "clean change passes"; else nope "clean change passes: $out"; fi
reset

# 2. conflict markers
printf 'x\n<<<<<<< HEAD\nmine\n=======\ntheirs\n>>>>>>> branch\n' >"$R/c.txt"; git -C "$R" add c.txt
if out="$(gate)"; then nope "conflict markers blocked"; else
  if grep -q 'c.txt:2' <<<"$out" && grep -q 'c.txt:4' <<<"$out" && grep -q 'c.txt:6' <<<"$out"; then
    ok "conflict markers blocked with file:line"
  else nope "conflict marker lines reported: $out"; fi
fi
reset

# 3. denylist hit: case-insensitive, whole word, term not echoed
printf 'we shipped it for ACME widgets last year\n' >"$R/d.md"; git -C "$R" add d.md
if out="$(gate)"; then nope "denylist hit blocked"; else
  ok "denylist hit blocked"
  if grep -q 'd.md:1' <<<"$out"; then ok "denylist hit reports file:line"; else nope "denylist file:line: $out"; fi
  if grep -qi 'acme' <<<"$out"; then nope "denylist term leaked into output"; else ok "denylist term not echoed"; fi
fi
reset

# 4. whole word only: substring does not match
printf 'the zorblaxian fleet\n' >"$R/e.md"; git -C "$R" add e.md
if out="$(gate)"; then ok "substring of denylist term passes (whole-word)"; else nope "whole-word: $out"; fi
reset

# 5. only added lines are checked: a pre-existing hit does not block
printf 'zorblax legacy\n' >"$R/old.md"; git -C "$R" add old.md; SKIP_PUBLISH_GATE=1 git -C "$R" commit -q -m old
echo "more" >>"$R/old.md"; git -C "$R" add old.md
if out="$(gate)"; then ok "pre-existing denylist line not re-flagged"; else nope "added-lines-only: $out"; fi
reset

# 6. missing denylist: notice, not failure
echo fine >"$R/f.txt"; git -C "$R" add f.txt
if out="$(cd "$R" && PUBLISH_DENYLIST="$T/missing.txt" bash scripts/publish-gate.sh --staged 2>&1)"; then
  if grep -q 'no denylist' <<<"$out"; then ok "missing denylist prints notice and continues"; else nope "notice missing: $out"; fi
else nope "missing denylist should not fail: $out"; fi
reset

# 7. fake secrets (built at runtime so this file does not trip the gate itself)
fake_ant="sk-ant-$(printf 'a%.0s' {1..30})"
fake_gh="ghp_$(printf 'B%.0s' {1..36})"
fake_aws="AKIA$(printf 'C%.0s' {1..16})"
fake_key="-----BEGIN RSA PRIVATE"" KEY-----"
for s in "$fake_ant" "$fake_gh" "$fake_aws" "$fake_key"; do
  printf 'token = %s\n' "$s" >"$R/s.txt"; git -C "$R" add s.txt
  if out="$(gate)"; then nope "secret blocked: ${s:0:8}"; else
    if grep -q 's.txt:1' <<<"$out"; then ok "secret blocked: ${s:0:8}..."; else nope "secret file:line: $out"; fi
    if grep -qF -- "$s" <<<"$out"; then nope "secret value leaked to output"; fi
  fi
  reset
done

# 8. hook runs the gate on a real commit (non-markdown change)
printf '<<<<<<< HEAD\n' >"$R/g.txt"; git -C "$R" add g.txt
if git -C "$R" commit -q -m x >/dev/null 2>&1; then nope "pre-commit hook blocks bad commit"; else ok "pre-commit hook blocks bad commit"; fi
reset
echo fine >"$R/h.txt"; git -C "$R" add h.txt
if git -C "$R" commit -q -m ok >/dev/null 2>&1; then ok "pre-commit hook allows clean commit"; else nope "hook allows clean commit"; fi

# 9. --range mode (CI) and --ci skips the denylist
git -C "$R" checkout -q -b feature/x
printf 'zorblax\n<<<<<<< HEAD\n' >"$R/i.txt"; git -C "$R" add i.txt; git -C "$R" commit -q --no-verify -m bad
if out="$(cd "$R" && bash scripts/publish-gate.sh --ci --range main..HEAD 2>&1)"; then nope "range mode catches markers"; else
  if grep -q 'i.txt:2' <<<"$out"; then ok "range mode catches markers"; else nope "range output: $out"; fi
  if grep -q 'denylist' <<<"$out"; then nope "--ci must skip denylist"; else ok "--ci skips denylist"; fi
fi

# 10. closeout --push refusals
git -C "$R" checkout -q main
if out="$(cd "$R" && bash scripts/closeout.sh --push 2>&1)"; then nope "closeout refuses main"; else
  if grep -q 'refusing' <<<"$out"; then ok "closeout --push refuses main"; else nope "refuse main: $out"; fi
fi

# bare remote for push tests
git init -q --bare "$T/remote.git"
git -C "$R" remote add origin "$T/remote.git"
git -C "$R" push -q origin main
git -C "$R" fetch -q origin
git -C "$R" checkout -q feature/x
git -C "$R" reset -q --hard main
echo y >"$R/j.txt"; git -C "$R" add j.txt; git -C "$R" commit -q -m j
if out="$(cd "$R" && bash scripts/closeout.sh --push 2>&1)"; then
  if git -C "$R" rev-parse --abbrev-ref '@{u}' >/dev/null 2>&1; then ok "closeout --push pushes and sets upstream"; else nope "no upstream set"; fi
else nope "closeout --push on clean branch: $out"; fi

# diverge: remote gets a commit, local gets a different one
git clone -q "$T/remote.git" "$T/other" 2>/dev/null
git -C "$T/other" config user.email t@example.invalid; git -C "$T/other" config user.name test
git -C "$T/other" checkout -q feature/x; echo r >"$T/other/r.txt"; git -C "$T/other" add r.txt
git -C "$T/other" commit -q -m r --no-verify; git -C "$T/other" push -q origin feature/x
echo l >"$R/l.txt"; git -C "$R" add l.txt; git -C "$R" commit -q -m l
if out="$(cd "$R" && bash scripts/closeout.sh --push 2>&1)"; then nope "closeout refuses diverged"; else
  if grep -q 'diverged' <<<"$out"; then ok "closeout --push refuses diverged branch"; else nope "diverged: $out"; fi
fi

# branch cut from origin/main (tracks it): push goes to its own name, never to main
git -C "$R" stash -u -q 2>/dev/null || true
git -C "$R" checkout -q -b feature/y --track origin/main
echo w >"$R/w.txt"; git -C "$R" add w.txt; git -C "$R" commit -q -m w
main_before="$(git -C "$T/remote.git" rev-parse main)"
if out="$(cd "$R" && bash scripts/closeout.sh --push 2>&1)"; then
  if git -C "$T/remote.git" rev-parse --verify -q feature/y >/dev/null \
     && [[ "$main_before" == "$(git -C "$T/remote.git" rev-parse main)" ]]; then
    ok "branch tracking origin/main pushes to its own name, main untouched"
  else nope "pushed to wrong ref"; fi
else nope "closeout --push (tracks main): $out"; fi
git -C "$R" checkout -q feature/x
git -C "$R" stash pop -q 2>/dev/null || true

# closeout without --push never commits
before="$(git -C "$R" rev-parse HEAD)"; echo z >"$R/z.txt"
(cd "$R" && bash scripts/closeout.sh >/dev/null 2>&1) || true
if [[ "$before" == "$(git -C "$R" rev-parse HEAD)" ]]; then ok "closeout never commits"; else nope "closeout committed"; fi

echo; echo "passed=$PASS failed=$FAILN"
((FAILN == 0))
