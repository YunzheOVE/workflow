# Shared Agent Rules

A one-time starter for the global rules file your agent loads every session (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, or your agent's equivalent). The `workflow` skill offers to merge it in on first run; after that the file is yours to edit (this template won't track it).
Keep it small. Build/UI rules live in the `workflow` skill, so this file only points there and never repeats them.
Using several agents? Keep one rules file and have the others import or point to it, so you edit rules in one place.

## Building and UI

For any new app, feature, or UI work, use the **`workflow`** skill (`workflow/SKILL.md`, stage playbooks in `workflow/references/1-research.md` through `6-ship.md`, and shared UI craft/browser rules in `workflow/references/design-craft.md`).
- Follow only the requested stage and read its `references/` file before starting.
- Ports, headless browser checks and secrets rules are in the skill's Shared Rules.

## Optional Long-Term Memory (Obsidian Wiki)

If an Obsidian wiki vault is configured in your environment:
- Read `hot.md` and `_meta/profile.md` (plus `_meta/todos.md` for open work) if vault memory was not injected at session start.
- Before finishing any task that changed files or established durable preferences/decisions, use the `wiki-capture` skill in quick mode to stage reusable findings to `_raw/`.

## Git Commit Messages

Use Conventional Commits: `type(optional scope): short summary`, imperative, lowercase, no trailing period, under ~72 characters (e.g., `feat: add study timer`). Never add `Co-authored-by:` or AI agent attribution trailers to commits or PRs. Never `git push` without explicit approval.
