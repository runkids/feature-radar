# 11. Support Runs Without Someone Present

**Status**: Open
**Impact**: Medium
**Effort**: Medium
**Implemented**: 8c17198, `skills/feature-radar/references/DIRECTIVES.md` (When Nobody Can Answer)
**Created**: 2026-12-28
**Tier**: Monitor
**Evaluated**: 2026-12-28

## Description
A first run stops until the user approves `base.md`, and planning stops again after phases 1, 3, and 5. In a cloud session or a scheduled run, nobody is there to answer. The first run on this repository met every one of these stops.

## Design Notes
- An unattended mode could write its proposals to the files and list open questions in the summary, instead of waiting.
- Archiving and status changes must still wait for the user (see `specs/verify-reported-completion.md`).
- A pull request can serve as the approval step when `.feature-radar/` is tracked.

## Our Position
Possibly. The checkpoints exist on purpose, so this needs evidence from more than one run.

## Evaluations

### 2026-12-28 — Monitor

| Demand | Value | Innovation | Effort/Impact | Fit | Timing |
|--------|-------|------------|---------------|-----|--------|
| L | M | M | M | M | M |

**Why**: Seen once, in a single cloud session. It also pulls against the principle that the user confirms changes.
**Would change if**: More people run planning in cloud sessions or on a schedule and report that it stalls.
