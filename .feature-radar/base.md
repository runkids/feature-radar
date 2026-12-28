# Feature Radar — Project Base

## Project Context

- **Language**: Markdown instructions, with Bash for validation and tests
- **Architecture**: One agent skill. `SKILL.md` chooses a route and runs the planning phases; every other workflow is a file in `references/`, read only when needed. There is no runtime and no dependency beyond a coding agent.
- **Key Feature Areas**: planning and ranking, idea capture and scanning, archiving with extracted learnings, catch-up with finished work, format validation
- **Core Philosophy**: One name to remember. Knowledge lives in plain files that a person can read and edit. Evidence decides the ranking, and the user confirms status changes.
- **Inspiration Sources**: [Agent Skills](https://agentskills.io), [Vercel Skills CLI](https://github.com/vercel-labs/skills), [skillshare](https://github.com/runkids/skillshare), [Backlog.md](https://github.com/MrLesk/Backlog.md)

## Feature Inventory

### Implemented Features

| Feature | Code Path | Docs Coverage |
|---------|-----------|---------------|
| Routing from natural language | `skills/feature-radar/SKILL.md` | ✓ documented |
| Six-phase planning with quick, evaluate, and single-item modes | `skills/feature-radar/SKILL.md` | ✓ documented |
| Project analysis on first run | `skills/feature-radar/SKILL.md` (Bootstrap) | ✓ documented |
| Idea intake and opportunity scan | `skills/feature-radar/references/SCAN.md` | ✓ documented |
| Archiving with a 5-check extraction | `skills/feature-radar/references/ARCHIVE.md` | ✓ documented |
| Learnings | `skills/feature-radar/references/LEARN.md` | ✓ documented |
| External references | `skills/feature-radar/references/REF.md` | ✓ documented |
| Catch-up with work from other sessions | `skills/feature-radar/references/CATCH-UP.md` | ✓ documented |
| Saved evaluations with history | `skills/feature-radar/references/SPEC.md` §3.6 | ✓ documented |
| Corrections through `> NOTE:` lines | `skills/feature-radar/references/WORKFLOW-PATTERNS.md` | ✓ documented |
| Format validation | `skills/feature-radar/scripts/validate.sh` | ✓ documented |
| Choice to commit or ignore `.feature-radar/` | `skills/feature-radar/SKILL.md` (Bootstrap) | ✗ undocumented |

### Value & Innovation Landscape

| Capability | Current State | Best-in-Class Reference | Opportunity |
|------------|---------------|------------------------|-------------|
| Show what the tool produces | ✓ | Backlog.md publishes its own board | Keep the README image current (#07) |
| Test agent behavior | ✗ | Agent Skills evaluation guide | #05 |
| View the whole ranking at once | partial, only in the conversation | Backlog.md board | #07 |
| Run without someone answering checkpoints | ✗ | — | #11 |
| Explain why an item is ranked where it is | ✓ | — | Keep building on the saved history |

## Tracking Summary

| Category | Count | Description |
|----------|-------|-------------|
| archive/ | 4 | Completed, covered, rejected, or deferred features |
| opportunities/ | 7 | Open features not yet implemented |
| specs/ | 4 | Cross-cutting patterns and architectural decisions |
| references/ | 2 | External observations, inspiration, and ecosystem analysis |

**Last Reconciled**: 730c05cfee78e9bf0cb2a39d54101c448c80d07c (2026-12-28)

## Directory Layout

```
.feature-radar/
├── base.md           ← This file
├── archive/          ← Shipped, covered, rejected, or deferred features
├── opportunities/    ← Open features, each with its evaluation
├── specs/            ← Reusable patterns and decisions
└── references/       ← External observations with sources
```

## Classification Rules

- **archive/** — the feature is Done, Covered, Rejected, N/A, or Deferred. Deferred needs a reason and a `Revisit when` condition.
- **opportunities/** — the feature is Open, Partially Done, or Low Priority, and there is concrete evidence or a clear case for it.
- **specs/** — reusable knowledge, one topic per file, classified as Pattern, Decision, Pitfall, or Technique.
- **references/** — something observed outside this project, with a source and a date.

## Maintenance Workflow

1. Ideas and observations enter `opportunities/` or `references/`.
2. Evaluation ranks open items and records why.
3. Finished or dropped items move to `archive/` with the same number, after the user confirms.
4. Archiving feeds new `specs/`, `opportunities/`, and `references/`.

## Archive Extraction Checklist

```
□ archive/{nn}-{slug}.md created with correct status
□ Extract learnings      → specs/{topic}.md
□ Derive new opportunities → opportunities/{nn}-{slug}.md
□ Update references       → references/{topic}.md
□ Update ecosystem trends → specs/ecosystem-trends.md
```
