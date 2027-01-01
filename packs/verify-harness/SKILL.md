---
name: verify-harness
description: Use to build or refresh a repeatable way to test a UI, CLI, API or service through its real interface.
---

# Verification harness

Write down how to run and check the product so another session can repeat the test. Start with the project's existing scripts, fixtures and tools. Ask before adding dependencies.

## Inspect the project

Find the documented build and start commands, ports, environment variables, migrations and seed data. Check whether concurrent runs share a database, port or profile. Isolate each run or use one instance at a time. Resolve or report startup failures first.

## Document the checks

Use the project's existing verification docs or `docs/verification/`. Include working commands and make any helper scripts executable.

1. **Launch** from a known state. Wait for migrations and fixtures to finish. For a CLI, build once and run each case in a separate workspace.
2. **Doctor** — Run a read-only check against the running instance. Confirm the expected process owns the port, the build is current and the test account can access the feature.
3. **Drive** the public interface. Prefer labels, prompts and routes over screen coordinates. Check what a dry run actually changes on disk, over the network or in Git.
4. **Evidence** should show the result and side effects. Capture the failure before fixing a bug. Save recordings or matched screenshots for UI changes, command output for a CLI, request and response pairs for APIs, or measurements for performance work. Keep artifacts in a gitignored directory.
5. **Cleanup** — Clean up even after failure. Stop only processes or sessions started by this run. Remove scratch data and confirm the evidence survived.

Map 3–5 common flows. For each, give the starting state, steps, expected result, side effects and known limitations. If a refund test needs a paid order and the seed data has none, record the missing fixture. A disabled refund button doesn't prove the refund works.

## Run it

Run one complete flow before handing over a new harness. When refreshing one, repeat each mapped flow. Recheck the instance after unexpected results. Report any environment you couldn't test.

If the instructions are stale, update them. If a script fails, repair and rerun it. If the product fails, report the regression and keep the expected result intact. Continue running the project's automated checks.
