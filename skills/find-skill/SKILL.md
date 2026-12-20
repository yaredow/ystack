---
name: find-skill
description: Find and safely install an official or vetted skill via npx skills when a specialized domain or stack genuinely needs one—instead of improvising from scratch.
---

# Find Skill

Use **before** improvising in a specialized area where real expertise matters—UI/design systems, framework/mobile best practices (e.g., Next.js, Expo/EAS), database/RLS/performance tuning, security audits, or provider deployments—and no matching skill is already installed.

**Do NOT use** for simple bug fixes, plain CRUD, small UI tweaks, or well-understood standard logic.

## Steps

1. **Check installed skills first** so you don't duplicate or conflict with what is already available.
2. **Search narrowly** using trusted tooling. Get approval before npx downloads or executes an unreviewed CLI.
   ```bash
   npx skills find <specific-topic>
   ```
3. **Prefer official / maintainer sources** over random repos (for example: `vercel-labs/agent-skills`, `expo/skills`, `supabase/agent-skills`, `anthropics/skills`). Avoid installing full competing workflow frameworks alongside `ystack`.
4. **Pause and ask the owner before installing:**
   - Show the exact repo, skill name, why it helps, and install command (e.g., `npx skills add <owner>/<repo> --skill <name>`).
   - Note that third-party skills/scripts run inside an agent with shell access—skim before trusting unknown repos.
5. **Install only the single needed skill** (prefer `--skill <name>` over `--skill '*'`), then continue the task using it.

## Guardrails

- Never install skills silently or run untrusted bundled scripts without owner approval.
- Keep it lean: one strong skill per domain, not three overlapping ones.
- If no trustworthy skill exists, say so briefly and proceed with official docs + normal verification.
