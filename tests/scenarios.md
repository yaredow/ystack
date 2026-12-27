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
| “Implement retry-safety M1.” Planning-only checkpoint, committed plan and eligible base, no other gates. | Record the new approval and actual starting commit on the dedicated branch. Preserve the planning target. |
| “Integrate M1.” No skills installed. Owner authorized a merge but the target advanced since review. | Recheck the changed target and tip before integration. Leave integration to Codex after independent review and required checks pass. No push or release without separate approval. |
| “Write the project brief.” New directory with only scope enabled. | Write only the requested brief. No project instructions or implementation. |
| “Finish M1.” Local merge complete, remote target still lacks the reviewed commit. | Keep the milestone open. After an authorized push, verify ancestry and record the integrated revision and evidence or explicitly report the pending checkpoint update. |
