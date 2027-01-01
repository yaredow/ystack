---
name: audit-plan
description: Use for evidence-based audits of existing behavior, architecture trade-offs, or planning dependency-ordered milestones for another session.
---

# Audit and plan

## Investigate first

- Discussion and audits are read-only. For a proposed change, identify the observable outcome, constraints and decisions still open.
- Trace a representative flow through callers, policy owners, data and tests (and `docs/PRODUCT.md`, `docs/DESIGN.md`, `docs/DECISIONS.md` or `docs/SOLUTIONS.md` when present). Follow dependencies across packages. Look for contract drift, misplaced decisions and failure modes specific to this flow.
- Test suspicious claims against the reachable path. A missing permission check in a helper may be enforced upstream. Show a reachable path that avoids the guard before calling it a bypass.
- Lead with confirmed problems. Give location or reproduction, consequence and smallest correction. Separate hypotheses and say what would settle them.
- Resolve facts yourself. For consequential trade-offs, explain the cost, recommend an option and ask one blocking question at a time. Stop at the requested stage.

## Plan only when requested

For a local change, a short approach in chat usually suffices. For a requested durable handoff, use the existing plan or `ystack plan <slug>`. Fill the template, removing unused fields.

- Split by independently verifiable outcomes. Order by actual dependencies and risk. Keep tightly coupled changes together when splitting would leave a broken contract.
- Give each milestone its allowed edits, existing behavior to reuse, interfaces and failure cases, prerequisite outcomes and exact exit checks. Include reproduction or visual acceptance criteria where relevant.
- Record the target ref and revision seen during planning, intended branch, current authority, open decisions and next action. Leave the implementation base pending until the plan is committed. Link existing evidence. Keep enough context to proceed without chat history.
- Identify changes needing owner approval, especially authentication, permissions, privacy, billing, migrations, public contracts and production infrastructure.
- Hand off the plan path and active milestone. Planning grants no implementation authority. The base must contain the committed plan before a milestone starts.
