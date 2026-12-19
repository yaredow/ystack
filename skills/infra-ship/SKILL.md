---
name: infra-ship
description: Plan, harden, and deploy apps with a budget-appropriate infra tier (small-client vs production), baseline security checks, and brief rationale so the owner learns infra.
---

# Infra & Ship

Use for deployment setup, CI/CD, environments, databases, secrets, backups, monitoring, or web/mobile store releases. Check `packs/` for provider- or platform-specific guides.

## Mandatory security & reliability floor (every tier)

- Secrets only in env/secret manager—never committed, never exposed in client bundles (`NEXT_PUBLIC_`, mobile binaries, etc.).
- Authn/authz enforced server-side on every protected endpoint; validate all external input; restrict CORS; add basic rate limits on auth/write endpoints.
- Parameterized queries / safe ORM usage; least-privilege DB credentials; HTTPS/TLS everywhere.
- Forward-safe DB migrations; explicit rollback plan before destructive schema changes.
- Health check endpoint and actionable startup/error logging (without logging tokens or PII).

## Tier 1 — `small-client` (cheap, boring, low-maintenance)

- Prefer the fewest moving parts (e.g., managed PaaS or single container host + reverse proxy with automatic TLS + managed or containerized DB with off-box automated backups).
- Separate dev vs. prod env vars; simple deploy script or CI push-to-deploy.
- Minimum ops: automated daily DB backup + documented restore command, uptime check, error alerts, clear client handover doc (accounts, DNS, billing, env template).

## Tier 2 — `production` (high-budget / higher stakes)

- Separate `dev`, `staging`, and `prod` environments with isolated DBs and secrets.
- CI pipeline running lint, typecheck, tests, security/dependency audit, and build before deploy.
- Tested rollback path, zero/low-downtime migrations, automated backups **plus a verified restore test**.
- Structured logs, error tracking, metrics/alerts, rate limiting/WAF, domain/SSL automation.
- For mobile apps: release signing safety, staged rollout, crash reporting, store privacy/permission disclosures, and backward-compatible API versioning.

## Teaching & approval rules

- Include a **1-line "why"** for every major infra choice (networking, backups, caching, indexes, scaling limits) so the owner compounds real infra skill.
- **Always pause for owner confirmation** before touching live DNS, production databases, cloud billing, store submissions, or destructive commands.
- Document exact deploy, rollback, and backup-restore commands in `AGENTS.md` (or a linked ops note) once verified.
