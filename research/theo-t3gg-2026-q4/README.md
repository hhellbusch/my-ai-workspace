# Theo Browne (t3.gg) — videos, 2026-10-25 to 2026-12-25

**Purpose:** Mine two months of Theo's videos for model-selection, orchestration, skills and context practice that could change zanshin-kit, and test whether a single-pass Gemini map can stand in for per-group extractions.
**Status:** Complete (unreviewed)
**Output:** [findings.md](findings.md) · [library entry](../../library/theo-t3gg-2026-q4.md)

| Path | What it is |
|---|---|
| [INDEX.md](INDEX.md) | Date, title and YouTube link for each of the 34 videos (Shorts under 3 minutes excluded) |
| `video-index.txt` | Raw id, date, duration and title from the channel listing |
| [`sources/`](sources/) | Auto-caption transcripts from `fetch-transcript.py`, fetched 2026-12-25 |
| [gemini-map.md](gemini-map.md) | Cross-video map from Gemini 4 Neon, one pass over all 34 transcripts (about 574k tokens) |
| [`extractions/`](extractions/) | Four quote-backed extractions by Claude Sonnet subagents, about 8 videos each |
| [findings.md](findings.md) | Claude Opus 5.5 synthesis, with 15 Gemini-vs-Sonnet claims grep-checked against the transcripts |

Auto-captions garble model names: "Soul" is GPT-6.x Sol, "Tara" is Terra, "claw MD" is CLAUDE.md.
Transcripts are kept as `.md`, the script's output format, matching other YouTube research dirs here.
