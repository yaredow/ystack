---
name: qa-verify
description: Use for independent code review, milestone exit checks, or verification of behavior across tests, interfaces and running applications.
---

# Verification and review

Match evidence to the claim. Use project commands and a safe test environment. Review-only work leaves files, branches and checkpoints unchanged.

## Choose checks by risk

- Bug fix — demonstrate the original failure on the baseline and the same case passing after the change. Verify a nearby regression. If reproduction fails, explain the limit.
- Refactor — compare observable results, errors and side effects for representative inputs before and after.
- Shared contract — exercise both producer and consumer. Check compatibility with existing data or clients where relevant.
- API or state change — exercise the real boundary, including invalid or unauthorized input. Probe retries, concurrent writes or partial failure when applicable.
- UI — exercise the flow in a browser or simulator at relevant sizes. Check affected states, console errors, keyboard access and visual output.
- Run applicable static checks, tests and builds. Inspect exit codes and actual results. Rerun affected checks after edits. Never weaken a check to pass it.

## Review the candidate

For a milestone review, identify the target and tip SHAs. A reviewer working inside the implementation chat stays read-only and returns findings to the builder. Do not delegate again. Verify independently of the builder’s conclusions. Distinguish an independent review from a builder’s self-review.

Compare the full outgoing diff and history against the current target. Review each commit on its own and the combined result. Check that each subject describes its change, related tests travel with it and unrelated work stays out. Treat wording preferences as suggestions unless a project rule requires them. Read the tests, trace callers and verify required checks independently. Check approved scope, authorization, secrets, contract compatibility and failure paths. Look for missing cases, duplicated policy and needless public surface.

For each suspected regression, identify a reachable input, compare with the base and check for safeguards elsewhere. Report confirmed blockers first with location, impact and correction. Separate existing issues, uncertainty and optional simplifications. Say when no blockers were found.

Report the revision or working state checked, commands or flows, observed results, failures and skips. Keep logs brief and redact sensitive data. Give a verdict for the revisions inspected. A confirmed blocker fails review. Missing required evidence leaves the work partial.
