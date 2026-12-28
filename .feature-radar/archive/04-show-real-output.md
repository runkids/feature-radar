# 04. Show Real Output Before Install

**Status**: Done
**Implemented**: 730c05c, `README.md` (See a Real Result), `assets/example-ranking.png`
**Created**: 2026-12-28
**Archived**: 2026-12-28

## Description
Someone deciding whether to install cannot see what a run produces. The before/after conversation in the README is an illustration, both images are drawings, and `.gitignore` excludes `.feature-radar/`. Publish the result of a real run on this repository and show its ranking in the README.

## Implementation Notes
- `.feature-radar/` is no longer ignored in this repository.
- The README image is drawn from the opportunity files. It has to be redrawn when the ranking changes (#07).
- The first planning run on a real project also showed that the workflow stops at approval steps when nobody is there to answer (#11).

## Evaluations

### 2026-12-28 — Build next

| Demand | Value | Innovation | Effort/Impact | Fit | Timing |
|--------|-------|------------|---------------|-----|--------|
| M | H | L | H | H | H |

**Why**: The maintainer asked for it, and nothing in the repository shows what a run produces. It costs little and also gives the workflows their first run on a real project.
**Would change if**: The published files stop matching what the skill produces.
