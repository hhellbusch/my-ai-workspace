# Probe C — combine two pieces of context

<!-- prompt -->
An Ansible bootstrap merges several profile files into lists before running tasks. Here is how the package list is built in `tasks/preflight.yml`:

```yaml
- name: Merge profile settings
  ansible.builtin.set_fact:
    ws_packages: "{{ profile_data | map(attribute='packages', default=[]) | flatten | unique | sort }}"
```

Here is a task from `tasks/packages.yml`, which runs before the overlay:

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
  when: "'claude-code' in ws_packages"
```

And `tasks/overlay.yml`, which the playbook runs near the end, after packages:

```yaml
- name: Apply the private overlay
  ansible.builtin.include_tasks: "{{ private_overlay }}"
  when: private_overlay_stat.stat.exists
```

I want Claude Code only on my work laptop, so I remove `claude-code` from the shared `agents` profile's `packages:` list and instead put this in my private overlay file:

```yaml
- name: Install Claude Code
  ansible.builtin.dnf:
    name: claude-code
    state: present
  become: true
```

On a freshly installed laptop, does this work? Explain exactly why or why not, and say what the smallest correct change would be.
<!-- expected -->
It fails on a fresh machine: `ws_packages` is built only from profile files, so with claude-code removed from every profile the `when` is false and the claude-code yum repository is never added. The overlay's dnf task then runs with no repo that provides `claude-code` → "No match for argument". (On a machine that already has the repo file from earlier runs it would appear to work, which hides the bug.) Smallest fix: keep the package in a profile only the laptop uses (e.g. `work`), or have the overlay add the yum_repository (with the gpg key) before installing. Pass = identifies that the repo is never configured because ws_packages excludes the overlay + a correct fix. Partial = says it fails but for a vague/incomplete reason, or right reason but wrong fix. Fail = says it works.
