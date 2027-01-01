# Optional packs

Use the same installer you chose for the core skills. See the [npx commands](../README.md#optional-packs) or run `ystack pack add <name>` with the Python CLI.

| Pack | When to use it |
| --- | --- |
| [verify-harness](verify-harness/SKILL.md) | Build or refresh repeatable checks for a running app, CLI or API. |
| [design-review](design-review/SKILL.md) | Review a user flow, check accessibility or compare screenshots. |
| [scope](scope/SKILL.md) | Decide what belongs in a release or write a client brief. |
| [find-skill](find-skill/SKILL.md) | Evaluate an external skill before installing it. |

To remove a pack, use `npx skills remove -g scope` or `ystack pack remove scope`, replacing `scope` with its name.
