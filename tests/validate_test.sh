#!/usr/bin/env bash
# Tests for skills/feature-radar/scripts/validate.sh
# Usage: bash tests/validate_test.sh
set -uo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
VALIDATE="$ROOT/skills/feature-radar/scripts/validate.sh"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

run=0
failed=0

# A valid project with one opportunity and one archived item.
new_project() {
  PROJECT="$TMP/project"
  rm -rf "$PROJECT"
  mkdir -p "$PROJECT"/.feature-radar/{archive,opportunities,specs,references}
  cd "$PROJECT" || exit 1
  opportunity 02 Open Medium Low
  printf '# 01. Old\n\n**Status**: Done\n' > .feature-radar/archive/01-old.md
  counts 1 1 0 0
}

opportunity() {
  printf '# %s. Item\n\n**Status**: %s\n**Impact**: %s\n**Effort**: %s\n' "$@" \
    > ".feature-radar/opportunities/$1-item.md"
}

counts() {
  printf '| Category | Count | Description |\n|---|---|---|\n| archive/ | %s | a |\n| opportunities/ | %s | b |\n| specs/ | %s | c |\n| references/ | %s | d |\n' "$@" \
    > .feature-radar/base.md
}

# evaluated TIER DATE NEWEST_ENTRY_TIER
evaluated() {
  opportunity 02 Open Medium Low
  printf '**Created**: 2026-01-05\n**Tier**: %s\n**Evaluated**: %s\n\n## Evaluations\n\n### 2026-02-01 — %s\n\n**Why**: x\n\n### 2026-01-05 — Skip\n' "$@" \
    >> .feature-radar/opportunities/02-item.md
}

# expect NAME EXIT_CODE [TEXT_IN_OUTPUT]
expect() {
  local output code
  output=$(bash "$VALIDATE" 2>&1)
  code=$?
  run=$((run + 1))
  if [ "$code" -eq "$2" ] && [[ "$output" == *"${3:-}"* ]] && [[ "$output" == *"PASSED"* || "$output" == *"FAILED"* ]]; then
    echo "ok   - $1"
  else
    failed=$((failed + 1))
    echo "FAIL - $1 (exit $code, expected $2 and '${3:-}')"
    printf '%s\n' "$output" | sed 's/^/       /'
  fi
}

new_project
expect "valid project passes" 0 "all checks passed"

new_project; printf '**Implemented**: abc123\n' >> .feature-radar/opportunities/02-item.md
expect "opportunity may carry Implemented" 0 "all checks passed"

new_project; opportunity 02 Banana Medium Low
expect "unknown status" 1 "'Banana' is not one of: Open | Partially Done | Low Priority"

new_project; opportunity 02 Done Medium Low
expect "archive status in opportunities" 1 "'Done' is not one of"

new_project; opportunity 02 Open Huge Low
expect "unknown impact" 1 "'Huge' is not one of"

new_project; opportunity 02 Open Medium ""
expect "empty effort" 1 "**Effort**: is empty"

new_project; printf '# 02. Item\n' > .feature-radar/opportunities/02-item.md
expect "missing fields" 1 "missing **Impact**: field"

new_project; cp .feature-radar/archive/01-old.md .feature-radar/archive/02-other.md; counts 2 1 0 0
expect "duplicate number across directories" 1 "number 02 is used more than once"

new_project; mv .feature-radar/opportunities/02-item.md .feature-radar/opportunities/2-Item.md
expect "bad filename" 1 "does not match {nn}-{slug}.md"

new_project; rm .feature-radar/base.md
expect "missing base.md" 1 "missing base.md"

new_project; rmdir .feature-radar/specs
expect "missing directory" 1 "missing directory specs/"

new_project; echo '# base' > .feature-radar/base.md
expect "base.md without counts warns" 0 "archive/ has no count"

new_project; counts 5 1 0 0
expect "count mismatch warns" 0 "base.md says 5, actual 1"

new_project; printf '# X\n' > .feature-radar/specs/some-topic.md; counts 1 1 1 0
expect "spec without classification warns" 0 "no '## Pattern'"

new_project; printf '# X\n' > .feature-radar/specs/ecosystem-trends.md; counts 1 1 1 0
expect "ecosystem trends need no classification" 0 "all checks passed"

new_project; evaluated "Build next" 2026-02-10 "Build next"
expect "evaluated opportunity" 0 "all checks passed"

new_project; evaluated Soon 2026-02-10 Soon
expect "unknown tier" 1 "'Soon' is not one of: Build next | Build soon | Monitor | Skip"

new_project; evaluated Monitor "last week" Monitor
expect "invalid evaluation date" 1 "'last week' is not a YYYY-MM-DD date"

new_project; evaluated Monitor 2026-02-10 "Build soon"
expect "tier differs from newest evaluation" 0 "newest evaluation says 'Build soon'"

new_project; printf '**Tier**: Monitor\n' >> .feature-radar/opportunities/02-item.md
expect "tier without date or evaluation" 0 "**Tier**: has no **Evaluated**: date"

new_project; printf '# 01. Old\n\n**Status**: Deferred\n' > .feature-radar/archive/01-old.md
expect "deferred without condition warns" 0 "no **Revisit when**: condition"

new_project; printf '# 01. Old\n\n**Status**: Deferred\n**Created**: 2026-01-05\n**Archived**: 2026-02-01\n**Revisit when**: two users ask\n' > .feature-radar/archive/01-old.md
expect "deferred with condition" 0 "all checks passed"

new_project; { cat .feature-radar/opportunities/02-item.md; yes 'long line of text' | head -20000; } > "$TMP/long.md"
mv "$TMP/long.md" .feature-radar/opportunities/02-item.md
expect "large file" 0 "all checks passed"

new_project; mkdir -p skills/x; printf -- '---\ndescription: Use when testing\n---\nBody\n' > skills/x/SKILL.md
expect "skill without name" 1 "missing 'name' field"

new_project; rm -rf .feature-radar
expect "project without .feature-radar" 0 "Skipped"

cd "$ROOT" || exit 1
expect "this repository" 0

echo ""
echo "$((run - failed))/$run passed"
[ "$failed" -eq 0 ]
