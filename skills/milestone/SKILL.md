---
name: milestone
description: Implement, resume or independently review one named milestone with scoped reads, verification and a compact handoff.
---

# Run Milestone

Use for milestone implementation, resumption and independent review. Load the global `clean-code` skill before editing or reviewing.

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
   - Keep the diff focused. Apply `clean-code` to remove unnecessary layers and unrelated changes before final verification.
   - **Two-failure cap:** after 2 failed fixes sharing the same assumption, stop patching, write down the assumption, and test it directly.
3. **Flaw check + verify:**
   - Follow the `qa-verify` skill for the milestone's exit check and nearby regressions.
   - Briefly review your own diff adversarially for missing validation, contract mismatches, error states, and leaked secrets. Report proof, not "looks good."
4. **Builder handoff — stop before merge**
   - Replace the top `Checkpoint` block in place (max ~8 lines): date, branch, status, blockers, exact next step.
   - Commit scoped changes, tests and evidence. Mark **ready for Codex review** or **partial**. Leave the box open. Stop on the milestone branch. The builder must never merge, push, archive or start the next milestone.
5. **Codex review and integration — separate from implementation**
   - Apply the independent review section of `clean-code` to the full diff and history against the current target. Check scope, callers, security, contracts and failure paths. Independently run required checks. Keep blockers on the same branch and re-review fixes. Recheck if the tip or target moves.
   - Only Codex may merge and push the reviewed revision after checks pass and integration is authorized. Verify remote ancestry before marking integrated. Then condense the entry to one line with evidence. Archive only after all milestones pass.

## Output format

Keep the final reply brief: branch, base and tip SHAs, changed files, checks passed/failed/skipped, risks and the next review action.
