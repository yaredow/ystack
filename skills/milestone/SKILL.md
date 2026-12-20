---
name: milestone
description: Execute or resume a single named milestone cleanly in a fresh chat with minimal token usage, scoped reads, verification, and a compact checkpoint.
---

# Run Milestone

Use for requests like `"Implement <initiative> M1"` or `"Resume <initiative>"`.

## Token discipline (mandatory)

- Start with `AGENTS.md`, this skill, the **Checkpoint**, boundaries + **active milestone** section of `docs/plans/<initiative>.md`, and the package `AGENTS.md` (if any) for the listed paths.
- Never re-read completed milestones, unrelated monorepo packages, or full logs.
- Then inspect scoped source, tests and referenced contract sections. Use targeted grep and line ranges instead of dumping whole large files.

## Steps

1. **Pre-flight:**
   - Resolve the exact plan in `docs/plans/`. If ambiguous, ask before editing.
   - Check git status, current branch, and prerequisites. Never start `M2` if `M1` prerequisites are missing or unmerged.
   - **Before any implementation edits**, create `implementation/<plan-slug>-m<n>` with `ystack start <plan-slug> M<n> --base <verified-ref>` or equivalent `git switch -c`. The base must include the plan and integrated dependencies. Never implement on planning, design, default or unrelated branches.
   - Resume only the matching verified milestone branch. Preserve uncommitted work. Check `git branch --show-current` before editing and before committing. Resolve mismatches first.
   - `"Resume"` preserves prior scope (including planning-only). `"Implement <X> M<n>"` authorizes only `M<n>`.
2. **Execute tightly:**
   - Stay inside the milestone's listed `Paths` plus required handoff records. If you must touch outside paths or cross an unapproved guardrail (auth, billing, migrations, public contracts, prod infra), pause and ask.
   - **Smallest diff first:** no speculative refactors, extra layers, or drive-by edits.
   - **Two-failure cap:** after 2 failed fixes sharing the same assumption, stop patching, write down the assumption, and test it directly.
3. **Flaw check + verify:**
   - Follow the `qa-verify` skill for the milestone's exit check and nearby regressions.
   - Briefly review your own diff adversarially for missing validation, contract mismatches, error states, and leaked secrets. Report proof, not "looks good."
4. **Compact checkpoint (keep future chats cheap!):**
   - Replace the top `Checkpoint` block in place (max ~8 lines): date, branch, status, blockers, exact next step.
   - Collapse a finished milestone to **one line**: `- [x] M<n> — <short outcome> (<commit/branch>, <check summary>)`. Preserve decisions, failure evidence and open checks in linked records before shortening.
   - Commit each independently reviewable outcome with its tests and records. Split large changes by purpose or rollback boundary. Follow local integration rules.
   - Follow repository closure rules or archive the plan and update its index only after all milestones are complete and verified.

## Output format

Keep the final reply brief: changed files, checks run + pass/fail/skipped, remaining risks or blockers, and the exact prompt for the next milestone.
