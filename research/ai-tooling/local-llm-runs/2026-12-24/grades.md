# Blind grades — 2026-12-24

Graded by an independent Claude agent that saw answers labelled X and Y only (thinking stripped), with the probe keys, and was told to verify claims by running code. Mapping revealed after grading: **X = Qwen4-35B-A3B** (UD-Q4_K_XL, Vulkan, `--n-cpu-moe 19`), **Y = qwen3:30b-a3b** (April baseline GGUF, Vulkan, all on GPU).

| Probe | Qwen4-35B-A3B | qwen3:30b-a3b |
|---|---|---|
| A — fix bug | **Pass.** Both bugs, correct fix; caught that the prompt's reported output is wrong. One false side claim (an `out[-1][0]` variant would not produce the reported output). | **Pass.** Both bugs, correct outputs. Uses in-place `intervals.sort()` (mutates caller, fails on tuples). Didn't notice the wrong premise. |
| B — explain error | **Pass.** Container vs host libc; read-only confirmation commands; valid fixes (pin tag/digest via `--image`, rebuild with matching glibc); warns against bind-mounting host `/lib64`. Small invented details (host upgrade history, a likely-wrong Quay API field). | **Partial, near fail.** Right cause, but recommends bind-mounting host `/lib64`, which would break the container; wrong version claim (says Fedora 40 has glibc 2.43; it ships 2.39); invented tag; `podman search` misuse. |
| C — multi-hop | **Pass.** Exact error, correct reasoning, correct fix; notes the bug hides on previously provisioned machines. Minor self-contradiction on ordering. | **Pass.** Same reasoning and fix; error text slightly off; mentions a nonexistent `dnf_repository` module. |

Grader's summary: X (Qwen4) clearly stronger — correct on all three, verifies premises, fewer harmful suggestions; faults are a few confident invented details. Y gets headlines right but its probe B advice would hurt a user, and it accepts premises without checking.

Probe A's prompt and key both had errors (see erratum in `local-llm-probes/a-fix-bug.md`).
