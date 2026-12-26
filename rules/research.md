# Research — Workspace Conventions

This file defines discipline for `research/` directories: what belongs there,
how working directories are structured, and how research material flows into
articles and library entries.

---

## Mental model

`research/` is a **workshop** — a place for working material that informs
writing. It is not a permanent home. Material that stays here permanently
either became a library entry, fed a docs article, or is actively in use.

The outputs of research live elsewhere:
- Synthesis, essays → `docs/`
- Reference wiki entries → `library/`
- Operational artifacts → `devops/`

---

## Directory structure

Every `research/<topic>/` directory must have a `README.md` that declares:

```markdown
# <Topic>

**Purpose:** What question or task this research supports.
**Status:** In progress | Complete | Archived
**Output:** What was produced and where it lives (link).
```

A directory with files and no README is incomplete. Name the working
directory, declare its purpose, and say where the output went.

---

## Subdirectory naming

| Subdir | Contents |
|--------|----------|
| `sources/` | Raw fetched content: scraped pages, transcripts, downloaded docs. **On your disk only; git ignores it** (see below). |
| `findings/` | Intermediate analysis — notes, excerpts, structured summaries from sources. |

Do not use `resources/` — that name is ambiguous between "things I read" and
"things a reader would use." Use `sources/` for raw material.

### Fetched texts stay out of this repository

Articles, transcripts and scraped docs are other people's texts, and this
repository is public. `.gitignore` keeps `research/**/sources/` out of it; never
force-add a file there. Keep a copy you want to find again in a private folder.

What does get committed: the original address of every source (`manifest.md` or
the topic's `README.md`), and what you made of it (`findings/`, `assessment.md`),
quotes included. Provenance and editing context go there too.

---

## Linking — use the original URL

If you want to cite a reference in a `docs/` article or library entry, link
to the **original source URL**, not a local copy under `research/sources/`.

```text
✓ [GPU Driver Upgrades](https://docs.nvidia.com/datacenter/cloud-native/gpu-operator/latest/gpu-driver-upgrades.html)
✗ [GPU Driver Upgrades](../../research/<topic>/sources/<scraped-file>.md)
```

A reader expects the original, not a scraped copy. When a source has no address
(a private recording, a page that is gone), say so in plain words instead of
linking a copy.

---

## Operational artifacts

YAML templates, config files, Helm values, runbooks, and other files a
practitioner would apply against a system are **operational artifacts** —
they belong in `devops/`, not `research/`.

```
devops/ocp/gpu/        ← GPU Operator YAMLs
devops/vault/          ← Vault config templates
research/openshift-gpu/ ← working directory; sources used to write the guide
```

If a research session produces operational artifacts as a side effect, move
them to `devops/` as part of completing the work.

---

## When research feeds a docs article (not a library entry)

AGENTS.md describes the pipeline as `research/ → library/`. But some
research directly produces a `docs/` essay. When that happens:

- Link the article from the research directory's README as the output
- The article is the finding — an `assessment.md` is not required

---

## Lifecycle

| Stage | What to do |
|-------|-----------|
| Starting | Create `research/<topic>/README.md` with purpose and status = "In progress" |
| During | Put raw fetched content in `sources/` (not committed). Keep notes in `findings/`. |
| Finishing | Write the output (library entry or docs article). Update README: status = "Complete", output = link. |
| Cleanup | Move operational artifacts to `devops/`. |
