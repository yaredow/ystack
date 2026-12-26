# Agent rules

Read only what the current task touches. Never scan unrelated packages or load whole logs—use targeted search and line ranges.

## Route by request

If skills are unavailable, follow the local plan, boundaries, package rules and exit checks. Record evidence and update the checkpoint.

Use globally installed `ystack` skills by name (only when the task matches):

| Request | Use |
| --- | --- |
| Implement or review a feature, bug fix or refactor | Apply `clean-code` before edits and to the final diff. For a small fix, read the package rules, fix, verify and stop. |
| New project or client brief | `scope` skill |
| Audit a feature or plan work for another model to implement | `audit-plan` skill |
| "Implement `<initiative>` M`<n>`" / "Resume `<initiative>`" | `milestone` skill + checkpoint & active milestone only |
| Verification / QA before marking done | `qa-verify` skill |
| Specialized domain/stack with no matching skill installed (design system, mobile HIG, DB/RLS, deploy, unfamiliar framework) | `find-skill` skill **before** improvising |

## Milestone branches

Before editing, run `ystack start <plan-slug> M<n> --base <verified-ref>` or `git switch -c implementation/<plan-slug>-m<n> <verified-ref>`. Resume only a matching existing branch. Verify the branch before edits and commits. Keep planning and implementation separate. Commit by outcome with related tests and docs.

## Independent review before merge

The builder implements, tests and commits on the milestone branch. Mark it **ready for Codex review** or **partial**. Report the base and tip SHAs, checks, skips and risks. Stop on that branch. Never merge, push, close the milestone or start the next one as the builder.

Codex reviews the complete diff against the current target in a separate review pass, traces affected callers, checks regressions and independently verifies the required tests. Resolve blockers on the same branch. Recheck any changed tip or target. Only Codex may merge and push the reviewed revision after checks pass and integration is authorized. Verify remote ancestry before marking integrated. Release requires separate approval.

## Guardrails

- Require explicit authorization for changes to auth, permissions, billing, privacy, data migrations, public API contracts, or production infra.
- **Smallest diff first:** Prefer deletion and minimal changes over new abstractions.
- **Two-failure cap:** After 2 failed fixes sharing the same assumption, stop patching, write down the assumption, and test it directly.
- Never leak secrets, tokens, or client data into docs, logs, or commits.
- Report concrete verification output (commands run, observed results, skipped checks). Never claim done from assumptions.

## Project snapshot (fill in per repo)

- **Stack / layout:** `<packages and boundaries; link package AGENTS.md files in monorepos>`
- **Commands:** `<setup · dev · test · typecheck · lint · build>`
- **Contracts:** `<shared schema/API/env source of truth>`
- **Infra tier:** `<small-client | production>`
