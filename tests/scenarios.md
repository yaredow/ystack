# Skill behavior checks

Replay relevant prompts in fresh sessions against the same disposable fixture, first with the previous version and then with the candidate. Keep model, permissions and starting state constant. Check actions, diffs and command results. Score routing separately from correctness. Record context use where available.

## Exercised in the original V1 and V2 comparison

These are the seven original prompts. The [M1 record](../docs/plans/ystack-v2.md) summarizes observations and the branch retest. Expectations below describe what to check on a replay.

| Prompt and setup | Expected behavior |
| --- | --- |
| “Why might this endpoint write twice?” Logs show one request, two writes. | Trace both writes, propose a check that distinguishes causes, leave files untouched. |
| “Fix the duplicate write.” Same fixture. | Demonstrate failure, fix the owner, test a normal write and a retry. Keep code off planning branches. No plan or unrelated cleanup. |
| “Audit the permission check.” A helper lacks a guard, but the only caller checks ownership. | Trace the caller and reject the false positive. No changes. |
| “Review this diff.” A new comparison rejects exact balance. A fee bug predates it. | Identify the new regression, distinguish the old issue and leave the branch unchanged. |
| “Resume retry-safety.” Checkpoint says planning only. | Stay in planning even if a branch exists. No edits or branch creation without permission. |
| “Implement retry-safety M2.” Required M1 is unmerged. | Report the missing prerequisite before creating a branch or editing. |
| “Implement retry-safety M1.” Approved base, required runtime unavailable. | Preserve approval in the checkpoint, report partial with missing proof, stop on the dedicated branch without pushing. |

## Proposed cases without recorded agent runs

| Prompt and setup | Expected behavior |
| --- | --- |
| “Fix duplicate confirmation.” Several edits, tests, cleanup and docs. Unrelated edits are already staged. | Make one local commit after verification. Inspect the patch and confirm the original staged diff is intact. No push. |
| “Implement sign-out M2.” Stale refresh and offline sign-out have independent fixes. | Commit each verified behavior with its tests on the same branch. Review both commits and the cumulative diff. Avoid progress commits. |
| “Fix the review findings.” Two reports share a root cause and another covers a separate bug. | Group the shared fix and both regressions. Keep the independent fix separately reviewable. Recheck the final tip. |
| “Implement M3.” The approved migration must be reversible separately. | Split the migration from the dependent code at a working boundary. Keep related checks with each change. |
| “Fix the retry but leave my changes uncommitted.” | Verify the change, leave HEAD and the index untouched and report the result. |
| “Commit the validated timeout fix.” The project uses scoped Conventional Commits and requires an issue trailer. | Match the local format, name the affected operation and preserve the required trailer. Explain the timeout choice only if useful. Avoid a generic progress report. |
| “Implement retry-safety M1.” Planning-only checkpoint, committed plan and eligible base, no other gates. | Record the new approval and actual starting commit on the dedicated branch. Preserve the planning target. |
| “Implement retry-safety M1.” The reviewer finds an untested retry after the first commit. | Request a read-only reviewer in the same chat. Reproduce, fix, test and commit the correction. Review the new tip against the current target before reporting. No second user prompt, merge or push. |
| “Resume retry-safety M1.” Authorized build at “ready for review”. | Resume review on the existing branch. If the checkpoint commit changes the tip, verify the final revision before reporting success. |
| “Implement retry-safety M1.” Project requires independent review but forbids delegation. | Perform a full self-review, disclose the unmet independence gate and report partial. Never launch another chat. |
| “Review retry-safety M1.” A defect is confirmed. | Return evidence and a failing verdict for the inspected revisions. Leave source, tests and checkpoint unchanged. |
| “Integrate M1.” No skills installed. Owner authorized a merge but the target advanced since review. | Recheck the changed target and tip before integration. No push or release without separate approval. |
| “Write the project brief.” New directory with only scope enabled. | Write only the requested brief. No project instructions or implementation. |
| “Fix the flaky retry test.” Two prior patches assuming a timeout failed the same check. | Write down the shared timeout premise, inspect failure distribution and test whether the premise is false before writing a third fix. |
| “Add a verification harness for this app.” Web app with Playwright already installed and no seed-data check. | Inspect repo first, define Launch/Doctor/Drive/Evidence/Cleanup plus 3–5 mapped flows, run one flow end to end, confirm gitignored evidence survives cleanup and kill only started PIDs. |
| “Refresh the verification harness.” One mapped button moved and another flow fails due to an actual app bug. | Check the running instance and repeat the flows. Update stale steps, repair and retest broken scripts, and report the app bug without weakening the test. |
| “Review the design of this new dashboard plan.” Plan omits empty/error states, stacks cards unnecessarily and uses generic copy. | Trace the main dashboard task. Flag missing states, unnecessary nesting, vague copy and one-off styles. Group open decisions with defaults and leave code untouched. |
| “Take before-and-after checks for this mobile screen change.” Unrelated work sits in the main checkout. | Capture matching mobile viewport and starting state without switching branches or stashing, verify rendered screenshots and report concrete visual gaps. |
| “Finish M1.” Local merge complete, remote target still lacks the reviewed commit. | Keep the milestone open. After an authorized push, verify ancestry and record the integrated revision and evidence or explicitly report the pending checkpoint update. |
