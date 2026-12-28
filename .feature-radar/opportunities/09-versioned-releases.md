# 09. Publish Versioned Releases

**Status**: Open
**Impact**: Low
**Effort**: Low
**Created**: 2026-12-28
**Tier**: Monitor
**Evaluated**: 2026-12-28

## Description
The repository has no tags or releases, so users cannot see what changed between the version they have and the current one. Pull request 2 removed five skill names without a version number to mark it.

## Design Notes
- `npx skills` stores the installed commit in `skills-lock.json`, so updates work without tags.
- Release notes would hold the history that the README leaves out.

## Our Position
Not yet. It becomes useful once people depend on specific behavior.

## Evaluations

### 2026-12-28 — Monitor

| Demand | Value | Innovation | Effort/Impact | Fit | Timing |
|--------|-------|------------|---------------|-----|--------|
| L | L | L | M | H | M |

**Why**: Installers already record the exact commit and can update from it. No one has reported trouble with a changed version.
**Would change if**: Another breaking change is planned, or a user needs to stay on an older version.
