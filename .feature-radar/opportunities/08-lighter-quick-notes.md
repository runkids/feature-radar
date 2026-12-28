# 08. Make Quick Notes Quick

**Status**: Open
**Impact**: Medium
**Effort**: Low
**Implemented**: 8c17198, `skills/feature-radar/references/REF.md`, `skills/feature-radar/references/LEARN.md`
**Created**: 2026-12-28
**Tier**: Build soon
**Evaluated**: 2026-12-28

## Description
Saving a link or a decision skips catch-up but still runs the full Deep Read, including a stated project summary and a count of every directory, before writing one entry.

## Design Notes
- For the reference and learn routes, read `base.md` and the target file only.
- Write first, then report what was written. The user can correct it afterwards.
- Counts still need updating, and `validate.sh` already checks them.

## Our Position
Yes. Small notes are only useful if saving them is easier than skipping them.

## Evaluations

### 2026-12-28 — Build soon

| Demand | Value | Innovation | Effort/Impact | Fit | Timing |
|--------|-------|------------|---------------|-----|--------|
| L | M | L | H | H | H |

**Why**: `SKILL.md` promises that "a quick note stays quick", but saving a link still requires all 6 Deep Read steps, 3 impact questions, and a confirmation.
**Would change if**: Real runs show the extra steps take little time, or users say they avoid saving links because of them.
