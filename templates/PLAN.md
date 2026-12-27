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

- Resume preserves the authorized stage. Planning grants no implementation authority. Review is read-only. Explicit implementation approval covers only the named milestone. Resolve outstanding gates first.
- Check integrated dependencies and a base containing them and this plan. Start with `ystack start <slug> M<n> --base <ref>` or `git switch --no-overwrite-ignore -c implementation/<slug>-m<n> <commit>`. Verify the branch before edits and commits. Record approval and starting commit before implementation. Resume builds only on that branch, preserving both.
- Run exit checks. Mark missing required proof as partial. Commit and stop for independent Codex review with base, tip and evidence. Builders never merge or push.
- Only Codex may integrate after review, passing checks and owner approval. Recheck changed tips or targets. Push and release need separate approval. Verify remote ancestry before recording integration in the checkpoint. Report any pending update.
