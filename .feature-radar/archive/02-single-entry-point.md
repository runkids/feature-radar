# 02. Single Entry Point

**Status**: Done
**Ref**: https://github.com/runkids/feature-radar/pull/2
**Implemented**: 4d8116b, `skills/feature-radar/SKILL.md` (Routing)
**Archived**: 2026-12-28

## Description
Six skill names were too many to remember, and installing one of them alone left it without the shared instructions it depended on. One `feature-radar` skill now picks the workflow from what the user says.

## Implementation Notes
- The other workflows are files in `references/`, read only when their route is chosen.
- Removing the old skill names was a breaking change. The `.feature-radar/` format did not change.
- Installing with `npx skills add` gives one skill with every referenced file present.
