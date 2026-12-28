# Verify Reported Completion

## Context
Development sessions can mark an item as finished with an `**Implemented**` line, and commit messages often say the same. Catch-up uses both to find finished work.

## Decision
Treat every report of finished work as a claim. Open the code, compare it with the item's Description, and ask the user before archiving.

## Why It Matters
A wrong archive hides unfinished work, and nobody looks for it again. Any future feature that updates status automatically should keep the same two checks.
