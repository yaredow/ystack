---
name: scope
description: Turn a new project idea or client brief into a lean docs/PRODUCT.md, delivery boundaries, infra tier, and AGENTS.md snapshot before coding.
---

# Scope

Use when starting a new repo, taking on a client brief, or scoping a major product pivot.

## Steps

1. **Clarify only consequential unknowns** (one short round, concrete options + default recommendation):
   - Who pays, who uses it, and what proves v1 succeeded.
   - Must-have v1 flows vs. explicit **Out of scope** (prevents scope creep).
   - Platforms (web, mobile, API, CLI), auth/payment needs, deadlines, and hosting budget.
2. **Choose stack & realism check:**
   - Pick the simplest stack that satisfies the client's requirements and constraints.
   - If any part is outside the owner's battle-tested stacks, flag it explicitly: recommend a short upfront spike/doc check, stricter automated tests, and extra timeline buffer. Never silently hide unfamiliar-stack risk.
3. **Select infra tier:**
   - `small-client`: lowest cost, minimal moving parts, easy single-person maintenance.
   - `production`: staging + prod separation, CI/CD, tested backups, monitoring, rollback.
4. **Check for prior art / constraints:** When key assumptions depend on external APIs, pricing, store policies, or libraries, verify against primary docs first and note dated findings in `docs/DECISIONS.md`.
5. **Write outputs** using existing equivalent paths where present. Keep terse.
   - Fill `docs/PRODUCT.md`.
   - Fill the `Project snapshot` in `AGENTS.md` once stack/commands are decided.
   - Log only hard-to-reverse choices in `docs/DECISIONS.md` (create it if missing).
   - If the app needs specialized UI/design, stack, DB, or deploy guidance not yet installed, suggest using `find-skill` before building those parts.

## Guardrails

- Do not start scaffolding or writing feature code until v1 scope and stack are agreed.
- Keep `docs/PRODUCT.md` under ~50 lines. Put details in active plans only when planning implementation.
