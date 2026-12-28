# 03. Saved Evaluations

**Status**: Done
**Ref**: https://github.com/runkids/feature-radar/pull/3
**Implemented**: aeee857, `skills/feature-radar/references/SPEC.md` §3.6
**Archived**: 2026-12-28

## Description
Scores and tiers were shown only in the conversation, so a later session could not tell why an item was ranked the way it was. Each opportunity file now keeps its scores, reasoning, and dates.

## Implementation Notes
- Results are written before the checkpoint, so they survive if the session ends there.
- All new fields are optional, so older files stay valid.
- Deferred items carry a `Revisit when` condition that evaluation checks.
