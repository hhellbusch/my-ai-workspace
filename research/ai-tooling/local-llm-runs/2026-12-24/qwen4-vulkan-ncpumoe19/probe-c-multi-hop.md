# c-multi-hop — qwen4-vulkan-ncpumoe19

## Answer

## Short answer

No. On a freshly installed laptop the overlay's `dnf` task fails with something like:

```
No match for argument: claude-code
Error: Unable to find a match: claude-code
```

## Why

Three facts combine:

1. **The repo is the only thing that makes the package resolvable.** `claude-code` doesn't exist in any base/AppStream/EPEL repo; it's served from `downloads.claude.ai`. Without `/etc/yum.repos.d/claude-code.repo`, `dnf` has no candidate for the name and errors out rather than skipping.

2. **The repo task's gate is now false.** `when: "'claude-code' in ws_packages"` reads the merged list built in `preflight.yml`. You removed `claude-code` from the shared `agents` profile, so `map(attribute='packages') | flatten | unique | sort` never produces it, and the `yum_repository` task is skipped. Nothing else in the playbook creates that repo file.

3. **Ordering makes it unrecoverable.** The overlay runs *after* `packages.yml`, so even a hypothetically reordered overlay couldn't have enabled the repo in time — and more importantly, the overlay's `dnf` task doesn't touch `ws_packages`, so the repo task's condition would still be false no matter where the overlay ran.

The failure is specific to a **fresh** laptop, which is exactly the case you care about. On a machine where you previously ran the shared profile (with `claude-code` still in the list), the package is already installed and `state: present` is a no-op that succeeds — so the bug stays hidden until the next reinstall.

## Smallest correct change

Put the repo definition in the private overlay, immediately before the install. It's self-contained, requires no edits to shared code, and is ordering-safe because the overlay is a single file executed top to bottom:

```yaml
- name: Add the Claude Code package repository
  ansible.builtin.yum_repository:
    name: claude-code
    baseurl: https://downloads.claude.ai/claude-code/rpm/stable
    gpgcheck: true
    gpgkey: https://downloads.claude.ai/keys/claude-code.asc
    repo_gpgcheck: true
    enabled: true
  become: true

- name: Install Claude Code
  ansible.builtin.dnf:
    name: claude-code
    state: present
  become: true
```

Both tasks are idempotent, so re-running is fine.

## If you'd rather not duplicate the repo block

Decouple the repo from the install list in `tasks/packages.yml` — adding a repo file is harmless when the package isn't installed:

```yaml
  when: ws_enable_claude_code | default(true)
```

or drop the `when:` entirely. Note that a fix which *keeps* the gate in `packages.yml` only works if the flag is set **before** that task runs, which an end-of-play overlay can't do — so don't try to have the overlay set a variable that `packages.yml` reads.

## What won't work

- **Moving `overlay.yml` earlier** — the repo task's condition is still false.
- **Having the overlay append to `ws_packages`** — the generic package-install task would then also try to install it, and you'd still need the repo defined before that task.
- **Putting `claude-code` back in the shared `agents` profile** — that defeats the whole point of keeping it off other machines.

## Quick verification

After the run, on the laptop:

```bash
dnf repoinfo claude-code   # should show the claude-code repo
rpm -q claude-code
```

And to confirm the negative case is actually being exercised, check that a second machine with the shared profile only (no overlay) has neither the repo file nor the package.

## Reasoning (7325 chars)

The user has an Ansible bootstrap. The preflight merges profile packages into `ws_packages`. The packages.yml task adds the Claude Code repo conditionally on `'claude-code' in ws_packages`. The overlay runs near the end, after packages. They removed `claude-code` from the shared profile and put a dnf install in the private overlay.

Question: on a freshly installed laptop, does this work?

Answer: No. Because the repo definition task is gated on `ws_packages` containing `claude-code`, which is now false. So the repo is never added. Then the overlay's dnf install runs later — with no repo providing the `claude-code` package — dnf will fail with "No match for argument: claude-code" / "Unable to find a match". Unless the package happens to be in some already-enabled repo (it isn't; it's from downloads.claude.ai).

Also note: even if the overlay ran before packages, ordering wouldn't help because the repo task is conditioned on the list. Also there's a secondary subtlety: `ws_packages` is used elsewhere presumably for installing packages — removing claude-code from the list also means it won't be installed by the normal package task, which is intended.

