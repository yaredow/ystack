---
name: design-system
description: Establish a cohesive, non-generic visual design system in docs/DESIGN.md and audit or polish UI across web and mobile without AI slop.
---

# Design System

Use before building UI screens, when choosing visual direction/colors/type, or during a UI polish/audit pass. Check `packs/` for optional web/mobile-specific design references.

## Mode A — Create or update `docs/DESIGN.md`

1. Ask 1 short question if direction is undefined (audience, mood, 2–3 reference products, light/dark, web/mobile).
2. Define concrete tokens—not vague adjectives:
   - **Palette:** restrained neutral ramp + 1 primary accent + semantic status colors. Check text/background contrast (≥ 4.5:1 body, ≥ 3:1 large text/UI icons).
   - **Typography:** intentional font pairing (avoid generic default stacks unless deliberately chosen), clear size/weight hierarchy, readable measure and line-height.
   - **Spacing & radius:** single grid scale (e.g., 4/8px), consistent border/elevation rules (pick flat+border *or* soft shadows, don't mix randomly).
   - **Motion:** subtle, purposeful transitions; respect reduced-motion settings.
3. Define required screen states (loading, empty, error, offline/slow) and platform ergonomics:
   - **Web:** responsive widths, keyboard nav, visible focus rings, clean semantic structure.
   - **Mobile:** safe areas, ≥ 44pt touch targets, keyboard avoidance, platform-appropriate navigation and gestures.
4. Write the result into `docs/DESIGN.md` (keep compact). Add a **1-line "why"** beside key palette/type/layout choices so the owner builds design judgment over time.

## Mode B — Audit / polish existing UI

Inspect the real screens (code + screenshots/simulator/browser if available) against `docs/DESIGN.md` and flag concrete fixes for:
- **Generic AI slop:** excessive gradients/glows, rainbow accents, nested card-in-card soup, oversized empty hero padding, inconsistent icon styles, arbitrary magic-number spacing.
- **Hierarchy & alignment:** unclear primary CTA, weak visual weight contrast, misaligned baselines, cramped or ragged lists.
- **Missing states & contrast:** blank loading flashes, dead-end empty states, low-contrast muted text, clipped mobile headers/bottom sheets.
- **Fix in priority order** (high-impact layout/contrast/hierarchy first) and re-verify visually.

## Guardrails

- Reuse existing tokens/components; never hardcode stray hex colors or one-off font sizes when tokens exist.
- Never claim UI looks good without checking rendered output (or explicitly noting it could not be rendered).
