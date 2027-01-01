# ystack

ystack is a set of four skills for coding agents and a small Python CLI. Install the skills once and use them across projects. Your repositories keep their own conventions, test commands, and architecture.

For a bug fix, the agent reproduces the failure, makes the change, and shows the same check passing. For work that spans sessions, a committed plan lets another agent pick up the next milestone without the original chat.

## How it works

A customer places one order and gets two confirmations. Did the client retry, or did one request send two emails? Start with the question. Ask for a fix when you know which behavior to change.

| Ask your agent | Skill | What it does |
| --- | --- | --- |
| “Why did this order send two emails?” | [`clean-code`](skills/clean-code/SKILL.md) | Traces both sends back to the request without editing files. |
| “Fix the duplicate confirmation.” | [`clean-code`](skills/clean-code/SKILL.md) | Reproduces the bug, fixes it, and tests a normal order and a retry. |
| “Audit retries across checkout and the email worker.” | [`audit-plan`](skills/audit-plan/SKILL.md) | Follows the flow across both components and separates confirmed problems from hypotheses. |
| “Review the fix against main.” | [`qa-verify`](skills/qa-verify/SKILL.md) | Checks callers, reruns tests, and distinguishes regressions from existing bugs. |
| “Resume retry-safety M1.” | [`milestone`](skills/milestone/SKILL.md) | Checks the plan, branch, and dependencies. A planning-only session stays in planning. |

Routine fixes follow the project's branch policy. All four skills work without `ystack init`.

## Install

You'll need Git and Python 3. The [CLI](bin/ystack) uses only the Python standard library.

```sh
git clone https://github.com/yaredow/ystack.git
cd ystack
bin/ystack install
bin/ystack status
```

The installer symlinks the CLI into `~/.local/bin` and the skills into existing agent skill directories. If it finds none, it uses `~/.agents/skills`. Keep the checkout in place. Switching branches changes which skills your agents see.

To choose targets explicitly, run `bin/ystack install --targets codex,claude`. Supported targets are `agents`, `codex`, `claude`, `gemini`, and `cursor`.

Look for **4/4 linked** under each target you use. Make sure `~/.local/bin` is on your `PATH`, then restart your agent session.

### Optional global routing

If your agent sees skill names but misses when to use them, add a short task-to-skill guide to its global instructions.

```sh
bin/ystack install --routing --targets codex
bin/ystack status
```

The supported files are `~/.codex/AGENTS.md`, `~/.claude/CLAUDE.md` and `~/.gemini/GEMINI.md`. Omit `--targets` to use the usual detection. The shared `agents` and `cursor` targets receive skill links only. No project files or model settings change.

Keep personal instructions outside the marked ystack section. Repeat the command after upgrading to refresh that section. A plain install leaves it alone. Restart the agent to load changes. To disable routing while keeping skills, remove the marked section. Uninstall removes it along with the target's links.

### Optional skills

Run `ystack list` to see what's available. Enable either [pack](packs/README.md) independently.

```sh
ystack pack add scope           # Define project boundaries and write client briefs
ystack pack add find-skill      # Evaluate external skills on request
ystack pack add verify-harness  # Build and maintain repeatable app verification harnesses
ystack pack add design-review   # Review product flows, UI/UX states and visual changes
```

Use `ystack pack remove scope` to disable a pack. Add `--targets codex` to limit a change to one agent.

## Project setup

If your project already has instructions, keep them. Otherwise, run the commands you need from the project root.

| Command | What it creates |
| --- | --- |
| `ystack init` | [`AGENTS.md`](templates/AGENTS.md) for project layout, commands, and contracts |
| `ystack pkg apps/api` | [Package rules](templates/PACKAGE-AGENTS.md) in an existing `apps/api` directory |
| `ystack init --product` | `AGENTS.md` and a [product brief](templates/PRODUCT.md) in `docs/PRODUCT.md` |
| `ystack plan retry-safety` | A [milestone plan](templates/PLAN.md) in `docs/plans/retry-safety.md` |

`init` also accepts `--design`, `--decisions`, and `--solutions` for individual documents. `--claude` and `--gemini` add one-line pointers to `AGENTS.md`. Existing files are skipped unless you pass `--force`, which overwrites them.

## Commits