Also `unique | sort` — sorting isn't an issue. Another subtlety: `map(attribute='packages', default=[])` — the `default` in map attribute works in Jinja2 2.x+? `map(attribute=..., default=...)` is supported. Not the issue here.

Another potential subtlety: set_fact with a list — fine.

Also worth noting: the overlay's `when: private_overlay_stat.stat.exists` — presumably a stat task earlier. Fine.

Smallest correct change: options.

Option A: In the overlay, before the dnf install, add the same `yum_repository` task (or include a task file) — but "smallest correct change" — the cleanest minimal change is to make the repo task in packages.yml also trigger when the overlay wants it. E.g., add a variable `ws_extra_repos` or change the condition.

Let me think about what the "smallest correct change" is. Two candidates:

1. Move the repo-add into the overlay file itself (copy the yum_repository task above the dnf install in the private overlay). That's a single-task addition in the private file, no changes to shared code, and it's ordering-correct since the overlay runs as one file sequentially. But it duplicates the repo definition.

2. Keep the repo in packages.yml but broaden the condition: `when: "'claude-code' in ws_packages or 'claude-code' in ws_overlay_packages"` — requires the overlay to be included earlier, which breaks the ordering (overlay runs at the end).

3. Better: decouple the repo condition from the package list — always add the repo (harmless if unused), or gate on a separate boolean like `ws_install_claude_code`.

Actually the truly minimal and idiomatic: in the private overlay, add the repo task. But it's arguably better to have a dedicated fact.

Hmm, but there's another consideration: the overlay is a private file, so the "smallest correct change" that keeps shared code intact is to add the repo task to the overlay. However, a cleaner approach: define `ws_packages` to include overlay-declared packages before packages.yml runs. But the overlay is deliberately private and runs at the end.

I think the best answer: No, it fails. Explain: the repo is the only source of the package; the gate is on a list that no longer contains it; ordering means the overlay can't retroactively enable the repo before the repo task ran (and even if it could, the repo task's condition would still be false). dnf fails with "No match for argument".

Also mention: it fails on a *fresh* laptop specifically because there's no cached repo metadata / package already present. On a laptop where claude-code was already installed previously (from when it was in the shared list), the dnf install would be a no-op and succeed — masking the bug. That's a nice nuance: "freshly installed laptop" is exactly the case where it breaks.

Smallest correct change: I'd say — make the repo task's condition independent of the install list. E.g.:

```yaml
when: "'claude-code' in ws_packages or ws_claude_code | default(false)"
```

Hmm, but then the overlay sets the flag too late.

Let me settle: The minimal change that actually works is to add the repo definition in the overlay, immediately before the install:

```yaml
- name: Add the Claude Code package repository
  ansible.builtin.yum_repository:
    name: claude-code
    baseurl: https://downloads.claude.ai/claude-code/rpm/stable
    gpgcheck: true
    gpgkey: https://downloads.claude.ai/keys/claude-code.asc
    repo_gpgcheck: true
    enabled: true
  become: true

- name: Install Claude Code
  ansible.builtin.dnf:
    name: claude-code
    state: present
  become: true
```

This is 10 lines duplicated. Alternative minimal: change the packages.yml condition to something the overlay can influence *before* packages run. E.g., if the overlay is included at the end, we could instead have preflight also merge a `repos` attribute... but the private overlay isn't part of profile_data.

Actually, maybe the better "smallest correct change" is to not gate the repo on the package list at all, since adding a repo is idempotent and harmless:

```yaml
when: ws_install_claude_code | default('claude-code' in ws_packages)
```

Hmm, getting complicated. Let me present: primary answer = duplicate the repo task in the overlay (smallest change, self-contained, no shared-code edits, ordering-safe). And mention the alternative: if you'd rather not duplicate, move the repo definition out of the package-list gate — e.g. always define the repo (or gate it on a separate `ws_enable_claude_repo` fact) — but note that any fix that keeps the repo in packages.yml only works if the flag is set *before* that task runs, which the end-of-play overlay can't do.

Also worth noting: `dnf` vs `yum_repository` module — yum_repository manages /etc/yum.repos.d files, works on dnf systems too. Fine.

Another subtlety: `state: present` with dnf on a package not in a
