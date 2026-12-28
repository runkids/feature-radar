# Feature Radar

**Give your AI agent long-term memory and decision-making ability for feature planning.**

Your AI agent is great at writing code. But ask it "what should we build next?" and it gives you generic suggestions — it doesn't remember last week's architecture decisions, doesn't know which features you already rejected, and can't connect the dots between user feedback and technical possibilities.

Feature Radar fixes this. It creates an external brain (`.feature-radar/`) that persists across sessions — so your agent accumulates knowledge instead of starting from zero every time.

## See a Real Result

This ranking comes from running Feature Radar on this repository. The image is drawn from the saved files, and you can open each one to read the full reasoning.

<a href=".feature-radar/base.md#ranking">
  <img src="assets/example-ranking.png" alt="Ranked list of open opportunities for Feature Radar itself, with a tier, six scores, and the reason for each" width="100%">
</a>

Browse the output: [project overview](.feature-radar/base.md) · [open opportunities](.feature-radar/opportunities/) · [finished work](.feature-radar/archive/) · [decisions and patterns](.feature-radar/specs/) · [outside research](.feature-radar/references/)

<p align="center">
  <img src="assets/feature-radar.svg" alt="A friendly radar uses project context and past decisions to identify meaningful feature opportunities" width="100%">
</p>

## Before / After

