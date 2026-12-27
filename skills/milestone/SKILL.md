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
- Mark ready for Codex review or partial. Commit scoped work and report branch, base and tip SHAs, checks, skips and risks. Stop on the branch. Builders never merge, push, close or advance.

## Review and integration

- A separate Codex review uses qa-verify on the full outgoing change. Report blockers for correction on the same branch. Recheck if the target or tip moves.
- Only Codex may integrate the reviewed revision after required checks pass and the owner explicitly authorizes integration. Confirm push authority before pushing. Release needs separate approval.
- Verify remote ancestry before marking integrated. Retain the outcome, commit, evidence and decisions needed by dependent work. Archive only after all milestones are integrated.
