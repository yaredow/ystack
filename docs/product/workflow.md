# Working guide

Start with the owner's request and [agent instructions](../../AGENTS.md). Use the [roadmap](../ROADMAP.md) for priorities and [product brief](PRODUCT.md) for current behavior. Explicit limits apply to every path.

## Choose how much to plan

| Path | When it fits | Minimum useful work |
| --- | --- | --- |
| Direct fix | A specific defect is confirmed, intended behavior is clear and the correction is narrow, low risk, reversible and testable. | A plain report is enough. Reproduce or confirm from source, correct the fault, test the affected path and update [feedback](user-feedback.md). Skip a separate plan. |
| One change | One independently reviewable outcome needs a choice or careful validation. | Record scope, exclusions, unresolved choices and an acceptance check in the existing issue, idea or plan. Implement when authorized. |
| Milestones | Outcomes depend on each other, an investigation is substantial or delivery spans sessions. | Investigate, discuss, then prepare a named plan for review. Give each milestone a starting point and observable exit check. |

Reassess as evidence changes. If a missing preview turns out to involve who can access a private draft, pause the affected change and explain the risk. Changes to permissions, privacy, data migrations and public contracts exceed automatic fix scope. If the cause is unclear, pursue a diagnostic check before guessing at a fix.

## Discuss and record decisions

1. Check related reports, existing [ideas](ideas.md), [decisions](decisions.md), designs, contracts and source. Separate a user's need from their proposed solution.
2. Explain the consequence, credible options and a recommendation. Ask one consequential question at a time. A feature suggestion starts exploration. An inexpensive experiment or a reason to defer may be enough.
3. Capture conclusions while fresh. Record reasons, trade-offs and revisit conditions. Leave unanswered questions beside the affected task. Summarize the interaction without copying private conversations.
4. Track behavior, major architecture, design approval, implementation scope and release separately. Keep independent authorized work moving.

Keep details in one authoritative record. Link to it elsewhere. Use sequential IDs starting at 001 in each log. Compare new IDs with the target branch before integration. Resolve collisions in new entries and update references. Never recycle an established ID.

## From investigation to milestones

- Record the expected and observed behavior, affected environments, impact and unknowns. Separate reports, direct observations, source findings and hypotheses. Cite research sources and dates. Preserve failed attempts and contradictory evidence.
- Prioritize by impact and confidence. Data loss or unauthorized access deserves urgent attention. A blocked workflow outranks minor friction. A high-impact hypothesis may justify an early test.
- Reuse the active plan. For substantial new work, copy the [plan template](plan-template.md) to `docs/plans/<initiative>.md`. Link the initiative by name from the roadmap to its `#agent-handoff` section. Keep only active work in that folder.
- Order milestones by prerequisites and impact. Specify boundaries, affected components, acceptance checks and rollback needs. Present the plan for review and give the owner a short prompt for starting each milestone.

## Resume in a new chat

1. Resolve the named initiative and milestone first. If “M1” still matches several plans after checking the branch and context, ask which initiative the owner means.
2. Read the current checkpoint. Compare the branch, pending edits, recent commits and actual code with prerequisites. Look for missing plans or integrated changes on other branches before asking for a recap. An M2 request does not authorize a missing M1.
3. Resume the selected branch or start a separate milestone branch from the verified integrated base. “Resume” preserves scope, including planning-only work. “Implement Draft Sharing M1” authorizes that milestone.
4. At each handoff, update the single checkpoint at the top of the plan. Include partial work, skipped checks, blockers and the next file, command or action. Keep reproduction steps in the repository. Carry the checkpoint with the changes so it survives a fresh checkout.

## Verify and close

Run checks for affected paths and nearby regressions. Verify that important tests ran. Record failures, skips, untested environments and what remains. A missing required check leaves the result partial. Update current behavior and contracts alongside changes.

Keep locally verified, merged and released outcomes distinct. Confirm release against the intended version and audience. Preserve incident history while refreshing the current status and remaining question.

When exit criteria are met, record the date, evidence, limitations and follow-ups. Move the plan into `docs/archive/`, repair links in both directions and update the roadmap in the same change. Keep lasting decisions in their original records.
