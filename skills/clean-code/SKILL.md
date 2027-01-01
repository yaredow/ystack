---
name: clean-code
description: Use for everyday implementation, debugging, refactoring, simplification and preparing focused Git commits, including work within an approved milestone.
---

# Everyday engineering

Follow local rules. Check the branch and working tree, preserve existing work and identify the observable outcome. Keep implementation off planning and unrelated branches. For routine work use the project's normal branch policy without a plan or checkpoint. Investigation alone authorizes no edits.

Get explicit approval for changes to authentication, permissions, privacy, billing, migrations, public contracts or production infrastructure. Merge, push and release each require owner authorization.

## Trace behavior before editing

- Trace a real input from caller to the code that owns the behavior. Follow evidence across packages. Compare with a working case and nearby tests.
- Establish a baseline. For a bug, reproduce the symptom before editing. Reduce it to a failing test or safe probe. For intermittent failures, capture the event order and relevant state.
- Find the first boundary where actual and expected behavior diverge. Name a likely cause and the observation that would rule it out. Test that before patching. If disproved, revise the explanation.
- If two failed fixes rely on the same assumption, write it down and test it before trying a third. For example, if increasing a timeout twice failed, check which requests fail and when. Immediate failures point elsewhere.
- For duplicate records, match request IDs to writes. Two requests and one request that writes twice point to different fixes.

## Make the smallest complete change

- Follow project conventions (plus `docs/DESIGN.md` for UI and `docs/SOLUTIONS.md` for prior pitfalls when present). Keep each invariant with its owner. Share a decision when callers must change together. For example, signup and invitations can share email delivery while retaining different consent rules.
- Judge a layer by removing it mentally. If callers must reconstruct validation, ordering or recovery, it earns its place. If only forwarding disappears, consider inlining it.
- Preserve error behavior, permissions, cleanup and side effects when simplifying. Add a dependency, option or abstraction only for a concrete need. Keep unrelated cleanup out.
- Test through the affected interface. For fixes, show the regression test fails for the original reason and passes with the fix. Include a relevant negative case.
- Inspect the full change for accidental surface area, secrets and unrelated churn. Run the smallest checks that prove the outcome after the last edit. Use qa-verify for broader or independent verification. Report evidence and gaps.

## Commit by reviewable change

Commit verified implementation work locally unless asked to leave it uncommitted. Investigation and review alone never authorize a commit.

- Group changes a reviewer would accept or revert together. Keep a fix with its tests and docs. Split independent fixes, refactors or rollback steps when each commit still works on its own. Apply the same rule to review fixes.
- A milestone can span several commits. Skip progress commits and never rewrite history just to reduce the count.
- Check the branch, `git status --short` and the staged diff. Stage only your paths or hunks. If your changes overlap someone else's work and you can't safely separate them, leave the index intact and explain.
- Inspect the exact patch and run `git diff --cached --check`. After committing, verify the commit and remaining status.
- Follow project conventions, recent subjects and required trailers. Otherwise use a short imperative subject without a trailing period, such as `Keep sign-out working during guest sync`. Explain the reason in the body when the diff alone leaves it unclear.
