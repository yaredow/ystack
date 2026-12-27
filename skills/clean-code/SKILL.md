---
name: clean-code
description: Use for everyday implementation, debugging, refactoring and simplification, including work within an approved milestone.
---

# Everyday engineering

Follow local rules. Check the branch and working tree, preserve existing work and identify the observable outcome. Keep implementation off planning and unrelated branches. For routine work use the project's normal branch policy without a plan or checkpoint. Investigation alone authorizes no edits.

Get explicit approval for changes to authentication, permissions, privacy, billing, migrations, public contracts or production infrastructure. Merge, push and release each require owner authorization.

## Trace behavior before editing

- Trace a real input from caller to the code that owns the behavior. Follow evidence across packages. Compare with a working case and nearby tests.
- Establish a baseline. For a bug, reproduce the symptom before editing. Reduce it to a failing test or safe probe. For intermittent failures, capture the event order and relevant state.
- Find the first boundary where actual and expected behavior diverge. Name a likely cause and the observation that would rule it out. Test that before patching. If disproved, revise the explanation.
- Example — for duplicate records, correlate request IDs with writes. Two requests and one request that writes twice point to different fixes.

## Make the smallest complete change

- Follow project conventions. Keep each invariant with its owner. Share a decision when callers must change together. For example, signup and invitations can share email delivery while retaining different consent rules.
- Judge a layer by removing it mentally. If callers must reconstruct validation, ordering or recovery, it earns its place. If only forwarding disappears, consider inlining it.
- Preserve error behavior, permissions, cleanup and side effects when simplifying. Add a dependency, option or abstraction only for a concrete need. Keep unrelated cleanup out.
- Test through the affected interface. For fixes, show the regression test fails for the original reason and passes with the fix. Include a relevant negative case.
- Inspect the full change for accidental surface area, secrets and unrelated churn. Run the smallest checks that prove the outcome after the last edit. Use qa-verify for broader or independent verification. Report evidence and gaps.
