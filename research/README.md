# Research

Research workspaces containing fetched sources, analysis findings, and assessments. Each directory is a self-contained research exercise created using the [research-and-analyze skill](../.agents/skills/research-and-analyze/SKILL.md).

## Contents

| Directory | Topic | Sources | Key output |
|---|---|---|---|
| `agent-loop-hangs/` | Agent loop hang/stop symptom investigation — session log analysis | 1 session log | [journal.md](agent-loop-hangs/journal.md) |
| `openshift-ai-llm-deployment/` | Verification of Jared Burck's enterprise LLM deployment article | 53 of 62 references fetched | [assessment.md](openshift-ai-llm-deployment/assessment.md) |
| `nvidia-gpu-operator-ocp418/` | NVIDIA GPU Operator production impact on OCP 4.18 | Single analysis | [analysis.md](nvidia-gpu-operator-ocp418/analysis.md) |
| `openshift-gpu/` | GPU node management on bare-metal OpenShift | Complete — sources cleaned up | [docs/ai-engineering/openshift-gpu-node-management.md](../docs/ai-engineering/openshift-gpu-node-management.md) |
| `zen-karate-philosophy/` | Zen Buddhism, karate, and applied philosophy for life and work | In progress | [personal-notes.md](zen-karate-philosophy/personal-notes.md), [curated-reading.md](zen-karate-philosophy/curated-reading.md) |
| `3blue1brown/` | Deep Learning series transcripts (neural networks, transformers, attention, LLMs) | 5 videos fetched | [README.md](3blue1brown/README.md) |
| `ai-engineering-public/` | Public talks supporting the AI-engineering essay track | Transcript(s) on disk | [README.md](ai-engineering-public/README.md) |
| `miessler-single-da-thesis/` | Daniel Miessler's "We're All Building a Single Digital Assistant" — DA thesis verification | 1 transcript | [assessment.md](miessler-single-da-thesis/assessment.md) |
| `pai-kai-paude/` | PAI/Kai architecture + Paude integration signals + essay groundwork | 1 transcript, 3 findings batches | [assessment.md](pai-kai-paude/assessment.md) |
| `paude-integration/` | Trying out paude: agents in network-filtered containers — brief, phase plans, task specs, findings | Paused after the first real task | [BRIEF.md](paude-integration/BRIEF.md), [ROADMAP.md](paude-integration/ROADMAP.md) |
| `paude-skills/` | What agents get wrong with paude, and the skills written against it | Done | [SKILLS-SPEC.md](paude-skills/SKILLS-SPEC.md) |
| `ai-tooling/` | Local LLM setup — sparring notes + hands-on experiment journal | N/A | [local-llm-experiment-journal.md](ai-tooling/local-llm-experiment-journal.md), [local-llm-setup-sparring-notes.md](ai-tooling/local-llm-setup-sparring-notes.md) |
| `enkamp-shi-heng-yi-mastery/` | Jesse Enkamp × Shi Heng Yi — mastery, discipline, and martial arts philosophy (YouTube transcript) | 1 transcript | [assessment.md](enkamp-shi-heng-yi-mastery/assessment.md) |
| `framework-efficacy/` | Zanshin framework efficacy measurement — intervention log, counterfactual comparisons, and research protocol | Ongoing | [README.md](framework-efficacy/README.md), [intervention-log.md](framework-efficacy/intervention-log.md) |
| `youtube-sources-apr2026/` | YouTube source transcripts collected April 2026 | Raw sources | `sources/` |
| `ai-engineering-talks-apr-2026/` | April 2026 AI engineering talks — transcripts and analysis | Transcripts on disk | [README.md](ai-engineering-talks-apr-2026/README.md) |
| `devops/` | DevOps research — transcripts and analysis | Sources on disk | [README.md](devops/README.md) |
| `personal-agent-gateway/` | Personal Agent Gateway architecture — gateway, memory, proactivity | 1 transcript | [README.md](personal-agent-gateway/README.md) · [library entry](../library/alex-krentsel-personal-agent-gateway-deep-dive.md) |
| `harness-engineering/` | Agent harness first principles (Tejas Kumar) | 1 transcript | [README.md](harness-engineering/README.md) · [library entry](../library/tejas-kumar-harnesses-in-ai.md) |
| `ocp-container-density-overcommit/` | Bare-metal OCP packing: CRO, VPA/HPA, LimitRange, node allocatable, maxPods | 12 of 12 fetched | [paths.md](ocp-container-density-overcommit/paths.md) · [library stub](../library/ocp-container-density-overcommit.md) |
| `ocp-namespace-guardrails/` | Namespace limits beyond CPU/memory — etcd object counts, ResourceQuota tiers | Web sources cited | [guide](../devops/ocp/guides/namespace-guardrails/README.md) |
| `ocp-vmware-vs-baremetal-perf/` | OpenShift on VMware vs bare metal — benchmark literature, fair test design, lab plan | In progress | [DOE](ocp-vmware-vs-baremetal-perf/design-of-experiments.md) · [journal](ocp-vmware-vs-baremetal-perf/journal.md) |
| `how-llms-work/` | How large language models work — transformer, tokenization, next-token, post-training | 14 of 16 fetched | [README](how-llms-work/README.md) · [library stub](../library/how-llms-work.md) |
| `matt-pocock-fixing-pr-bottleneck/` | Matt Pocock (AI Engineer) — PR bottleneck, brakes, review skills | 1 transcript | [assessment.md](matt-pocock-fixing-pr-bottleneck/assessment.md) · [library](../library/matt-pocock-fixing-pr-bottleneck.md) |
| `lauren-tan-all-code-is-slop/` | Lauren Tan (AI Engineer) — trust pyramid, lint over prose, verification before a factory | 1 transcript | [README.md](lauren-tan-all-code-is-slop/README.md) · [library](../library/lauren-tan-all-code-is-slop.md) |
| `theo-t3gg-2026-q4/` | Theo (t3.gg), Oct–Dec 2026 — model selection, orchestration, skills, hill-climbing context; Gemini map vs Sonnet extractions cross-check | 34 transcripts | [findings.md](theo-t3gg-2026-q4/findings.md) · [library](../library/theo-t3gg-2026-q4.md) |
| `agent-memory-workstream-portfolio/` | Agent memory products (Hindsight et al.) vs git workstream/portfolio | 5 sources + landscape | [assessment](agent-memory-workstream-portfolio/assessment.md) · [handoff](agent-memory-workstream-portfolio/handoff-prompt.md) |
| `software-systems-maturity/` | Resurrect 2016–2017 maturity deck — trailhead + axis deep dives | Done (pending PR merge) | [trailhead](../docs/ai-engineering/software-systems-maturity.md) · [deep dives](../docs/ai-engineering/maturity/README.md) · [artifact map](software-systems-maturity/findings/artifact-map.md) |
| `plural-sh/` | What Plural does, and how it sits next to ACM, Argo CD, and OpenShift | 16 of 16 fetched | [public note](../docs/ai-engineering/plural-and-the-red-hat-fleet.md) · [assessment](plural-sh/assessment.md) |
| `redhat-agentic-tooling/` | Public Red Hat and upstream agent, MCP, and sandbox projects | Landscape, no console trial | [landscape](redhat-agentic-tooling/landscape.md) |
| `zach-lloyd-factory-engineering/` | Zach Lloyd (Warp) — software engineering as factory engineering | 1 transcript | [README](zach-lloyd-factory-engineering/README.md) · [library](../library/zach-lloyd-factory-engineering.md) |
| `idrac-vault-credentials/` | iDRAC / BMC credential lifecycle vs HashiCorp Vault | Gather complete | [README](idrac-vault-credentials/README.md) · [library stub](../library/idrac-vault-credentials.md) |
| `gpu-gitops-workflow/` | GPU management in the GitOps framework: current state and gaps | In progress | [README](gpu-gitops-workflow/README.md) |
| `chrismdp-revealjs/` | Chris Parsons (AI Engineer) — Ralph loops workshop | 1 transcript | [library](../library/chris-parsons-ralph-loops.md) |
| `ingest-queue/` | YouTube transcripts for library entries, one file per video | Transcripts on disk | [library entries](../library/README.md) |

## Structure Convention

Each research workspace follows this layout:

```
research/{topic}/
├── manifest.md          # Reference tracking (URL, status, file path)
├── sources/             # Fetched source content (one .md per reference)
├── findings/            # Per-batch analysis results
├── assessment.md        # Final synthesized assessment
└── verification-notes-*.md  # Earlier partial analyses (if any)
```

See [Building a Research Skill](../docs/case-studies/building-a-research-skill.md) for the full story behind this workflow.
