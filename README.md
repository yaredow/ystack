# AI development lifecycle

Lean, stack-agnostic workflow and portable `SKILL.md` modules for shipping client web/mobile apps fast across Codex, Claude Code, Cursor, and other coding agents—without draining context windows.

## Design principle

**Pay tokens only for what the current task touches.**

- `AGENTS.md` stays short (~35 lines) and routes requests on demand—never "read 4 docs every turn."
- Procedures live in `skills/*/SKILL.md` (`agentskills.io` format) and load only when relevant.
- Completed milestones collapse to 1 line; Git history is the archive.
- Stack-, design-, and provider-specific knowledge goes in optional `packs/`, keeping the core stack-agnostic.

## Start a new client repo

1. Copy these tracked files into the new repo root (without this repo's `.git` history).
2. In monorepos, copy [templates/PACKAGE-AGENTS.md](templates/PACKAGE-AGENTS.md) into each package/app directory to keep agent reads scoped.
3. Fill in `Project snapshot` in [AGENTS.md](AGENTS.md) once the stack and commands are chosen.
4. For tools that expect `CLAUDE.md` or `GEMINI.md` instead of `AGENTS.md`, add a 1-line pointer file: `Read AGENTS.md.`

To reuse `skills/` globally across projects, symlink or copy `skills/*` into your agent's skills directory (e.g., `~/.agents/skills/` or install via `npx skills add`).

## Daily prompts

- **Simple fix:** “The submit button overflows on narrow screens. Fix and verify.” *(Reads only target files.)*
- **New client / app:** “Scope this project: `<brief>`.” *(Uses `scope` → `docs/PRODUCT.md`.)*
- **Design system:** “Create `docs/DESIGN.md` for `<mood/refs/platform>`.” *(Uses `design-system`.)*
- **Audit + milestones:** “Audit `<feature>` for fatal flaws and plan milestones.” *(Uses `audit-plan` → `docs/plans/<name>.md`.)*
- **Fresh-chat execution:** “Implement `<Initiative>` M1.” *(Uses `milestone` → reads checkpoint + M1 only.)*
- **Infra / launch:** “Plan deployment for `<tier: small-client | production>`.” *(Uses `infra-ship`.)*
- **Capture a lesson:** “Compound that fix into `docs/SOLUTIONS.md`.” *(Uses `compound`.)*

## Layout

| Path | Purpose |
| --- | --- |
| [AGENTS.md](AGENTS.md) | Always-on rules, routing table, project snapshot |
| [docs/PRODUCT.md](docs/PRODUCT.md) | v1 scope, out-of-scope, infra tier, active plans |
| [docs/DESIGN.md](docs/DESIGN.md) | Palette, typography, spacing, states, anti-slop rules |
| [docs/DECISIONS.md](docs/DECISIONS.md) | Hard-to-reverse choices only |
| [docs/SOLUTIONS.md](docs/SOLUTIONS.md) | Grep-only log of non-obvious gotchas |
| `docs/plans/` | Active milestone plans only |
| `skills/` | Core stack-agnostic `SKILL.md` modules |
| `templates/` | Compact `PLAN.md` and monorepo `PACKAGE-AGENTS.md` |
| [packs/README.md](packs/README.md) | Guide for optional stack/design/infra packs |
