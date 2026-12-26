---
review:
  status: unreviewed
  notes: "Deep dive index for software systems maturity — links trailhead to per-axis guides."
---

# Software Systems Maturity — deep dives

**Audience:** Readers who finished the [trailhead](../software-systems-maturity.md) and want level detail, anti-patterns, and **example evidence** paths in this repository.

**Purpose:** One document per axis (or closely related axis group). Each deep dive is JBGE — sufficient to assess and prioritize, with room to grow. **Example evidence** sections illustrate practices; they do not score Field Notes — see [navigation vs benchmark](../maturity-as-navigation-not-benchmark.md).

**Related:** [Artifact map](../../../research/software-systems-maturity/findings/artifact-map.md) · [Trailhead](../software-systems-maturity.md) · [Assessment worksheet](worksheet.md) · [Joel Test appendix](joel-test-appendix.md) · [DORA / AI research note](../../../research/software-systems-maturity/findings/dora-accelerate-and-ai-systems.md)

---

## Deep dives

| Layer | Axis | Document |
|---|---|---|
| Build | Source control | [source-control.md](source-control.md) |
| Build | Code quality | [code-quality.md](code-quality.md) |
| Build | Testing & verification | [testing-and-verification.md](testing-and-verification.md) |
| Build | Architecture & change | [architecture-and-change.md](architecture-and-change.md) |
| Ship | Builds & artifacts | [builds-and-artifacts.md](builds-and-artifacts.md) |
| Ship | Deployment & release | [deployment-and-release.md](deployment-and-release.md) |
| Ship | Data management | [data-management.md](data-management.md) |
| Run | Monitoring & reliability | [monitoring-and-reliability.md](monitoring-and-reliability.md) |
| Protect | Security & secrets | [security-and-secrets.md](security-and-secrets.md) |
| Know | Documentation & knowledge | [documentation-and-knowledge.md](documentation-and-knowledge.md) |
| Scale | Platform & fleet | [platform-as-accelerator.md](platform-as-accelerator.md) |
| Automate | AI agents & harnesses | [ai-agents-and-harnesses.md](ai-agents-and-harnesses.md) |
| People | Team practices | [team-practices.md](team-practices.md) |
| Product *(optional)* | Product discovery | [product-discovery.md](product-discovery.md) |

All entries are **v2** — axis iteration with deck lineage, example evidence, optional DORA touchpoints, and AI-era notes where relevant (2026-08-12).

### Floor vs ladder (zanshin kihon)

**Kihon** ([`kit/kihon/`](https://github.com/hhellbusch/zanshin-pi-extension/tree/main/kit/kihon) in the zanshin kit) = fixed forms that stop easy silent failure (shell strict mode, no secrets in git, behavior has a test). **Maturity levels** = assess where a team/service sits and pick the next step up. Kihon is roughly “exit level 0 / hold a thin floor” on overlapping axes — not a substitute for the 0–5 ladder. Do not grow kihon into maturity tables; do not treat axis L3+ as always-on kit forms.

---

## Appendix

| Document | Purpose |
|---|---|
| [joel-test-appendix.md](joel-test-appendix.md) | Maps Joel Test items to axes |
| [worksheet.md](worksheet.md) | Per-axis self-assessment template (not certification) |

---

*This content was created with AI assistance. See [AI-DISCLOSURE.md](../../../AI-DISCLOSURE.md) for how to interpret AI-generated content in this workspace.*
