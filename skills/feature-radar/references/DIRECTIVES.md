# Shared Behavioral Directives

Follow these directives throughout every route:

1. **Ground claims in the code** — Base classifications and feature descriptions on what the implementation does, not on file names or README claims.
2. **Artifacts over conversation** — Write findings to files, not just chat messages. Every substantive output must persist in `.feature-radar/`.
3. **Do not stop mid-flow** — Continue through all workflow steps; the only pauses are the explicit checkpoints. If a step yields no results, state "No findings" and continue to the next step.
4. **Validate what you wrote** — After changing files in `.feature-radar/`, run the script per `references/VALIDATE.md` and fix errors in the files you changed before presenting the summary.

## Completion Summary Template

When all steps are done, present:

```
── Feature Radar: {Workflow} Complete ──

Files created:  + {path} (new)
Files updated:  ~ {path} (what changed)
Files removed:  - {path} (why)
Counts: archive {n}, opportunities {n}, specs {n}, references {n}

Suggested next:
- {what to say} — {reason based on this session's output}
- {what to say} — {reason}
```

Pick 2-3 suggestions from this menu based on what happened in this session:

| Condition | Suggest saying |
|-----------|---------|
| New opportunities were created | `feature-radar evaluate` — prioritize the new opportunities |
| A high-priority opportunity was identified | `feature-radar #N` — deep-dive on {opportunity name} |
| Features were archived | `feature-radar what did we learn from {feature}` — extract learnings from the archived work |
| External observations were recorded | `feature-radar find more about {reference topic}` — expand on the reference |
| Open items have no `**Evaluated**` date, or one more than 2 weeks old | `feature-radar evaluate` — rank them on current evidence |
| The newest `**Created**` date is more than 2 weeks old | `feature-radar find new ideas` — refresh with a new scan |
| Top recommendation was proposed | `enter plan mode` — start implementing the top pick |

Do not end with "this should work" or "try this". End with the summary above.
