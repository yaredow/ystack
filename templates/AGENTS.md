# Project rules

- **Layout and ownership** — <packages, policy boundaries and local rules>
- **Commands** — <setup, test, lint, typecheck and build>
- **Contracts** — <sources of truth and compatibility constraints>

## Working agreements

- Discussion, investigation and review are read-only. For routine changes, follow local conventions, preserve existing work and verify the affected behavior. Use clean-code for implementation, qa-verify for verification and review, audit-plan for audits and planning.
- Follow evidence across packages. Keep edits scoped. Require explicit approval for changes to authentication, permissions, privacy, billing, data migrations, public contracts or production infrastructure.
- Report actual results and gaps. Keep secrets and client data out of logs, plans and commits.
- For named milestones use milestone or follow the active plan if skills are unavailable. Resume preserves the authorized stage. Verify the dedicated branch before edits and commits. Builders commit and stop for independent Codex review.
- Merge and push require owner authorization. Release requires separate approval.
