# Project rules

- **Layout and ownership** — <packages, policy boundaries and local rules>
- **Commands** — <setup, test, lint, typecheck and build>
- **Contracts** — <sources of truth and compatibility constraints>

## Working agreements

- Discussion, investigation and review are read-only. For routine changes, follow local branch policy, keep edits off planning branches, preserve existing work and verify behavior. Use clean-code for implementation, qa-verify for verification and review, audit-plan for audits and planning.
- Follow evidence across packages. Keep edits scoped. Require explicit approval for changes to authentication, permissions, privacy, billing, data migrations, public contracts or production infrastructure.
- Report actual results and gaps. Keep secrets and client data out of logs, plans and commits.
- For named milestones use the milestone skill or the active plan’s fallback handoff. Resume preserves the authorized stage. Builders stop for independent Codex review. Only Codex may integrate reviewed milestones after checks pass.
- Merge, push and release each require owner authorization.
