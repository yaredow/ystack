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
- After two failed fixes share one assumption, suspect the assumption. Write down that single premise, run an observation that would come out differently if it were false (checking failure distribution, not just size), and test it before trying a third fix.
- Example — for duplicate records, correlate request IDs with writes. Two requests and one request that writes twice point to different fixes.

## Make the smallest complete change

- Follow project conventions (plus `docs/DESIGN.md` for UI and `docs/SOLUTIONS.md` for prior pitfalls when present). Keep each invariant with its owner. Share a decision when callers must change together. For example, signup and invitations can share email delivery while retaining different consent rules.
- Judge a layer by removing it mentally. If callers must reconstruct validation, ordering or recovery, it earns its place. If only forwarding disappears, consider inlining it.
- Preserve error behavior, permissions, cleanup and side effects when simplifying. Add a dependency, option or abstraction only for a concrete need. Keep unrelated cleanup out.
- Test through the affected interface. For fixes, show the regression test fails for the original reason and passes with the fix. Include a relevant negative case.
- Inspect the full change for accidental surface area, secrets and unrelated churn. Run the smallest checks that prove the outcome after the last edit. Use qa-verify for broader or independent verification. Report evidence and gaps.

## Commit by reviewable change

- For authorized implementation, commit locally when a meaningful change is ready to review and its relevant checks pass. A milestone can contain several commits. Use no count, time or line target. Respect requests to leave work uncommitted. Investigation, review and suggestions alone never authorize a commit.
- Ask what a reviewer should be able to accept or revert on its own. Split separate behaviors, independently useful refactors and distinct rollback steps. Keep each commit working, with its regression tests and necessary docs. If splitting would leave broken code or separate a fix from its proof, keep those edits together.
- Apply the same judgment to review fixes. Group related findings. Skip commits for individual edits, files, test runs and progress updates. Never rewrite history just to reduce the count.
- Check the branch, `git status --short` and existing staged changes. Select only your paths or hunks. Inspect the exact patch to be committed and run `git diff --cached --check` on your staged changes. Preserve unrelated staged and unstaged work. If ownership overlaps and you cannot isolate it safely, leave it intact and explain. Verify the resulting commit and remaining status.
- Follow repository rules and recent subjects for the affected paths. Otherwise use a short imperative subject naming the concrete change, ideally around 50 characters, with no trailing period. Use a prefix only where established. Keep required trailers.
- If the reason is unclear, leave a blank line and explain the failure, constraint or trade-off in a few sentences. Skip generic praise, chat narration, file inventories, boilerplate test summaries and unsolicited attribution. A subject like `Keep sign-out working during guest sync` tells a maintainer more than `Improve auth robustness and enhance reliability`.
