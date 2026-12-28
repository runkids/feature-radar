# 06. Run Checks on Every Pull Request

**Status**: Open
**Impact**: Medium
**Effort**: Low
**Created**: 2026-12-28
**Tier**: Build soon
**Evaluated**: 2026-12-28

## Description
Run `validate.sh` and `tests/validate_test.sh` automatically on pull requests.

## Design Notes
- One GitHub Actions workflow with no dependencies beyond bash.
- With `.feature-radar/` tracked, the same run also validates the example data.
- Test on macOS too: the script relies on `awk`, `grep`, and `find`, which differ there.

## Our Position
Yes, as a small task. It protects the format but does not change what users get.

## Evaluations

### 2026-12-28 — Build soon

| Demand | Value | Innovation | Effort/Impact | Fit | Timing |
|--------|-------|------------|---------------|-----|--------|
| L | M | L | H | H | H |

**Why**: No one has asked for it, but both scripts already exist and the README asks contributors to run them by hand. There is no `.github/` directory, so nothing confirms that they did.
**Would change if**: A pull request breaks validation, or outside contributors start sending changes.
