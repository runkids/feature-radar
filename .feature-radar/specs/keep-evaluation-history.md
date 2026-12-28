# Keep Evaluation History

## Context
Rankings lived only in conversations, so later sessions repeated the work and could not explain a change.

## Decision
Store evaluations in the opportunity file, newest first, and never rewrite an older entry. Record what would change the result, not only the result.

## Why It Matters
The next evaluation can name what changed instead of starting over. The history moves to `archive/` with the item, so it also explains past decisions.
