# ystack

Global engineering skills and a Python CLI for day-to-day work and resumable milestones. Use the skills in an existing codebase without scaffolding anything.

## Install once

From a stable checkout with Python 3 and Git available, run `bin/ystack install`. This links the CLI into `~/.local/bin` and the four core skills into detected agent skill directories. If none exist, it uses `~/.agents/skills`. Select explicitly with `--targets codex,claude` (also supports agents, gemini and cursor).

Check `bin/ystack status`, then restart agent sessions. Links follow the checkout, including branch changes. Inspect conflicts before repairing links after moving a checkout. `ystack uninstall` removes only links owned by this checkout.

**Upgrading from V1** — run install again on the same targets to clear obsolete core links for scope and find-skill. Both are [optional packs](packs/README.md). Existing project files stay untouched. Reconcile older routing and branch instructions manually before using the lighter defaults.

## Everyday work

| Request | Skill |
| --- | --- |
| Diagnose duplicate writes, implement a change or simplify code | clean-code |
| Audit a flow, compare designs or plan dependent changes | audit-plan |
| Verify behavior or review a diff independently | qa-verify |
| Implement, resume or review a named milestone | milestone |

A routine change needs a focused diff and evidence. Follow repository branch policy. Ask for an independent review when risk warrants it. A question, audit or review grants no edit authority. Merge and push need owner authorization. Release is separate.

Optional project setup from the project root:

- `ystack init` creates only `AGENTS.md`. Fill in ownership, contracts and commands. For existing rules, adapt the relevant parts instead of overwriting them.
- `ystack pkg apps/api` adds package-specific instructions in an existing directory.
- `ystack init --product` adds a brief. Other opt-ins include `--design`, `--decisions`, `--solutions`, `--claude` and `--gemini`. Existing files are skipped unless forced.

## When work spans sessions

1. Ask for a plan. `ystack plan retry-safety` scaffolds `docs/plans/retry-safety.md`. Fill in the checkpoint and duplicate the milestone section only for additional outcomes. Record the target revision seen during planning and commit the plan. Leave the implementation base pending.
2. After approval, a fresh chat can start with “Implement retry-safety M1 from docs/plans/retry-safety.md”. The builder checks dependencies and runs `ystack start retry-safety M1 --base <verified-ref>`. On the verified branch the builder records approval and the actual starting commit. For interrupted work, ask to resume from the checkpoint on the existing branch.
3. The builder commits and stops. Request an independent Codex review against the current target. Resolve blockers on the branch. Authorize integration separately.

`start` checks the worktree, base commit, regular plan file and local or fetched branch collisions. It refuses to overwrite conflicting ignored files and verifies the new branch. The agent must check plan content, dependency completion, current refs and authorization. Git permissions remain unchanged.

## Maintaining ystack

Use `ystack list` for available skills and packs. `ystack new-skill <name>` scaffolds a core skill. Use `--pack` for opt-in guidance. Keep runtime dependencies in the Python standard library.

Each `SKILL.md` starts with a `---` block containing exactly one `name: value` matching its directory and one `description: value` on separate lines. Blank lines and full-line comments are allowed. Use plain text starting with a letter, digit, underscore or `<`. Quote values containing a colon followed by whitespace, a trailing colon or a space before `#`. Use single quotes (double internal apostrophes) or double quotes without escapes. Block scalars and continuation lines are unsupported.

Run `sh tests/start.sh` and `sh tests/cli.sh` for isolated Git, scaffolding and installation checks. Use [behavior scenarios](tests/scenarios.md) for changes to skill instructions.
