# Optional skills

Enable only what you use. Packs link into global skill directories and stay out of client projects.

- `ystack pack add scope` enables project scoping and client briefs.
- `ystack pack add find-skill` enables explicit external skill discovery.
- `ystack pack add verify-harness` enables building and maintaining repeatable app verification harnesses.
- `ystack pack add design-review` enables product flow, UI/UX state, anti-slop and visual review.
- `ystack pack remove scope` removes that owned link. Use `--targets codex` to limit changes to one target.

For recurring domain-specific work, `ystack new-skill <name> --pack` creates a local scaffold. Give it a concrete trigger, an example of the decision it changes and a way to verify the result. Keep project architecture in project rules.
