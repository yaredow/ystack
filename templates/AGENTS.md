# Project rules

- **Layout and ownership** — <packages, policy boundaries and local rules>
- **Commands** — <setup, test, lint, typecheck and build>
- **Contracts** — <sources of truth and compatibility constraints>

When relevant, read `docs/PRODUCT.md`, `docs/DESIGN.md`, `docs/DECISIONS.md` and `docs/SOLUTIONS.md` if present. Record decisions and causes that would be hard to rediscover.

## Everyday work

Use `clean-code` for investigation, fixes and commits, `qa-verify` for review and `audit-plan` for audits and planning. Investigation and review are read-only. Preserve unrelated changes. Keep secrets out of logs, plans and commits.

Get explicit approval for changes to authentication, permissions, privacy, billing, migrations, public contracts or production infrastructure. Merge, push and release each need separate approval.

## Milestones

Follow `milestone` or the handoff in the active plan. Resume only the approved stage. Verify the branch before editing.

Complete implementation and independent review in the same chat. Use a fresh read-only reviewer. After fixes, rerun checks and repeat review. Report `partial` if required evidence or independent review is missing.

Builders never merge or push. Integrate only when explicitly authorized after required checks pass. Recheck any changed tip or target and verify remote ancestry before closure.
