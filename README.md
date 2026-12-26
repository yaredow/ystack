# ystack

A tiny, stack-agnostic AI engineering spine installed **once globally** on your machine—so client repos stay spotless and you can split **planning** (e.g., Astra) from **implementation** (e.g., Gemini or any other model).

## Install globally (once)

Clone `ystack` once on your machine (for example `~/Documents/code/ystack`) and run:

```bash
chmod +x bin/ystack
./bin/ystack install
```

This symlinks `ystack` into `~/.local/bin/ystack` and symlinks `skills/*` into your detected global agent directories (`~/.agents/skills`, `~/.codex/skills`, `~/.claude/skills`, `~/.gemini/config/skills`). Pass `--targets codex,claude,cursor` to pick explicitly.

After moving the checkout, check `bin/ystack status`. Inspect stale symlinks and repair only confirmed old targets. Install leaves foreign links intact. Restart agent sessions to refresh discovery.

## Use in any repo

```bash
cd ~/Documents/code/<client-app>
ystack init              # Creates ONLY AGENTS.md, docs/PRODUCT.md, docs/plans/
ystack pkg apps/mobile   # Optional: scoped AGENTS.md inside a monorepo package
ystack plan my-feature   # Optional: create docs/plans/my-feature.md
```

Optional flags for `ystack init`: `--design`, `--decisions`, `--solutions`, `--claude`, `--gemini`, `--force`. `ystack` never copies `skills/`, `packs/`, or `templates/` into client repos.

## Core workflow

- **`scope`** — New client project brief → `docs/PRODUCT.md` + infra tier.
- **`audit-plan`** — Strong planner model (e.g., Astra) hunts flaws and writes a self-contained plan in `docs/plans/<name>.md` for cold cross-model execution.
- **`clean-code`** — [Shared engineering standard](skills/clean-code/SKILL.md) for baseline checks, reuse, simplification and independent review. The planning, milestone and verification skills reference it directly.
- **`milestone`** — Builder model (e.g., Gemini or any model) runs `Implement <Initiative> M1` in a fresh chat: starts with checkpoint, boundaries and M1, stays in listed paths, verifies and hands the committed branch to Codex for independent review.
- **`qa-verify`** — Forces real build, test, contract, and runtime proof before claiming done.
- **`find-skill`** — Reminds agents to search for and ask before installing official/vetted upstream skills (`npx skills find` / `npx skills add`) instead of improvising specialized UI, stack, DB, or deploy guides from scratch.

Fill generated placeholders before handing off. Include the plan path and milestone in the builder prompt. For established repos, adapt existing instructions and link the existing product record. Avoid `--force` on customized files.

## Start a milestone

After approval, fetch and verify the base contains the committed plan and all dependencies. Use `ystack start my-feature M1 --base planning/my-feature` to create and switch to `implementation/my-feature-m1`. This refuses dirty worktrees, missing plans and existing local or fetched milestone branches. Review the checkpoint separately for authorization and scope. Resume by switching to the verified existing branch. Commit independently reviewable changes with their tests and documentation.

## Independent review before merge

The builder implements, tests and commits on the milestone branch. Mark it **ready for Codex review** or **partial**. Report the base and tip SHAs, checks, skips and risks. Stop on that branch. Never merge, push, close the milestone or start the next one as the builder.

Codex reviews the complete diff against the current target in a separate review pass, traces affected callers, checks regressions and independently verifies the required tests. Resolve blockers on the same branch. Recheck any changed tip or target. Only Codex may merge and push the reviewed revision after checks pass and integration is authorized. Verify remote ancestry before marking integrated. Release requires separate approval.

These are agent instructions. The CLI does not restrict Git permissions or enforce branch protection.

## Manage ystack

```bash
ystack list                          # Show core skills & optional packs
ystack status                        # Check CLI and global symlink health
ystack new-skill my-skill            # Scaffold a new core skill
ystack new-skill stack-rust --pack   # Scaffold an optional pack
ystack pack add|remove <name>        # Enable/remove a pack globally
ystack uninstall                     # Remove ystack-owned symlinks only
```

## Layout

- `bin/ystack` — zero-dependency Python 3 CLI
- `skills/` — global core skills (`scope`, `audit-plan`, `clean-code`, `milestone`, `qa-verify`, `find-skill`)
- `packs/` — optional stack/domain packs (see [packs/README.md](packs/README.md))
- `templates/` — files copied on demand by `ystack init`, `pkg`, and `plan`
