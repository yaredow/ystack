# ystack

A lean, stack-agnostic AI engineering workflow installed **once globally** on your machine—so client repos stay spotless.

## Install globally (once)

Clone `ystack` anywhere on your machine (for example `~/Documents/code/ystack`) and run:

```bash
chmod +x bin/ystack
./bin/ystack install
```

What this does:
- Symlinks `ystack` into `~/.local/bin/ystack`.
- Symlinks all core `skills/*` into your detected global agent directories (`~/.agents/skills`, `~/.codex/skills`, `~/.claude/skills`, `~/.gemini/config/skills`). Pass `--targets codex,claude,cursor` to choose explicitly.
- Because they are symlinks, editing a skill (or running `git pull`) updates every tool and project immediately.

## Use in any client repo

```bash
cd ~/Documents/code/<client-app>
ystack init              # Creates ONLY AGENTS.md, docs/PRODUCT.md, docs/plans/
```

Optional extras (never copies `skills/`, `packs/`, or `templates/` into client repos):

```bash
ystack init --design     # Also add docs/DESIGN.md
ystack init --claude     # Add 1-line CLAUDE.md pointer (or --gemini)
ystack pkg apps/mobile   # Add scoped AGENTS.md inside a monorepo package
ystack plan my-feature   # Create docs/plans/my-feature.md
```

## Day-to-day prompts

- **Simple fix:** “Fix `<symptom>` and verify.” *(Reads target files only.)*
- **New project:** “Scope this project: `<brief>`.” *(`scope` skill)*
- **Design system:** “Create `docs/DESIGN.md` for `<mood/refs/platform>`.” *(`design-system` skill)*
- **Audit / plan:** “Audit `<feature>` for fatal flaws and plan milestones.” *(`audit-plan` skill)*
- **Fresh chat / SSH:** “Implement `<Initiative>` M1.” *(`milestone` skill — reads checkpoint + M1 only)*
- **Verify:** “Verify this change.” *(`qa-verify` skill)*
- **Deploy / ship:** “Plan deployment for `small-client`.” *(or `production` — `infra-ship` skill)*
- **Save a lesson:** “Compound that fix.” *(`compound` skill)*

## Manage & grow ystack

```bash
ystack list                          # Show core skills & optional packs
ystack status                        # Check CLI and global symlink health
ystack new-skill my-skill            # Add a core skill
ystack new-skill stack-rust --pack   # Add an optional pack
ystack pack add stack-rust           # Enable a pack globally
ystack pack remove stack-rust        # Remove a pack symlink
ystack uninstall                     # Remove ystack-owned symlinks only
```

## Layout

- `bin/ystack` — zero-dependency Python 3 CLI
- `skills/` — global stack-agnostic core skills (`scope`, `audit-plan`, `milestone`, `design-system`, `infra-ship`, `qa-verify`, `compound`)
- `packs/` — optional stack, design, and infra packs (see [packs/README.md](packs/README.md))
- `templates/` — files copied on demand by `ystack init`, `pkg`, and `plan`
