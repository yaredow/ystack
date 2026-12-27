# Initiative name

## Checkpoint

- **Updated** YYYY-MM-DD · **Active** M1 · **Status** planning
- **Authorization** Planning only. Record approved scope and any remaining gates.
- **Target / base** `<target ref>` / `<verified commit>`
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

Resume preserves the recorded stage. Planning and review grant no implementation authority.

For approved builds, verify dependencies are integrated. Start from a base containing the plan with `ystack start <slug> M<n> --base <ref>` or equivalent Git branch creation. Resume builds on the verified existing branch. Preserve authorization when updating the checkpoint. Run exit checks, flag missing proof as partial, commit and stop for independent Codex review with base, tip and evidence. No builder merge or push.
