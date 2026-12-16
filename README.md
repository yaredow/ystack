# AI development lifecycle

A small set of Markdown files for working with coding agents across conversations. Bring a bug report, discuss an idea or resume a named milestone. Keep the decisions and evidence in the project.

## Use in a project

Start with these files in the project root. When reusing this repository, create a project from a template or copy the tracked files without the template's Git history. In an existing project, merge the instructions and records with existing files before committing.

1. Fill in [the project brief](docs/product/PRODUCT.md) and the local commands in [AGENTS.md](AGENTS.md) as they become known.
2. Add the first outcome to the [roadmap](docs/ROADMAP.md). Leave unused records empty.
3. Give the agent a request in ordinary language. If it needs an explicit entry point, begin with “Read AGENTS.md.”

## Try a request

- “A user says the preview disappears after a refresh.” A confirmed low-risk defect can be fixed directly.
- “Investigate the missing preview. Don't change the code.” The agent documents its findings.
- “People want to share drafts. What do you think?” Discuss the trade-offs before building.
- “Prepare a plan for Draft Sharing.” Get ordered milestones for review.
- “Implement Draft Sharing M1.” Start a fresh chat on a branch containing the plan.

Draft Sharing is an example. Choose your own initiative names. See the [project map](docs/README.md) and [working guide](docs/product/workflow.md).
