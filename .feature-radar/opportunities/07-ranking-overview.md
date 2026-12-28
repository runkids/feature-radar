# 07. Keep the Ranking in One Place

**Status**: Open
**Impact**: Medium
**Effort**: Low
**Implemented**: 8c17198, `skills/feature-radar/scripts/ranking.sh`
**Ref**: https://github.com/MrLesk/Backlog.md
**Created**: 2026-12-28
**Tier**: Build soon
**Evaluated**: 2026-12-28

## Description
Phase 5 saves each result in its own opportunity file but shows the combined ranking only in the conversation. Someone browsing the repository cannot see what comes next without opening every file.

## Design Notes
- Generate the table from the opportunity files, so there is only one source of truth.
- A section in `base.md` avoids a new file type. A script like `validate.sh` could write or check it.
- `validate.sh` should warn when the table and the files disagree.

## Our Position
Yes. It makes the saved evaluations easier to use without adding a command.

## Evaluations

### 2026-12-28 — Build soon

| Demand | Value | Innovation | Effort/Impact | Fit | Timing |
|--------|-------|------------|---------------|-----|--------|
| M | M | M | H | H | H |

**Why**: Demand rose from L to M on the same day: the README image needed a one-off script to collect the ranking from every opportunity file, and it will go stale at the next evaluation. The ranking table itself exists only in the conversation. Backlog.md, a comparable tool, offers a board view over its Markdown files.
**Would change if**: Users say they reread the ranking between sessions, which would move it to Build next.

### 2026-12-28 — Build soon

| Demand | Value | Innovation | Effort/Impact | Fit | Timing |
|--------|-------|------------|---------------|-----|--------|
| L | M | M | H | H | H |

**Why**: Found during this run: the ranking table exists only in the conversation, and rebuilding it means opening every opportunity file. Backlog.md, a comparable tool, offers a board view over its Markdown files.
**Would change if**: Users say they reread the ranking between sessions, which would move it to Build next.
