---
name: qa-verify
description: Verify changes with concrete build, test, contract, and runtime/visual checks instead of assuming code works.
---

# QA Verify

Use before closing any bug fix, UI change, or milestone. Apply the global `clean-code` skill to the full change. In review-only mode, report issues without editing.

## Verify in layers (run what applies)

1. **Static & unit checks:** Typecheck, lint, formatting, and focused tests for the changed paths (discover exact commands from `AGENTS.md` or package manifests).
2. **Contract checks:** When API, DB schema, or shared types changed, verify **both** producer and consumer build/pass against the same contract.
3. **Build check:** Confirm the affected app(s)/service(s) actually build cleanly.
4. **Runtime & visual proof:**
   - **API / backend:** Hit the real changed endpoint(s) locally/in test (happy path, invalid input, unauthorized access, missing record).
   - **Web / mobile UI:** Open the real app/browser/simulator when tools exist. Exercise the changed flow, inspect console/runtime logs, check loading/empty/error states, and inspect screenshots for layout regressions.
   - **Bug fixes:** Confirm the original symptom failed before (or explain why not reproducible) and passes after, plus check one nearby regression.
5. **Risk checks** — For changes to shared state or external effects, test relevant integration boundaries, retries and failures. Use race detection where supported for concurrent code.
6. **Final diff review** — Check for secrets, scope drift, duplicate rules and unnecessary layers across the full change. Rerun affected checks after any edits. Compare results with the baseline.

## Review handoff

For milestones, builder checks support **ready for Codex review**. The builder stops after committing evidence and reporting base and tip SHAs. Only Codex may merge and push after independent review, required checks and integration authorization.

## Honest reporting

Capture noisy logs privately, preserve exit codes and extract only relevant failures. Record exact output summary (brief):
- **Ran & passed:** `<command / flow>`
- **Failed:** `<command / exact failure>`
- **Skipped / not available:** `<what could not run and why — e.g., no iOS simulator on Linux>`

A skipped required check means the task is **partial**, never "done."
