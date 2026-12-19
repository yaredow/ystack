# Optional packs

Keep the root workflow and `skills/` **100% stack-agnostic**. Put stack-, platform-, or provider-specific knowledge here (or in your personal skills repo) and load it only for projects that actually use it.

## How to add a pack

Create a folder using `ystack new-skill <pack-name> --pack` (or manually in the `agentskills.io` format):

```text
packs/<pack-name>/
  SKILL.md        # YAML frontmatter (name, description) + terse rules, commands, footguns
  references/     # Optional deep docs (loaded only when needed)
```

Install or remove a pack globally without touching any client repo:

```bash
ystack pack add <pack-name>
ystack pack remove <pack-name>
```

Examples to build over time as you ship real projects:
- **Stacks:** `stack-nextjs`, `stack-expo`, `stack-go`, `stack-rust`, `stack-flutter`
- **Design:** `design-mobile`, `design-web`, `design-landing`
- **Infra:** `infra-vps-docker`, `infra-eas`, `infra-postgres`, `infra-ci`

## Keeping packs token-efficient

- Short, concrete bullets: idiomatic layout, exact commands, top 5–10 real footguns, verification recipe.
- Never duplicate generic advice already in `skills/`.
- Promote real lessons from `docs/SOLUTIONS.md` into the matching pack when they bite you twice.
