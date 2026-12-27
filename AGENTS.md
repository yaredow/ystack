# ystack

Personal, stack-independent engineering skills and a standard-library Python CLI.

- Keep skills global. Never copy skills, packs or template directories into client repos.
- Give each skill one clear responsibility and a concrete trigger. Use simple YAML frontmatter with a name matching the directory and a one-line description. Keep project conventions in project rules.
- Favor examples that resolve real trade-offs. Check discovery and behavior against tests/scenarios.md when revising instructions.
- Verify with `bin/ystack list`, `bin/ystack status`, `sh tests/start.sh` and `sh tests/cli.sh`. Keep test installations and scaffolds in temporary directories.
