# 01. Catch Up With Finished Work

**Status**: Done
**Ref**: https://github.com/runkids/feature-radar/pull/1
**Implemented**: b0d0067, `skills/feature-radar/references/CATCH-UP.md`
**Archived**: 2026-12-28

## Description
Opportunities are usually built in a different session from the one that created them, and nobody remembers to update them afterwards. Planning and scan runs compare open items with the commits since the last check and propose status updates.

## Implementation Notes
- `Last Reconciled` in `base.md` stores the commit already checked. If that commit no longer exists, every open item is checked against the code.
- Nothing is archived until the user confirms. A postponed answer keeps the old commit, so the item comes up again.
- The handoff note in `AGENTS.md` or `CLAUDE.md` is optional. Catch-up works without it.
