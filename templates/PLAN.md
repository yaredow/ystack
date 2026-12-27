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

## Handoff

Resume preserves the recorded stage. Planning and review grant no implementation authority. An explicit owner request to implement M<n> supersedes planning-only status for that milestone alone. Resolve outstanding approval gates first.

- Verify integrated dependencies and a base containing them and the committed plan. Run `ystack start <slug> M<n> --base <ref>` or `git switch --no-overwrite-ignore -c implementation/<slug>-m<n> <commit>`. Resume only on the verified existing branch.
- Record approval and the actual starting commit on that branch before implementation. Preserve both on resume. Run exit checks, mark missing proof partial, commit and stop for independent Codex review with base, tip and evidence. Builders never merge or push.
- Only Codex may integrate the reviewed revision after required checks pass and the owner authorizes integration. Recheck if the tip or target moves. Confirm push authority separately. Verify remote ancestry before marking integrated. Release requires separate approval.
