# AI engineering — public primary sources

Public talks and other material that support the `docs/ai-engineering/` track. This is not a full research workspace (no manifest/findings pipeline unless a verification project spins up here).

## Sources

| Source | Description |
|--------|-------------|
| [Lessons learned with a career in software?](https://www.youtube.com/watch?v=YKDi-ePTmRA) | DevConf.US 2025 — Dan Walsh, retrospective on a long career in security and containers (SELinux through Podman, CRI-O, Buildah, bootc, RamaLama). |
| [`motivation-patterns-paraphrase.md`](motivation-patterns-paraphrase.md) | Anonymized workflow patterns (stacked assistants, async delegate, issue-first work, review-loop closure) for essays and ethos — **no private quotations**. |

**Fetch the transcript** (it stays on your disk, git ignores `sources/`):

```bash
python3 .agents/skills/research-and-analyze/scripts/fetch-transcript.py \
  "https://www.youtube.com/watch?v=YKDi-ePTmRA" \
  research/ai-engineering-public/sources/youtube-YKDi-ePTmRA-transcript.md
```

Enriched index entry: [`library/dan-walsh-devconf-2025-career-lessons.md`](../../library/dan-walsh-devconf-2025-career-lessons.md).
