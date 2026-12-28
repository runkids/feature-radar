# 05. Test Workflows With a Real Agent

**Status**: Open
**Impact**: High
**Effort**: Medium
**Ref**: https://agentskills.io/skill-creation/evaluating-skills
**Created**: 2026-12-28
**Tier**: Build next
**Evaluated**: 2026-12-28

## Description
Check that an agent picks the right route and writes the right files for realistic messages, such as "#3 is done" or "save this link". Today `tests/validate_test.sh` tests `validate.sh` only.

## Design Notes
- Start with 2-3 cases, as the Agent Skills guide suggests: routing, catch-up, and a second evaluation that compares with the first.
- Check resulting files with `validate.sh` and small assertions. Leave wording to human review.
- Agent runs need credentials and cost money, so keep them separate from the checks in #06.

## Our Position
Yes. Every change to the instructions is a guess until this exists.

## Evaluations

### 2026-12-28 — Build next

| Demand | Value | Innovation | Effort/Impact | Fit | Timing |
|--------|-------|------------|---------------|-----|--------|
| M | H | M | M | H | H |

**Why**: Pull requests 1, 2, and 3 all list the same gap: no agent followed the workflow end to end. The instructions are the product, and the 26 existing tests cover only the validation script.
**Would change if**: Real runs show that agents already follow the routes reliably.
