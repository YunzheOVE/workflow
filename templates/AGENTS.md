# Shared Agent Rules

Keep this file small. Put build/UI workflows inside the `workflow` skill rather than duplicating them here.
For Claude Code, put `@~/.codex/AGENTS.md` in `~/.claude/CLAUDE.md` so both tools share one rules file.

## Building and UI

For any new app, feature, or UI work, use the **`workflow`** skill (`workflow/SKILL.md`, stage playbooks in `workflow/references/1-research.md` through `6-ship.md`, and shared UI craft/browser rules in `workflow/references/design-craft.md`).
- Follow only the requested stage and read its `references/` file before starting.
- Always run Playwright / browser checks strictly headless (never `--headed`). Serve live previews on port 3000 when free.

## Optional Long-Term Memory (Obsidian Wiki)

If an Obsidian wiki vault is configured in your environment:
- Read `hot.md` and `_meta/profile.md` (plus `_meta/todos.md` for open work) if vault memory was not injected at session start.
- Before finishing any task that changed files or established durable preferences/decisions, run `/wiki-capture --quick` to stage reusable findings to `_raw/`.

## Git Commit Messages

Use Conventional Commits: `type(optional scope): short summary`, imperative, lowercase, no trailing period, under ~72 characters (e.g., `feat: add study timer`). Never add `Co-authored-by:` or AI agent attribution trailers to commits or PRs. Never `git push` without explicit approval.
