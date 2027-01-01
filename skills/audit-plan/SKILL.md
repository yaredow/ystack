---
name: audit-plan
description: Use for evidence-based audits of existing behavior, architecture trade-offs, or planning dependency-ordered milestones for another session.
---

# Audit and plan

## Investigate first

- Discussion and audits are read-only. For a proposed change, identify the observable outcome, constraints and decisions still open.
- Follow one real request across callers, packages, data and tests. Compare it with relevant product, design and decision records. Identify where the code diverges from the expected behavior.
- Test suspicious claims against the reachable path. A missing permission check in a helper may be enforced upstream. Show a reachable path that avoids the guard before calling it a bypass.
- Lead with confirmed problems. Give location or reproduction, consequence and smallest correction. Separate hypotheses and say what would settle them.
- Resolve facts yourself. For consequential trade-offs, explain the cost, recommend an option and ask one blocking question at a time. Stop at the requested stage.

## Plan only when requested

Keep a short plan in chat unless the user wants to resume later. For a written plan, use the existing file or create `docs/plans/<slug>.md` with a checkpoint, goal and numbered milestones (M1, M2, …). If installed, `ystack plan <slug>` can create the template.

- Split by independently verifiable outcomes. Order by actual dependencies and risk. Keep tightly coupled changes together when splitting would leave a broken contract.
- Give each milestone its allowed edits, existing behavior to reuse, interfaces and failure cases, prerequisite outcomes and exact exit checks. Include reproduction or visual acceptance criteria where relevant.
- Record the target ref and revision seen during planning, intended branch, approved stage and scope, open decisions and next action in a checkpoint. Leave the implementation base pending until the plan is committed. Link existing evidence. Keep enough context to proceed without chat history.
- Identify changes needing owner approval, especially authentication, permissions, privacy, billing, migrations, public contracts and production infrastructure.
- Hand off the plan path and active milestone. Planning grants no implementation authority. The base must contain the committed plan before a milestone starts.
