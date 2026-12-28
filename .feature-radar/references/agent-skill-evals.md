# Agent Skill Evals

> How skill authors test that an agent follows their instructions

## 2026-12-28 — Official guide describes a test format

**Source**: https://agentskills.io/skill-creation/evaluating-skills

The Agent Skills guide keeps test cases in `evals/evals.json`, each with a prompt and an expected output. It recommends starting with 2-3 cases, running each in a clean context, and comparing against no skill or the previous version.

**Implications**:
- A ready-made format for #05, so there is no need to design one.
- The comparison with the previous version fits changes to `SKILL.md`.

## 2026-12-28 — Horizon ships scenarios with its skill

**Source**: https://github.com/Thysrael/Horizon/blob/main/skills/horizon/evals/scenarios.json

Horizon's agent skill includes scenarios with a user message, the starting setup, and expected behavior.

**Implications**:
- Describing the starting setup matters here too, because catch-up depends on the state of `.feature-radar/` and git.
