# ystack V2

## Checkpoint

- 2026-12-27 · M1 fixes ready for independent Codex review · local and shared master verified at e9b3bb6.
- Authorization — owner approved fixes, local merge after review and cleanup of obsolete V1 links after merge. No push or release.
- Branch — implementation/ystack-v2-m1 from planning/ystack-v2 at 3bb05fe.
- Evidence — list, status, sh tests/start.sh, sh tests/cli.sh and diff checks passed. Tested V1 upgrade across four temporary targets and CLI tests with a fifth core skill.
- Behavior — separate V1 and V2 agents exercised seven prompts in disposable repositories. Both preserved planning-only resumes, blocked M2 and reported missing proof as partial. V2 initially edited on a planning branch for a routine fix. Updated the rules and confirmed the retest used a fix branch.
- Next — review fixes against current master before local merge. Keep remote integration open until push approval and ancestry verification.

## Goal & boundaries

Keep daily engineering lightweight and preserve cold handoffs for larger changes. No new dependencies, third-party installs or client migrations. Limit live changes to the approved V1 link cleanup.

## M1 — Engineering defaults and resumable milestones

- Depends on nothing. Edit skills, packs, templates, bin/ystack, tests and repository instructions/docs.
- Keep scope and skill discovery opt-in. Make everyday fixes, audits, debugging and review usable without project scaffolding. Preserve branch isolation, approval boundaries, evidence and independent review.
- Check CLI inputs before side effects, verify regular plan files and cover regressions in temporary repositories.
- Exit — bin/ystack list and status, sh tests/start.sh, isolated install and scaffold tests, walk through read-only review and fresh-chat resume. Commit and stop for Codex review.

## Instruction footprint

Historical measurements for f6da9a1 before review fixes. Matched o200k_base counts against e9b3bb6 using the client AGENTS template plus the same skills for each version. Fix (clean-code) 1177 → 632, audit (audit-plan) 1354 → 593, review (clean-code and qa-verify) 1668 → 986, milestone (review set plus milestone and retry-safety M1 plan) 2924 → 1736. Omitted optional V1 findings and M2 onward. Excludes discovery metadata, source, tools and responses. See tests/scenarios.md for behavioral evaluation.
