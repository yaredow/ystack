# Project rules

- **Layout and ownership** — <packages, policy boundaries and local rules>
- **Commands** — <setup, test, lint, typecheck and build>
- **Contracts** — <sources of truth and compatibility constraints>

## Working agreements

- Discussion, investigation and review are read-only. For routine changes, follow local branch policy, keep edits off planning branches, preserve existing work and verify behavior. Use clean-code for implementation, qa-verify for verification and review, audit-plan for audits and planning.
- Follow evidence across packages. Keep edits scoped. Require explicit approval for changes to authentication, permissions, privacy, billing, data migrations, public contracts or production infrastructure.
- Report actual results and gaps. Keep secrets and client data out of logs, plans and commits.
- For authorized implementation, commit each independently reviewable change locally after verification unless asked to leave changes uncommitted. Keep related code, tests and docs together. A milestone may contain several commits. Use review and rollback needs to choose boundaries, without a quota. Inspect the exact patch and preserve unrelated staged and unstaged work. Follow local history. Use a short, specific imperative subject and explain why in the body when useful.
- For named milestones use milestone or follow the active plan if skills are unavailable. Resume preserves the authorized stage. Verify the dedicated branch before edits and commits. Complete implementation and independent review in the same chat. Use a fresh read-only reviewer for the full outgoing change. Fix approved defects, rerun checks and repeat review on the final tip. If independent review is unavailable, self-review and report partial. Builders never merge or push. Integrate milestones only when explicitly authorized after required checks pass. Recheck any changed tip or target and verify remote ancestry before closure.
- Merge and push require owner authorization. Release requires separate approval.
