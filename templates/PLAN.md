# Initiative name

## Checkpoint

- **Updated** YYYY-MM-DD · **Active** M1 · **Status** planning
- **Authorization** Planning only. Record approved scope and any remaining gates.
- **Planning target** `<target ref and revision>`
- **Implementation base** Pending until branch creation
- **Branch** `implementation/<slug>-m1`
- **Decisions / blockers** <durable decisions, dependencies and unresolved questions>
- **Evidence** <results, skipped checks and relevant links>
- **Next** <one concrete action for the next session>

## Goal & boundaries

<Observable outcome, exclusions and links to relevant contracts or findings.>

## M1 — <independently verifiable outcome>

- **Depends on** none
- **Paths** <approved edits>
- **Contract** <current behavior, intended change, failure cases and constraints>
- **Exit check** <exact commands or runtime steps and expected result>

## Handoff without the milestone skill

Resume preserves the recorded stage. Planning and review grant no implementation authority. An explicit owner request to implement M<n> supersedes planning-only status for that milestone alone. Resolve outstanding approval gates first.

- Verify integrated dependencies and a base containing them and the committed plan. Run `ystack start <slug> M<n> --base <ref>` or `git switch --no-overwrite-ignore -c implementation/<slug>-m<n> <commit>`. Resume only on the verified existing branch.
- Record approval and the actual starting commit on that branch before implementation. Preserve both on resume. Run exit checks. Commit verified changes at natural review or rollback boundaries within the milestone. Keep related tests and docs with each change and include the checkpoint before review. Follow the project commit style and name the change precisely.
- Complete independent review in the same chat. Use a fresh read-only reviewer to verify the full diff, history and exit checks against the current target. Fix confirmed in-scope issues, rerun affected checks, group related corrections by reviewable change and repeat review. If independent review is unavailable, self-review and disclose the gap.
- End with the base, target and final tip SHAs, findings, fixes, evidence and risks. Report reviewed and awaiting integration only when all gates pass. Otherwise report partial with the blocker. Builders never merge or push.
- Integrate the reviewed revision only when explicitly authorized after required checks pass. Recheck if the tip or target moves. Confirm push authority separately. Verify remote ancestry before marking integrated. Release requires separate approval.
