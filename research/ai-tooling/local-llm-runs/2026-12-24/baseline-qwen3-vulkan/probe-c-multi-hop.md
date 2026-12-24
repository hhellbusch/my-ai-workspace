# c-multi-hop — baseline-qwen3-vulkan

## Answer

### Analysis of the Current Setup

The issue is that **the repository setup task in `tasks/packages.yml` is conditional on `claude-code` being present in `ws_packages`**, which is built from profile files *before* the private overlay is processed. Here's why it fails:

1. **`preflight.yml` merges profiles into `ws_packages`**  
   This happens *early* in the playbook (before `packages.yml` and `overlay.yml`).  
   → You removed `claude-code` from the shared `agents` profile, so `ws_packages` **does not contain `claude-code`**.

2. **`packages.yml` runs before the overlay**  
   ```yaml
   - name: Add the Claude Code package repository
     ansible.builtin.yum_repository:
       ...
     when: "'claude-code' in ws_packages"  # ❌ This fails because `ws_packages` lacks 'claude-code'
   ```
   → Since `ws_packages` doesn't contain `claude-code`, the repository **is never added**.

3. **`overlay.yml` runs later**  
   Your private overlay contains *only* the installation task:
   ```yaml
   - name: Install Claude Code
     ansible.builtin.dnf:
       name: claude-code
       state: present
     become: true
   ```
   → But the repository is missing → **`dnf` fails to find `claude-code`** (package not available).

---

### Why It Fails on a Fresh Install
- The repository (`https://downloads.claude.ai/...`) is **never added** because `ws_packages` doesn't include `claude-code`.
- The private overlay runs *after* `packages.yml`, so it has no chance to add the repository *before* the `dnf` task runs.
- **Result**: `dnf` fails with `Package 'claude-code' not found`.

---

### Smallest Correct Change
**Add the repository setup *in your private overlay* (before the installation task)**.  
This ensures the repository is added *just in time* for the `dnf` installation.

#### Corrected Private Overlay File:
```yaml
# Your private overlay file (e.g., `private_overlay.yml`)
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

---

### Why This Works
1. The `yum_repository` task runs **in the private overlay** (via `include_tasks` in `overlay.yml`).
2. It adds the repository *before* the `dnf` task runs.
3. The `dnf` task now finds the package in the newly added repository.
4. **No changes to `packages.yml` or profile files are needed** (you correctly removed `claude-code` from shared profiles).

---

### Key Insight
- **`ws_packages` is built *before* the private overlay is processed** (it only includes data from profile files).
- **Private overlay tasks run *after* all profile-based tasks** (like `packages.yml`), so they *cannot* influence `ws_packages`.
- **Solution**: Handle *all* steps for `claude-code` (repo + install) **within the private overlay**.

> 💡 **Note**: The `yum_repository` module is used here (not `dnf_repository`) because `yum_repository` is the standard for RHEL/CentOS/Fedora systems and works with `dnf` for package installation. This is the correct Ansible module for adding repositories.

## Reasoning (8006 chars)

We are given a scenario where the user wants to install "Claude Code" only on their work laptop, so they remove it from the shared `agents` profile and instead add it to their private overlay.

The current setup in the playbook:

1. The `preflight.yml` task merges the `packages` list from all profiles (including the shared `agents` profile) and sets `ws_packages` as a fact. This fact is used to determine which packages to install.

2. The `packages.yml` task (run before the overlay) adds the repository for "Claude Code" only if `claude-code` is in `ws_packages`.

3. The `overlay.yml` task (run near the end) includes the private overlay file, which contains the task to install the package.

The user's plan:
- Remove `claude-code` from the shared `agents` profile's `packages` list (so it won't be in `ws_packages`).
- Then, in their private overlay, they add a task to install the package using `dnf` (or `yum`).

However, note that the repository task in `packages.yml` is conditional on `claude-code` being in `ws_packages`. Since they removed it from the shared profile and the private overlay is not processed until after `packages.yml`, the `ws_packages` fact does not include `claude-code` at the time `packages.yml` runs. Therefore, the repository task (which adds the repository) will not run.

But the private overlay (which contains the installation task) runs after `packages.yml` (in `overlay.yml`). So the repository is never added, and the installation of `claude-code` will fail because the repository is missing.

Why?
- The `packages.yml` task runs before the overlay (as per the task order: `preflight.yml` -> `packages.yml` -> ... -> `overlay.yml`).
- The `packages.yml` task conditionally adds the repository only if `claude-code` is in `ws_packages`.
- The `ws_packages` fact is built from the profiles (including the shared `agents` profile) and does not include `claude-code` (because the user removed it from the shared profile and the private overlay is not considered in the profile merge for `ws_packages`).
- Therefore, the repository is not added.
- Then, in the private overlay, they try to install `claude-code` using `dnf`, but the repository is not present, so the package cannot be found.

What is the smallest correct change?

We have two options:

Option 1: Move the repository addition to the private overlay.
But note: The repository task in `packages.yml` is written to run conditionally on `ws_packages`. We cannot change the `packages.yml` task to look at the private overlay because the private overlay is not part of the profile data at the time `ws_packages` is built.

Option 2: Instead of having the repository task in `packages.yml`, we could have it in the private overlay. However, the existing task in `packages.yml` is already conditionally running. We don't want to run the repository for every profile that might have `claude-code` in the shared profile (if it's not in the shared profile, we want to avoid adding the repository unnecessarily). But note: the user is removing it from the shared profile, so we don't want to add it for the shared profile, but we do want it for the private overlay.

But note: the `packages.yml` task is only adding the repository for the `claude-code` package. So if we want to install `claude-code` on a specific machine (via private overlay), we must also add the repository for that machine.

Therefore, the smallest change is to move the repository addition to the private overlay, and then the installation task.

Alternatively, we could change the `packages.yml` task to also consider the private overlay? But that would complicate the structure because the private overlay is not part of the profile data (it's a separate file). The current design does not merge the private overlay into the profile data for the `ws_packages` fact.

So the correct approach is to have the repository setup and the package installation in the private overlay.

But note: the user already has the installation task in the private overlay. They are missing the repository setup.

Therefore, the smallest change is to add the repository setup in the private overlay file, right before the installation task.

So the private overlay file should look like:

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

Alternatively, we could use `dnf` for the installation (as the user did) and `yum_repository` for the repository (which is the standard way for RHEL-based systems).

Why is the current setup in the private overlay insufficient? Because without the repository, the `dnf` task will fail.

Therefore, the smallest correct change is to add the repository setup task in the private overlay.

But note: the user might have multiple packages to install from the same repository? Then it's good to have the repository setup once. However, in this case, we are only installing one package, so it's safe to have the repository setup in the private overlay.

Alternatively, we could leave the repository setup in `packages.yml` and change the condition to also look at the private overlay? But that would require a major refactoring because the private overlay is not available at the time `ws_packages` is built.

Given the current structure, the private overlay is the only place where we can add the repository for the specific machine.

So the answer is: the current setup (only having the installation task) will fail because the repository is missing. The smallest correct change is to add the repository setup in the private overlay file.

Let's write the exact change:

In the private overlay file (the one that is included by `overlay.yml`
