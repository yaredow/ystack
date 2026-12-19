---
name: compound
description: Capture a non-obvious bug, footgun, or reusable pattern in ~5 lines so future milestones and client projects get smarter without bloating context.
---

# Compound Lesson

Use after solving a painful bug, catching a nasty flaw, or discovering a repeatable pattern (skip trivial fixes).

## Steps

1. Check whether the lesson is:
   - **Project-specific** → append a 4–6 line entry to `docs/SOLUTIONS.md` (grep first to avoid duplicates).
   - **Reusable across projects** → propose adding or tightening a line in the relevant `skills/*/SKILL.md` or `packs/<name>/` module.
2. Write compactly:
   - **Title:** `[area] Short symptom or pattern`
   - **Cause:** 1 line.
   - **Fix:** exact command, guard, or pattern.
   - **Date / ref:** `YYYY-MM-DD · commit or path`
3. Keep `docs/SOLUTIONS.md` grep-friendly and never tell agents to read it in full.

## Guardrail

If you wouldn't thank yourself for seeing this note 3 months from now, skip it.
