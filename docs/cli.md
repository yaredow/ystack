# ystack CLI

The [CLI installer](../README.md#optional-cli) links the checkout to `~/.local/bin/ystack` and existing agent skill directories. With no detected directories it uses `~/.agents/skills`. Switching branches changes the linked skills.

## Manage links

- `ystack list` shows the skills and packs in the checkout.
- `ystack status` reports links per directory. **Unmanaged** means a matching skill exists there but this checkout doesn't own it. Use `npx skills list -g` to check installs made with npx.
- `ystack install --targets codex,claude` selects specific agents. Other targets are `agents`, `gemini` and `cursor`. Use `--no-bin` to skip the CLI link.
- `ystack pack add scope` and `ystack pack remove scope` accept the same targets.
- Run `ystack uninstall` before moving the checkout. This removes its links and managed routing sections. Use `--keep-bin` to keep the CLI.

## Routing

If the agent misses a skill, `ystack install --routing` adds a short guide to the selected agents' instruction files. Supported files are `~/.codex/AGENTS.md`, `~/.claude/CLAUDE.md` and `~/.gemini/GEMINI.md`. The `agents` and `cursor` targets receive links only.

Keep personal instructions outside the marked section. Repeat the command after updating to refresh it, or remove that section to disable routing. Restart the agent to load changes.

## Project files

Run these from the project root. Existing files are skipped unless you pass `--force`.

- `ystack init` creates `AGENTS.md`. Add `--product`, `--design`, `--decisions` or `--solutions` for individual [documents](../templates). Use `--claude` or `--gemini` for pointers to the root rules.
- `ystack pkg apps/api` adds package rules to an existing directory.
- `ystack plan retry-safety` creates `docs/plans/retry-safety.md`. Fill in the first milestone and commit the plan.

On a clean working tree, `ystack start retry-safety M1 --base HEAD` creates `implementation/retry-safety-m1`. The base must contain the plan. To resume, use the existing branch.

## Add a skill

Run `ystack new-skill my-skill` in the checkout. Add `--pack` for an optional skill. Start each `SKILL.md` with two single-line fields.

```yaml
---
name: my-skill
description: Use when reviewing a database migration for rollback safety.
---
```

The name must match the directory. Quote values containing a colon followed by whitespace, a trailing colon or a space before `#`. The [parser](../bin/ystack) supports single quotes with doubled apostrophes and double quotes without escapes.

Run the [repository checks](../AGENTS.md) and replay relevant [scenarios](../tests/scenarios.md).
