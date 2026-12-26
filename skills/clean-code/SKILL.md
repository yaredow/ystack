---
name: clean-code
description: Apply the global ystack standard when implementing, simplifying or reviewing features, bug fixes and refactors. Use before edits and again on the final diff.
---

# Clean code

Scale the work to the change. A small fix can use a focused check and a short handoff. Review-only requests authorize no edits.

## Before editing

- Read the relevant project and package instructions. Check the working tree and branch, preserve existing work and confirm the intended base. For shared branches, fetch the target when available and verify ancestry before starting a milestone.
- Define the observable outcome, non-goals and smallest set of affected paths. Trace the caller, the owner of the behavior, existing helpers and nearby tests before introducing anything new.
- Run a relevant baseline check. For a defect, reproduce it with a failing test or a safe probe. Record existing failures or limits so the final comparison is meaningful.

## Implement the smallest complete change

- Keep business rules in one place. Extend an existing path when its contract fits. Share logic when callers must change together. Keep independent policies separate.
- Use direct control flow, precise names and the project's conventions. Add a dependency, wrapper, configuration switch or abstraction only for a concrete current need you can explain.
- Preserve authorization, validation, privacy, error handling and resource cleanup. Check retries, cancellation and concurrent writes where the change can affect them.
- Test observable behavior at the boundary that can fail. Include a nearby failure case. Never weaken assertions, suppress errors or skip checks to get a pass.
- Keep unrelated cleanup, formatting and generated churn out of the diff. Update existing documentation when behavior changes. Avoid duplicate records and comments that restate the code.

## Simplify and verify

- Inspect the complete change, including staged, unstaged and new files. For each added layer, ask what would break if it were removed. Remove unused paths, debug output and speculative options introduced by this work.
- Check for duplicated decisions, unnecessary public surface and logic in the wrong layer. Retain safeguards and tests even when they cost more lines.
- Rerun affected checks after simplification. Use the project's existing format, lint, type, test and build commands as applicable. Report actual failures, skipped checks and material trade-offs.

## Independent review

- Compare the full outgoing diff and history with the current target. Verify the behavior independently. Distinguish new regressions from existing defects.
- Tie findings to a location, consequence and specific correction. Separate correctness risks from optional cleanup. Avoid requesting churn over style preferences.