**Before Feature Radar:**
> You: "What should we build next?"
>
> Agent: "You could add dark mode, improve performance, or add user authentication..." *(generic suggestions that ignore your project's context)*

**With Feature Radar:**
> You: "feature radar"
>
> Agent: "Based on `base.md`, your project is a CLI tool focused on local-first workflow. I found 3 features you've already shipped that aren't documented, 2 open opportunities with high user demand, and a pattern from `archive/` suggesting your streaming approach needs rethinking. I recommend building the plugin system next — it has the highest impact-to-effort ratio and aligns with your architecture."

The difference? Your agent now has **context that compounds over time**.

## The Magic: Steer Your Agent with Annotations

The fastest way to inject your domain knowledge:

```
1. Say "feature radar" → agent generates opportunities
2. Open any file, add:  > NOTE: this is too complex, split into two phases
3. Say "address my notes"
4. Agent reads your notes, applies corrections, removes markers
5. Repeat until perfect
```

Your agent learns from your corrections. Architecture constraints, naming conventions, strategic priorities — all captured in files that persist forever.

<p align="center">
  <img src="assets/feature-radar-workflow.svg" alt="Three steps: remember project context, evaluate opportunities with your notes, and archive outcomes to extract learnings for next time" width="100%">
</p>

## Quick Start

### With [skillshare](https://github.com/runkids/skillshare)

```bash
skillshare install runkids/feature-radar --into feature-radar
```

### With [Vercel Skills CLI](https://github.com/vercel-labs/skills)

```bash
npx skills add runkids/feature-radar
```

### Manual

```bash
# Claude Code
cp -r skills/* ~/.claude/skills/

# Codex
cp -r skills/* ~/.codex/skills/
```

Then say **"feature radar"** in your next session. That's it — `feature-radar` is the only name you need to remember.

### Why did we rank it that way?

Every evaluation is saved in the opportunity file with its date, scores, and reasoning. Next time, your agent compares against it and tells you what moved:

> "#2 was Monitor in March. Three users have asked since, so it's now Build next."

The current ranking of all open features is a table in `base.md`, updated whenever an opportunity changes.

Postponed features keep the condition that should bring them back, and your agent checks it whenever it ranks the backlog.

### Built it in another session?

You don't need to report back. The next time you ask it to plan or scan, it compares your open opportunities with the commits made since its last check and asks once before updating anything:

> "#3 looks finished (`a1b2c3d`), #5 is half done. Apply these updates?"

It can also add a short note to your `AGENTS.md` or `CLAUDE.md`, so development sessions mark finished items as they go. It asks before adding it.

### Running it when you're away?

In a scheduled or non-interactive run, your agent does not stop to ask. It adds ideas and evaluations, but leaves item status, the archive, and files outside `.feature-radar/` alone. Its questions wait in `base.md`, and it asks them the next time you're there.

## What Happens Under the Hood

Your agent analyzes your project — language, architecture, key features — and builds a structured knowledge base:

```
.feature-radar/
├── base.md           ← Project dashboard: what you've built and the current ranking
├── archive/          ← Shipped, rejected, or covered features (with extracted learnings)
├── opportunities/    ← Open features ranked by impact and effort
├── specs/            ← Reusable patterns and architectural decisions
└── references/       ← External inspiration, ecosystem trends, research
```

The data format is defined in [`SPEC.md`](skills/feature-radar/references/SPEC.md) — a language-agnostic specification that any AI tool can implement.

Every feature goes through a lifecycle — discovered, evaluated, built, archived. And every archived feature feeds back into the system:

```mermaid
flowchart TD
    subgraph Discovery
        S1["scan"] --> OPP[opportunities/]
        S2["ref"] --> REF[references/]
    end

    subgraph Evaluation
        FR["feature-radar"] --> |Phase 1-3| CLASSIFY{Classify}
        CLASSIFY --> |Open| OPP
        CLASSIFY --> |Done/Rejected| ARC[archive/]
        CLASSIFY --> |Pattern| SPEC[specs/]
        CLASSIFY --> |External| REF
        FR --> |Phase 5-6| RANK[Rank & Propose]
        RANK --> BUILD["Enter plan mode"]
    end

    subgraph Completion
        DONE["archive"] --> ARC
        DONE --> |extract learnings| SPEC
        DONE --> |derive opportunities| OPP
        DONE --> |update references| REF
        S3["learn"] --> SPEC
    end

    OPP --> FR
    BUILD --> DONE
```

**Archiving is not the end — it's a checkpoint.** Every shipped feature produces learnings, reveals new gaps, and opens new directions. Knowledge compounds instead of evaporating.

## Just Say What You Want

There is one skill. Describe what you want in your own words, in any language, and it picks the workflow.

| Say this | What happens |
|----------|-------------|
| `feature-radar` | Full 6-phase analysis: scan → archive → organize → gap analysis → evaluate → propose |
| `feature-radar quick` | Phases 1-3 only — fast scan + archive + organize |
| `feature-radar evaluate` | Phases 5-6 only — prioritize existing opportunities |
| `feature-radar #2` | Deep-dive a single opportunity — evaluate + propose |
| `feature-radar I have an idea...` | Talk the idea through, then save it → `opportunities/` |
| `feature-radar find new ideas` | Search issues, the ecosystem, and related projects → `opportunities/` |
| `feature-radar #3 is done` | Move to `archive/` + mandatory learning extraction |
| `feature-radar remember this decision` | Capture patterns & decisions → `specs/` |
| `feature-radar save this link` | Record external observations → `references/` |
| `feature-radar check the files` | Validate `.feature-radar/` against the format rules |

<details>
<summary><strong>Workflow details</strong></summary>

### Planning

The first run analyzes your project and creates `.feature-radar/` with `base.md` (project dashboard). Later runs first catch up on work finished since the last check. Checkpoints after Phase 1, 3, and 5 let you steer mid-flow.

### Ideas and scanning

Discover new ideas — from creative brainstorming, user pain points, ecosystem evolution, technical possibilities, or cross-project research. Evaluates each candidate on 6 criteria including value uplift and innovation potential. Deduplicates against existing tracking.

### Archiving

Archive a shipped, rejected, postponed, or covered feature. Then runs the mandatory extraction checklist: extract learnings → specs, derive new opportunities, update references, update trends. This is where knowledge compounds — the checklist ensures nothing gets lost.

### Learnings

Capture reusable patterns, architectural decisions, and pitfalls from completed work. Names files by the pattern (e.g., `yaml-config-merge.md`), not the feature that produced it. Saves first and tells you what it wrote, so you can correct it afterwards.

### References

Record external observations — ecosystem trends, creative approaches, research findings, user feedback. Cites sources and dates, notes what they mean for your project, and suggests a new opportunity when relevant. Saves without extra questions.

### Validation

Checks `.feature-radar/` files against SPEC.md: structure, filenames, numbering, allowed values, counts, and the ranking table. Fixes what it can and asks about the rest. Runs automatically after `feature-radar` changes those files.

</details>

## How Workflows Execute

Planning, scanning, and archiving follow the same model — deep understanding before action, structured checkpoints, verified completion. Learnings, references, and validation skip these steps to stay quick.

```mermaid
flowchart TD
    A[Trigger phrase received] --> B[Deep Read]
    B --> B1[Read base.md thoroughly]
    B1 --> B2[Scan existing files]
    B2 --> B3[State understanding]
    B3 --> C{Understanding<br/>confirmed?}
    C -->|No| B
    C -->|Yes| D[Behavioral Directives<br/>loaded]
    D --> E[Execute Workflow Steps]
    E --> F{Important<br/>output?}
    F -->|Yes| G[Write file +<br/>annotation review]
    F -->|No| H[Conversational<br/>confirm]
    G --> I{User annotated?}
    I -->|Yes| J[Address notes]
    J --> K{Approved?}
    I -->|No / approved| L[Continue]
    K -->|No| J
    K -->|Yes| L
    H --> L
    L --> M{More steps?}
    M -->|Yes| E
    M -->|No| N[Completion Summary]
```

## Philosophy

- **Compound knowledge** — Every completed feature feeds back into the system. Learnings accumulate, patterns emerge, decisions are remembered.
- **Value-driven** — Chase user value and innovation, not feature checklists. Ask "what problem does this solve?" before "what does this do?"
- **Honest evaluation** — Evaluate fit with YOUR architecture and users, not someone else's roadmap.
- **Signal over noise** — 1 issue with no comments = weak signal. Multiple independent asks = strong signal.
- **Evidence over assumptions** — Rank by real demand and creative potential, not hypothetical value.

## Works With

Any AI agent that supports [SKILL.md](https://github.com/anthropics/claude-code/blob/main/docs/skills.md) — Claude Code, Codex, and others.

## Contributing

Everything lives in `skills/feature-radar/`: `SKILL.md` routes requests and runs planning, and each other workflow has its own file in `references/`. Fork, branch, and submit a PR. Before you do, run:

```bash
bash skills/feature-radar/scripts/validate.sh
bash tests/validate_test.sh
```

## License

MIT License — see LICENSE file for details.
