# Design system

Record agreed UI decisions here when the project lacks an existing design reference.

## Direction

- **Tone:** `<e.g., calm utilitarian, crisp editorial, warm playful — no generic templates>`
- **References / inspirations:** `<concrete products or screenshots and what to borrow>`
- **Surfaces:** `<web | mobile | both>`

## Tokens

- **Palette:** `bg`, `surface`, `surface-muted`, `border`, `text`, `text-muted`, `accent`, `accent-contrast`, `danger`, `warning`, `success` *(include light & dark values if both supported)*
- **Typography:** `<display / body / mono fonts, weight rules, type scale, line-height>`
- **Spacing & radius:** `<base grid e.g. 4px/8px, radius scale, elevation/border policy>`
- **Motion:** `<duration/easing ranges, reduced-motion behavior>`

## Layout & states

- **Navigation pattern:** `<primary structure and breakpoint/platform adaptations>`
- **Required states for every data screen:** loading (skeleton/indicator), empty (clear action), error (recoverable message), offline/slow-network where relevant.
- **Platform notes:** `<mobile: safe areas, 44pt+ targets, keyboard avoidance, native gestures | web: keyboard nav, focus rings, responsive widths>`

## Anti-slop rules

- `<project-specific do / don't rules — e.g., max 1 accent color per view, no nested card soup, consistent icon stroke>`
