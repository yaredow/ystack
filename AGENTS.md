# ystack

Personal, stack-agnostic AI engineering workflow and global skills toolkit.

- **Never copy `skills/`, `packs/`, or `templates/` into client repos.** Client repos get only `AGENTS.md` and minimal `docs/` via `ystack init`.
- Keep every `SKILL.md` concise (~25–40 lines), stack-agnostic, and free of hardcoded paths into client repos (reference skills by name and `ystack` commands).
- Every skill/pack folder must have YAML frontmatter with `name` matching the folder name and a clear 1-line `description`.
- Verify changes with `bin/ystack list` and `bin/ystack status` (plus a temp-dir check for `init`/`pkg`/`plan` when editing `bin/ystack`).
