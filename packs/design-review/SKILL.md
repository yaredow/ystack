---
name: design-review
description: Use when planning or reviewing user-facing flows, product design, UI/UX states, accessibility, or before-and-after visual changes.
---

# Product and UI design review

Check `docs/PRODUCT.md`, `docs/DESIGN.md` and existing UI components first so you reuse what already works. If the change has no user-facing flow or UI scope, say so and stop. A design review edits no source files unless implementation is explicitly authorized.

## 1. Classify the surface

Pick the mode by what the user's win looks like (classify hybrid pages per section):

- **Operate** (app UI, editors, settings, dashboards) — finish a task quickly. Calm hierarchy, scanability and minimal chrome beat decoration.
- **Persuade** (landing, pricing, marketing) — decide and act. One clear primary action, real objections answered and supplied proof beside each claim; never invent testimonials, metrics or guarantees.
- **Read** (docs, guides, changelogs) — understand clearly. Structure beats ornament.
- **Experience** (galleries, media, showcases) — stay inside the work. The content owns the viewport and chrome steps back.

## 2. Check the essentials

Evaluate each dimension against the plan, code or rendered screens (skip none; note clean areas briefly):

- **Hierarchy & flow:** If the screen could show only three things, which three? Keep one clear primary action, give each section one job and trace the user's step-by-step path.
- **States:** Specify what the user *sees* (not backend internals) for loading, empty (context plus next action), error (recoverable), success and partial/offline states where relevant.
- **Anti-slop & craft:** Flag stacked card soup where plain layout works, generic template grids, busy imagery behind text, modal-by-default flows, decorative shadows/glassmorphism/gradient CTAs, missing reduced-motion and jarring motion (`ease-in` on UI transitions, `scale(0)` entrances, motion on high-frequency actions). Ask: is the product unmistakable on the first screen, and would it still feel intentional with decorative shadows removed?
- **System reuse:** Align with `docs/DESIGN.md` tokens and existing components. Flag one-off styles or duplicate controls; note a missing `docs/DESIGN.md` as a gap.
- **Responsive & accessibility:** Intentional layout changes per viewport (not just "stack on mobile"), keyboard navigation, visible focus, screen-reader/ARIA labels, color contrast and 44px+ touch targets on mobile.
- **Copy clarity:** Plain, specific labels and error messages naming what happens. Cut buzzwords, hedging and filler that could fit any other product.

## 3. Settle open decisions

Look up facts in the repo yourself; ask the user only for product or design decisions. Group unresolved choices whose prerequisites are settled into one compact round (numbered, recommended option plus what happens if deferred) and wait before drafting fixes.

## 4. Verify rendered changes

For implemented UI changes, inspect actual screenshots (never claim "looks good" from code alone). Match the viewport (e.g. mobile, tablet or desktop as affected) and starting state between before and after captures, and avoid full-scroll captures unless asked. Never switch branches or stash another task's work to grab a baseline; reuse existing captures or use an isolated worktree when authorized.

## Output

Lead with concrete gaps: element or flow, what the user experiences if shipped unchanged and the smallest specific fix. Call out existing patterns to reuse, explicit non-goals and any unresolved decisions left pending.
