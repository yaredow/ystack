# ystack

Four skills for coding agents. Track down a bug, plan a feature, review a diff or resume a milestone in a fresh chat.

## Install

Requires Git and Node.js. Already using the [Python CLI](#optional-cli)? Skip this step to keep your existing links.

```sh
npx skills add yaredow/ystack -g
```

Choose **Select All** (Space, then Enter), pick your agents and check for overwrites before confirming. **Codex is included under Universal** (`~/.agents/skills`). You can skip the separate offer to install `find-skills`.

Check with `npx skills list -g`, then start a fresh agent session. No project setup required.

## Try it

Suppose a customer places one order and gets two confirmation emails.

| Ask your agent | Skill | What happens |
| --- | --- | --- |
| “Why did this order send two emails?” | [clean-code](skills/clean-code/SKILL.md) | Traces both sends back to the request without editing files. |
| “Fix it and test a retry.” | [clean-code](skills/clean-code/SKILL.md) | Reproduces the bug, fixes it and reruns the failing test. |
| “Review the fix against main.” | [qa-verify](skills/qa-verify/SKILL.md) | Checks the diff, follows callers and reruns relevant tests. |
| “Plan how to handle retries across checkout and the email worker.” | [audit-plan](skills/audit-plan/SKILL.md) | Splits the work into milestones with dependencies and tests. |
| “Resume M1 from docs/plans/retry-safety.md.” | [milestone](skills/milestone/SKILL.md) | Reads the checkpoint and checks the branch before continuing. |

### Pick up where you left off

Ask the agent to save the plan in `docs/plans/retry-safety.md`. Commit the plan, then ask it to implement M1. The agent records progress, test results and the next step in the same file. If you stop before approving implementation, “resume” continues planning.

For each milestone, the agent asks a second agent to review the changes. If it can only review its own work, it says so.

Verified changes are committed locally by default. Say “leave it uncommitted” to skip the commit. Merge, push and release each need your approval.

## Optional packs

| Install one pack | Try asking |
| --- | --- |
| `npx skills add yaredow/ystack -g --skill verify-harness` | “Set up a repeatable checkout test with screenshots.” |
| `npx skills add yaredow/ystack -g --skill design-review` | “Review checkout on mobile, including errors and empty states.” |
| `npx skills add yaredow/ystack -g --skill scope` | “Scope the first release and write a client brief.” |
| `npx skills add yaredow/ystack -g --skill find-skill` | “Find and evaluate a skill for database migrations.” |

## Manage your install

- Update with `npx skills update -g --source yaredow/ystack`.
- Uninstall with `npx skills remove -g yaredow/ystack`.

## Optional CLI

Choose this install **instead of npx** if you want project templates, milestone branches or global routing instructions. It requires Git and Python 3.

```sh
git clone https://github.com/yaredow/ystack.git ~/.local/share/ystack && ~/.local/share/ystack/bin/ystack install
```

Keep the checkout in place and put `~/.local/bin` on your `PATH`. Run `ystack status` to check the links.

| Command | Result |
| --- | --- |
| `ystack init` | Create [project instructions](templates/AGENTS.md) in `AGENTS.md`. |
| `ystack plan retry-safety` | Create a [milestone plan](templates/PLAN.md) in `docs/plans/`. |
| `ystack start retry-safety M1 --base HEAD` | Start M1 on its own branch after committing the plan. |
| `ystack pack add scope` | Enable a [pack](packs/README.md) globally. |
| `ystack install --routing --targets claude` | Add skill selection rules to the agent's global instructions. |

[CLI reference](docs/cli.md) · [Behavior checks](tests/scenarios.md)
