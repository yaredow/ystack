# ystack

Four global skills for coding agents, plus an optional Python CLI for project templates, milestone branches and skill routing.

## Quickstart

**Already using `ystack install`?** Keep using the [CLI](#cli-cheat-sheet). Running `npx skills add` over it can replace your skill links.

For the `ystack` command and templates, choose the [full CLI install](#full-cli-install) instead. To try just the skills, run this with Git and Node.js installed.

```sh
npx skills add yaredow/ystack -g
```

Choose **Select All** (Space, then Enter), pick your agents and check for overwrites before confirming. Restart your agent session. The [skills installer](https://github.com/vercel-labs/skills) installs all four core skills globally without a checkout to maintain or project files to add.

### Optional packs

Run just the lines you want. The default picker lists `skills/`. Using `--skill` also searches `packs/`.

```sh
npx skills add yaredow/ystack -g --skill verify-harness
npx skills add yaredow/ystack -g --skill design-review
npx skills add yaredow/ystack -g --skill scope
npx skills add yaredow/ystack -g --skill find-skill
```

If the installer offers `find-skills` (plural), that's a separate third-party skill. You can decline it.

### Prompts to try

| Skill | Ask your agent |
| --- | --- |
| [clean-code](skills/clean-code/SKILL.md) | “Why did this order send two emails?” or “Fix the duplicate confirmation.” |
| [audit-plan](skills/audit-plan/SKILL.md) | “Audit retries across checkout and the email worker.” |
| [qa-verify](skills/qa-verify/SKILL.md) | “Review the fix against main and rerun the tests.” |
| [milestone](skills/milestone/SKILL.md) | “Resume M1 from docs/plans/retry-safety.md.” |
| [verify-harness](packs/verify-harness/SKILL.md) (optional) | “Build a repeatable verification harness for checkout.” |
| [design-review](packs/design-review/SKILL.md) (optional) | “Review the checkout design for missing states and accessibility issues.” |
| [scope](packs/scope/SKILL.md) (optional) | “Scope the first release and write a client brief.” |
| [find-skill](packs/find-skill/SKILL.md) (optional) | “Find and evaluate a skill for database migrations.” |

## Full CLI install

For templates, branch creation or global routing, install the [CLI](bin/ystack) and core skills together. This path requires Git and Python 3 and uses only the standard library.

```sh
git clone https://github.com/yaredow/ystack.git ~/.local/share/ystack && ~/.local/share/ystack/bin/ystack install
```

The CLI links `~/.local/bin/ystack` and the skills to that checkout. Keep it in place and put `~/.local/bin` on your `PATH`. Run `ystack status` and look for **4/4 linked** in each target, then restart your agent session.

By default, the installer uses existing agent skill directories or falls back to `~/.agents/skills`. To choose targets, append `--targets codex,claude` to the install command. Supported targets are `agents`, `codex`, `claude`, `gemini` and `cursor`.

### CLI cheat sheet

| Command | What it does |
| --- | --- |
| `ystack list` / `ystack status` | List available skills and packs / check installed links and routing |
| `ystack pack add scope` / `ystack pack remove scope` | Enable or disable any [pack](packs/README.md) by name |
| `ystack install --routing --targets claude` | Add global skill instructions for one agent |
| `ystack init` | Create [project rules](templates/AGENTS.md) in `AGENTS.md` |
| `ystack init --product` | Also create a [product brief](templates/PRODUCT.md) in `docs/PRODUCT.md` |
| `ystack pkg apps/api` | Add [package rules](templates/PACKAGE-AGENTS.md) to an existing directory |
| `ystack plan retry-safety` | Create a [plan](templates/PLAN.md) in `docs/plans/retry-safety.md` |
| `ystack start retry-safety M1 --base HEAD` | Start M1 from a clean checkout with the plan committed at HEAD |

Run project commands from the project root. `init` also accepts `--design`, `--decisions` and `--solutions` for individual documents. `--claude` and `--gemini` add one-line pointers to `AGENTS.md`. Existing files are skipped unless you pass `--force`, which overwrites them.

### Optional global routing

If your agent sees skill names but misses when to use them, add a short task-to-skill guide to its global instructions.

```sh
ystack install --routing --targets codex
ystack status
```

The supported files are `~/.codex/AGENTS.md`, `~/.claude/CLAUDE.md` and `~/.gemini/GEMINI.md`. Omit `--targets` to use the usual detection. The shared `agents` and `cursor` targets receive skill links only. No project files or model settings change.

Keep personal instructions outside the marked ystack section. Repeat the command after upgrading to refresh that section. A plain install leaves it alone. Restart the agent to load changes. To disable routing while keeping skills, remove the marked section. Uninstall removes it along with the target's links.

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
<summary>Full CLI — upgrade from V1, move the checkout, or uninstall</summary>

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
