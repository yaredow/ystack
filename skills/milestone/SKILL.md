---
name: milestone
description: Use to start, resume, independently review or integrate a named milestone in an existing plan. Skip for everyday fixes.
---

# One milestone

Read project rules, the checkpoint, boundaries and active milestone first. Follow referenced contracts, evidence and package rules as needed. Resolve ambiguous plans before acting.

## Determine authority

- “Resume” preserves the recorded stage, including planning only. Check it against the current request and Git state. If authority is missing or conflicting, stay read-only and clarify.
- An explicit owner request to implement M<n> advances a planning-only checkpoint for that milestone alone. Require separate approval for unresolved high-risk changes. Review requests never authorize fixes or integration.
- Check the working tree, current target and integrated dependencies. Refresh shared refs when permitted. Report any unverified state. Preserve local work. Stop before branch creation or edits if prerequisites are missing.

## Build only on implementation requests or authorized resumes

- Before edits, verify a base containing the committed plan and dependencies. Run `ystack start <slug> M<n> --base <ref>` or use `git switch --no-overwrite-ignore -c implementation/<slug>-m<n> <commit>`. Resume on the verified existing branch. Check branch and ancestry before editing and committing.
- On the verified branch, record authorization and the actual starting commit in the checkpoint before implementation. On resume retain the original base and any outstanding gates.
- Apply clean-code. Trace dependencies freely within project rules. Keep edits within approved paths plus handoff records. Ask before expanding scope.
- Run qa-verify against the exit checks. Update the checkpoint in place, preserving authority, base, dependencies, decisions, evidence, blockers and the exact next action.
- Follow clean-code’s commit rules. Commit each independently reviewable change as it becomes ready, with its tests and relevant docs. A milestone can span several commits. Include the checkpoint before review. Continue directly into review in the same chat. On an authorized build resume, treat “ready for review” as the start of review.

## Finish the build in the same chat

- Run a full qa-verify review before ending the implementation chat. When permitted, spawn a fresh read-only reviewer in this chat. Give it the plan, project rules, current target and candidate SHAs. Have it inspect the complete outgoing history and diff, independently verify the exit checks and report findings with evidence. Wait for the verdict. Never create a separate user chat or ask the owner to open one.
- If independent review is unavailable or delegation is prohibited, perform the full review yourself and label it self-review. If the project requires independence, report that gate as outstanding. Respect explicit build-only and review-only limits.
- Evaluate findings against the code. During an authorized build, fix confirmed in-scope defects on the same branch, add regression coverage and rerun affected checks. Commit related corrections together and separate independent fixes. Repeat review until the final tip passes against the current target or a concrete blocker remains. Recheck either revision if it moves, including after checkpoint commits.
- End the chat with one report covering branch, base, target and tip SHAs, review type, findings and fixes, checks, skips and risks. Report **reviewed, awaiting integration** only when all required checks and review passed. Otherwise report **partial** with the blocker and next check. Builders never merge, push, close or advance.

## Integration

- Integrate the reviewed revision only when explicitly authorized after required checks pass. Confirm push authority before pushing. Release needs separate approval.
- Verify remote ancestry before marking integrated. Record the integrated commit, outcome, evidence and remaining decisions in the checkpoint. Report any pending verification or checkpoint update. Archive only after all milestones are integrated.
