# ystack V2

## Checkpoint

- 2026-12-27 · M1 ready for independent Codex review · target master at e9b3bb6 (local, remote unverified)
- Authorization — owner approved everyday vs milestone separation and implementation. No integration or release.
- Branch — implementation/ystack-v2-m1 from planning/ystack-v2 at 3bb05fe.
- Evidence — list, status, sh tests/start.sh, sh tests/cli.sh and diff checks passed. V2 linked 4/4 in temporary HOME only. Live links still point to V1.
- Walkthrough — planning-only resumes stay in planning, missing prerequisites block edits and reviews leave checkpoints unchanged. No independent agent runs yet.
- Next — review against current master, including upgrade behavior and handoff boundaries. Verify shared refs before integration.

## Goal & boundaries

Keep daily engineering lightweight and preserve cold handoffs for larger changes. No new dependencies, third-party installs, changes to live agent directories or client migrations.

## M1 — Engineering defaults and resumable milestones

- Depends on nothing. Edit skills, packs, templates, bin/ystack, tests and repository instructions/docs.
- Keep scope and skill discovery opt-in. Make everyday fixes, audits, debugging and review usable without project scaffolding. Preserve branch isolation, approval boundaries, evidence and independent review.
- Check CLI inputs before side effects, verify regular plan files and cover regressions in temporary repositories.
- Exit — bin/ystack list and status, sh tests/start.sh, isolated install and scaffold tests, walk through read-only review and fresh-chat resume. Commit and stop for Codex review.

## Instruction footprint

Matched o200k_base counts against e9b3bb6 using the client AGENTS template plus the same skills for each version. Fix (clean-code) 1177 → 632, audit (audit-plan) 1354 → 593, review (clean-code and qa-verify) 1668 → 986, milestone (review set plus milestone and retry-safety M1 plan) 2924 → 1736. Omitted optional V1 findings and M2 onward. Excludes discovery metadata, source, tools and responses. See tests/scenarios.md for behavioral evaluation.
