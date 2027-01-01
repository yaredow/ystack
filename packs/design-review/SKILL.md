---
name: design-review
description: Use when planning or reviewing user flows, UI states, accessibility or before-and-after visual changes.
---

# Design review

Read the product brief, design rules and relevant components first. Check `docs/PRODUCT.md` and `docs/DESIGN.md` when present. Stop if there is no user-facing change. Reviews are read-only unless the user also requests implementation.

## Start with the task

Identify what the user came to do. On a dashboard, trace the common action and count the steps. On a pricing page, check whether a buyer can compare costs and see what happens next. Verify claims against supplied evidence. Never invent testimonials, metrics or guarantees.

For documentation, check whether readers can find the answer. In a gallery, check whether controls obscure the work. Review mixed pages section by section.

## Walk through the flow

- Identify the primary action and follow it through completion. Flag competing actions or extra steps, such as a modal that repeats the previous screen.
- Check loading, empty, error, success and partial or offline states where relevant. Can someone recover from a failed submission without retyping their work?
- Check what changes at each screen size. Test keyboard navigation, visible focus, accessible names, contrast, touch targets and reduced motion.
- Compare spacing, color, type and controls with existing components. Flag one-off styles, nested cards or animation when they obscure a relationship, delay a task or make text hard to read.
- Check that labels say what will happen and that error messages explain how to recover.

## Verify and report

For implemented changes, inspect rendered screens. Match the viewport, data and starting state in before-and-after screenshots. Capture the relevant area unless asked for a full page. Use existing captures or an authorized isolated worktree. Never switch branches or stash someone else's work to get a baseline.

Distinguish observations from checks still needed. For each issue, name the screen, the consequence and the smallest fix. Point to components worth reusing. Group open product decisions, recommend a default and explain what depends on the answer. Resolve those decisions before drafting fixes.
