# 04. Show Real Output Before Install

**Status**: Open
**Impact**: High
**Effort**: Low
**Created**: 2026-12-28
**Tier**: Build next
**Evaluated**: 2026-12-28

## Description
Someone deciding whether to install cannot see what a run produces. The before/after conversation in the README is an illustration, both images are drawings, and `.gitignore` excludes `.feature-radar/`. Publish the result of a real run on this repository and show its ranking in the README.

## Design Notes
- Track `.feature-radar/` in this repository instead of ignoring it.
- The README image must show the ranking stored in the files, not invented results.
- Planning in public means every idea here is visible, including weak ones.

## Our Position
Yes. The project asks people to trust a planning process, so it should show its own.

## Evaluations

### 2026-12-28 — Build next

| Demand | Value | Innovation | Effort/Impact | Fit | Timing |
|--------|-------|------------|---------------|-----|--------|
| M | H | L | H | H | H |

**Why**: The maintainer asked for it, and nothing in the repository shows what a run produces. It costs little and also gives the workflows their first run on a real project.
**Would change if**: The published files stop matching what the skill produces.
