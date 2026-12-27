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

## Approved implementation

- Verify the base contains the committed plan and integrated dependencies. Start with `ystack start <slug> M<n> --base <ref>` or `git switch --no-overwrite-ignore -c implementation/<slug>-m<n> <commit>`. Resume only on the existing milestone branch. Check branch and ancestry before edits and commits.
- Record approval and starting commit in the checkpoint before implementation. Preserve both on resume. Apply clean-code within approved paths and handoff records. Ask before expanding scope.
- Run qa-verify against exit checks. Update the checkpoint with evidence, decisions, outstanding gates, blockers and next action. Mark ready for Codex review only when required checks pass. Otherwise mark partial.
- Commit scoped work. Report branch, base and tip SHAs, checks, skips and risks. Stop there. Builders never merge, push, close or advance.

## Review and integration

- Independent Codex review uses qa-verify against the current target. Return blockers to the same branch. Recheck any changed tip or target.
- Only Codex may integrate the reviewed revision after required checks pass and the owner approves. Push and release each need separate authorization.
- The integrator verifies remote ancestry, then updates the checkpoint with the integrated commit, evidence and remaining decisions. If verification or recording is pending, report exactly what remains. Closure grants no extra commit or push authority. Archive only when all milestones are integrated.
