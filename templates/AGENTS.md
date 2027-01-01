# Project rules

- **Layout and ownership** — <packages, policy boundaries and local rules>
- **Commands** — <setup, test, lint, typecheck and build>
- **Contracts** — <sources of truth and compatibility constraints>

## Working agreements

- **Skills:** Use `clean-code` (investigation, fixes, commits), `qa-verify` (verification, review), `audit-plan` (audits, planning), `milestone` (named milestones).
- **Project docs:** When present, consult `docs/PRODUCT.md`, `docs/DESIGN.md`, `docs/DECISIONS.md` and `docs/SOLUTIONS.md`; update them only when a decision or non-obvious root cause would hurt to rediscover.
- **Safety:** Investigation and review are read-only. Keep edits scoped and secrets out of logs, plans and commits. Get explicit approval for auth, permissions, privacy, billing, migrations, public contracts or prod infra. Merge, push and release each require owner authorization.
- **Commits:** Follow `clean-code` for authorized implementation unless asked to leave changes uncommitted. Preserve unrelated staged and unstaged work.
- **Milestones:** Follow `milestone` or the handoff in the active plan. Resume only the approved stage. Verify the branch first; complete implementation and independent review in the same chat with a fresh read-only reviewer, rerun checks and review after fixes, and report `partial` if independent review or required proof is missing. Builders never merge or push. Integrate only when explicitly authorized after required checks pass; recheck any changed tip or target and verify remote ancestry before closure.
