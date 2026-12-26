---
name: audit-plan
description: Audit a feature for fatal flaws or break a large feature into ordered, token-efficient milestones sized for fresh-chat execution.
---

# Audit & Plan

Use for feature flaw audits, substantial changes, or work spanning multiple fresh chats.

## Steps

1. **Scope reads strictly:** Inspect only files, contracts, and tests directly tied to the feature.
2. **Check if a specialized skill is missing:** If planning touches a specialized domain (design system, mobile HIG, DB/RLS tuning, deployment, unfamiliar framework) with no matching skill installed, call out `find-skill` before improvising.
3. **If auditing for flaws, hunt ruthlessly before planning:**
   - Missing or wrong authz/tenant isolation, validation, and data-integrity invariants.
   - Contract drift across client/server/mobile/database layers.
   - Race conditions, duplicate submissions, partial failures, offline/retry/timeout behavior.
   - Missing UI states (loading, empty, error, permission denied) and platform edge cases.
   - Back each finding with exact file/line or reproduction evidence. Separate **confirmed defect** from **hypothesis**.
4. **Ask one question at a time** only for genuine product or trade-off decisions that block planning.
5. **Slice into fresh-chat milestones (`docs/plans/<initiative>.md`):**
   - Run `ystack plan <initiative>` if available, or write a compact file with `## Checkpoint` (date, branch, base, active, status, blockers, next action), `## Goal & boundaries`, optional `## Findings`, and `## Milestones` (each with `Contract`, `Evidence`, `Paths`, `Depends on`, `Tasks`, `Exit check`, `Prompt`).
   - Record authorization. For bugs include reproduction and regression. For UI include approved reference, states, viewport and visual checks. Block unresolved design choices.
   - Apply `clean-code` when planning implementation. Identify existing code to reuse, a focused baseline and how to verify the simplified result. Prioritize data, security and contract faults when ordering milestones by dependency and risk.
   - Specify the verified base and a new `implementation/<plan-slug>-m<n>` branch per milestone. Include branch creation before edits in builder prompts.
   - Size each milestone to fit cleanly in **one focused session and one branch/diff**.
   - **Write for cold cross-model handoff:** Assume a different builder model implements each milestone with **zero chat history**. Spell out exact interfaces/contracts, key edge cases, what **not** to touch, and exact executable verification commands so the builder never has to guess.
   - Explicitly assign the builder to test, commit, report base and tip SHAs and stop on the milestone branch. No merge or push by the builder. Reserve integration for Codex after independent review, verification and authorization.
6. **Print handoff prompts:** One line per milestone: `Implement <initiative> M1`, `Implement <initiative> M2`, etc.
7. **Link the active plan** in the existing roadmap or `docs/PRODUCT.md`.

## Guardrails

- Stop at the plan unless the owner explicitly authorizes implementation.
- Flag high-risk changes (auth, billing, migrations, public contracts, prod infra) as requiring explicit owner sign-off.
- Keep the plan file compact—target under ~100 lines total.