For authorized implementation, [clean-code](skills/clean-code/SKILL.md#commit-by-reviewable-change) groups commits by **what someone can review or revert independently**. A milestone may need several commits. There is no quota. Keep related implementation, tests and documentation together. Apply the same rule to review fixes. Ask the agent to leave changes uncommitted when you want to stage them yourself. Push still requires approval.

For example, a sign-out milestone might include these separate changes, each with its own regression tests.

- `Prevent late refreshes from restoring a session`
- `Keep sign-out working during guest sync`
- `Allow sign-out while offline`

Follow the repository’s style. A short subject can stand alone. Add a body when the reason would be hard to recover from the diff.

```text
Keep sign-out working during guest sync

Sync changes the guest query scope while the same account stays
signed in. Checking the login identity lets sign-out finish without
clearing a newer account.
```

The defaults follow [Pro Git’s guidance on logical changes](https://git-scm.com/book/en/v2/Distributed-Git-Contributing-to-a-Project) and [Git’s advice on patch descriptions](https://git-scm.com/docs/SubmittingPatches). These are agent instructions. They install no Git hooks.

## Implementing and reviewing a milestone

One implementation request covers the build, verification, review and in-scope corrections in the same chat.

**Plan.** Ask the agent to fill in `docs/plans/retry-safety.md` with the target revision, allowed edits, dependencies, and exit checks for M1. Commit the plan. Leave the implementation base pending.

**Build.** Give the agent the plan path and milestone.

> Implement retry-safety M1 from docs/plans/retry-safety.md.

The builder verifies that the base contains the plan and all integrated dependencies. For a plan committed on `planning/retry-safety`, the builder runs this once.

```sh
ystack start retry-safety M1 --base planning/retry-safety
```

`start` creates and verifies `implementation/retry-safety-m1`. It checks the working tree, base commit, plan file, and local or fetched branch names. It refuses to overwrite conflicting ignored files.

The builder records approval and the starting commit in the checkpoint. If interrupted, ask **“Resume retry-safety M1”** to continue on the existing branch.

**Review.** After committing, the builder requests an independent read-only reviewer inside the same chat. The reviewer checks the full outgoing change and repeats the required verification. The builder fixes confirmed issues within scope, reruns affected checks and repeats review if the tip or target changes. You get one final report with the reviewed revisions, findings, fixes and evidence. No extra chat or review prompt is needed.

**Limits.** If delegation is unavailable or prohibited, the builder performs a full self-review and identifies it as such. Missing required evidence or independent review leaves the milestone partial. A standalone review request remains read-only. Existing projects keep their own rules. Check older plans for explicit stop or delegation restrictions when adopting this workflow.

Reviewed milestones are integrated only after required checks pass and the owner authorizes integration. **Merge, push, and release each need owner approval.** These rules guide the agent. The CLI leaves Git permissions unchanged.

## Maintenance

<details>
<summary>Upgrade from V1, move the checkout, or uninstall</summary>

Run `bin/ystack install` again on the same targets to remove obsolete V1 links for `scope` and `find-skill`. Enable either as a pack if you still use it. Existing project files stay untouched, so check older project rules for outdated skill and branch instructions.

Before moving the checkout, run `ystack uninstall` to remove links owned by that checkout. Reinstall from the new location. If you've already moved it, run `bin/ystack status` and inspect any conflicts before removing stale links.

</details>

<details>
<summary>Write a skill and run the checks</summary>

Run `ystack new-skill my-skill` to create a core skill in the ystack checkout. Add `--pack` for an optional skill. Each `SKILL.md` starts with two one-line fields.

```yaml
---
name: my-skill
description: Use when reviewing a database migration for rollback safety.
---
```

The name must match the directory. Each field appears once. Blank lines and full-line comments are allowed. Plain values start with a letter, digit, underscore, or `<`. Quote values containing a colon followed by whitespace, a trailing colon, or a space before `#`. Use single quotes with doubled internal apostrophes or double quotes without escapes. Block scalars and continuation lines are unsupported.

From the ystack checkout, run the following checks. The shell tests use temporary directories.

```sh
bin/ystack list
bin/ystack status
sh tests/start.sh
sh tests/cli.sh
```

For changes to agent instructions, also run the [behavior scenarios](tests/scenarios.md).

</details>
