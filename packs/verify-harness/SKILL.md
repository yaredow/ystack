---
name: verify-harness
description: Use when a project lacks a repeatable way to drive and verify real UI, CLI, API or service behavior, or when refreshing an existing verification harness.
---

# Verification harness

Build or refresh a project-specific verification recipe for the next cold agent, not a human. Inspect the repo first; ask only for facts you cannot observe. Match evidence to the surface: interactive recordings for live GUI flows, scripted screenshots for headless UI, output pairs or measured probes for CLI/API/perf changes, and side-effect checks alongside visible state.

## 1. Inspect the repo

- **Surface & run:** primary user-facing surface (web, mobile, CLI/TUI, API, service) and its documented start/build command, ports, env vars, migrations and seed data. Fix or report startup blockers first.
- **Drive & observe:** reuse existing harnesses (Playwright, Cypress, expect/PTY, curl) before adding tooling. Prefer stable handles (ARIA labels, data attributes, prompt strings, routes) over coordinates or tab order. Get approval before adding dependencies.
- **Isolate:** note whether two instances can run side by side (ports, data dirs, profiles). If not, explicitly refuse to double-drive a shared instance.

## 2. Write the harness and feature map

Place it where project rules expect local verification docs or skills (for example `docs/verification/` or an existing local skills directory). Leave no unfilled placeholders:

- **Launch:** exact command reaching a usable state from clean data (migrations and seed data complete, not just a health endpoint responding early). For short-lived CLIs/TUIs, build once and run each drive in an isolated session.
- **Doctor:** one read-only check confirming the instance is worth driving (right process/PID owns the port, expected build/version, valid auth — e.g. `lsof -i :<port>` or `ss -ltnp` plus `ps -p <pid> -o args=`).
- **Drive:** real commands and selectors from this repo, exercising the user path rather than test-only endpoints or internal setters. Verify what any dry-run or test mode actually skips by observing files, network or git refs.
- **Evidence:** proportional artifacts in a gitignored directory (e.g. `.artifacts/<task>/`), kept beside the capture script so runs stay repeatable. For bug fixes, capture the failing before-state before patching.
- **Cleanup:** kill only PIDs or sessions this run started (never by process name). Delete scratch state while preserving evidence.
- **Helpers:** every bundled script must be executable with its exact invocation documented.
- **Feature map:** seed an index plus 3–5 core user-facing flows (how to reach it, how to drive it, observable pass state and side effects, and gotchas). If seed data lacks a precondition, record the gap in gotchas instead of weakening the flow.

## 3. Prove it before handing over

Run the harness end to end once: Launch → Doctor → drive one mapped flow → capture evidence → Cleanup. Confirm the evidence still exists after cleanup, and run cleanup after failed attempts too so nothing stays stranded. Flag every stand-in step (e.g. local stack vs remote target) as unverified on the real target.

## 4. Keep it honest

When refreshing an existing harness, check each mapped flow against source and live runs (doctor before driving and after any surprise; reset or relaunch wedged states). Classify mismatches strictly: **doc drift** (update the map), **harness gap** (fix the script/recipe and re-prove live), or **product regression** (report it — never weaken the map to paper over broken behavior).

Verification harnesses complement automated tests, typechecks and builds; they never replace them.
