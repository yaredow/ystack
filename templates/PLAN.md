# Initiative name

## Checkpoint

- **Updated:** YYYY-MM-DD · **Branch:** `<branch>` · **Base:** `<commit>`
- **Active:** `M1` · **Status:** `ready | in progress | blocked | partial`
- **Completed:** none *(collapse finished milestones to 1 line below)*
- **Blockers / decisions pending:** none
- **Next action:** `<first file, command, or check>`

- **Authorization:** `<planning only unless granted, approved scope and unresolved gates>`

New milestone: run `ystack start <slug> M<n> --base <verified-ref>` before edits. Confirm the exact branch. Resume only the existing matching branch.

## Goal & boundaries

`<1–2 lines: observable outcome and what is explicitly out of scope>`

## Findings (optional — flaw audits only)

- `F1` · **Confirmed | Hypothesis** · `<file:line>` · `<impact & root cause>`

## Milestones

- [ ] **M1 — Observable outcome**
  - **Paths:** `<exact dirs/files allowed to edit>`
  - **Depends on:** none
  - **Branch:** `implementation/<slug>-m1`
  - **Contract:** `<inputs, outputs, failure cases, approved UI states or reproduction, exclusions>`
  - **Tasks:**
    - `<concrete step>`
    - `<concrete step>`
  - **Evidence:** `<where to record results, required runtime proof and rollback if applicable>`
  - **Exit check:** `<exact command or runtime proof>`
  - **Prompt:** `Implement <Initiative> M1`

- [ ] **M2 — Observable outcome**
  - **Paths:** `<exact dirs/files>`
  - **Depends on:** M1
  - **Branch:** `implementation/<slug>-m2`
  - **Contract:** `<inputs, outputs, failure cases, approved UI states or reproduction, exclusions>`
  - **Tasks:**
    - `<concrete step>`
  - **Evidence:** `<where to record results, required runtime proof and rollback if applicable>`
  - **Exit check:** `<exact command or runtime proof>`
  - **Prompt:** `Implement <Initiative> M2`

<!-- When a milestone passes, collapse it to ONE line so later chats stay cheap:
- [x] M1 — Short outcome (branch/commit, checks passed)
-->
