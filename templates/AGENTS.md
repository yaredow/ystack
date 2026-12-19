# Agent rules

Read only what the current task touches. Never scan unrelated packages or load whole logs—use targeted search and line ranges.

## Route by request

Use globally installed `ystack` skills by name (only when the task matches):

| Request | Use |
| --- | --- |
| Simple bug or UI tweak (clear cause, low risk) | Target files + package `AGENTS.md` if present. Fix, verify, stop. |
| New project or client brief | `scope` skill |
| Audit a feature or plan multi-session work | `audit-plan` skill |
| "Implement `<initiative>` M`<n>`" / "Resume `<initiative>`" | `milestone` skill + checkpoint & active milestone only |
| Design system, tokens, UI polish or audit | `design-system` skill + `docs/DESIGN.md` |
| Deployment, CI/CD, infra, security or store ship | `infra-ship` skill |
| Verification / QA before marking done | `qa-verify` skill |
| Post-milestone reusable gotcha | `compound` skill |

## Guardrails

- Stop and ask before changing auth, permissions, billing, privacy, data migrations, public API contracts, or production infra.
- **Smallest diff first:** Prefer deletion and minimal changes over new abstractions.
- **Two-failure cap:** After 2 failed fixes sharing the same assumption, stop patching, write down the assumption, and test it directly.
- Never leak secrets, tokens, or client data into docs, logs, or commits.
- Report concrete verification output (commands run, observed results, skipped checks). Never claim done from assumptions.

## Project snapshot (fill in per repo)

- **Stack / layout:** `<packages and boundaries; link package AGENTS.md files in monorepos>`
- **Commands:** `<setup · dev · test · typecheck · lint · build>`
- **Contracts:** `<shared schema/API/env source of truth>`
- **Infra tier:** `<small-client | production>`
