---
name: workflow
description: End-to-end build workflow for new apps and features (research, plan, critique, code, check, ship), plus shared UI design craft. Use whenever starting a new app/site/tool/game, running any build stage, or doing UI design/implementation work.
---

# App Build Workflow

Follow **only** the stage requested. Read that stage's file in `references/` before starting and ignore the other stages. For any UI design, coding, or review work, also read `references/design-craft.md`.

## Shared Rules (All Stages)
- **Hand off through files, not chat history:** each stage runs in a fresh worker and passes state via `docs/RESEARCH.md`, `docs/PLAN.md`, and code/tests.
- **Standalone manual handoff:** at the end of every stage, print a ready-to-paste 1-line **Next stage prompt** (e.g., `Use workflow Stage 2 (Plan). Chosen direction: <X>.`) so the owner can run the next stage manually in a fresh session without an orchestrator.
- **Memory & capture (if an Obsidian wiki is configured):** if the session did not start with injected vault memory, read `hot.md` and `_meta/profile.md` before starting; before finishing any stage that changes files or establishes durable decisions/preferences, stage a quick note with `/wiki-capture --quick` (skip quietly if no wiki is configured).
- **Keep the owner in control:** every stage ends with a **5-bullet Executive Summary** (decisions made, what changed, open risks, what needs deciding) so the owner never has to wade through long docs to steer.
- **Ask before assuming:** never start Research on a fuzzy brief, and never lock a Plan without the owner choosing the direction, tech stack trade-offs, style, and screen/panel layouts.
- **Git hygiene:** use Conventional Commits (`type(scope): summary`). Never add `Co-authored-by:` or AI agent attribution trailers to commits or PRs. **Never `git push` without explicit approval.**
- **Scope & truth:** only edit files inside your assigned scope. Treat current code and passing tests as more authoritative than old notes.

## Owner Gates (4 checkpoints)
1. **Brief** — clarify goal, audience, platform, constraints before Research starts.
2. **Direction** — pick product direction from Research before Planning starts.
3. **Plan, Stack & Layouts** — approve the 1-page Architecture & Stack Card (with trade-offs), "Not in v1" cut list, 3 static style samples, and static layouts of every main screen & panel before any code is written.
4. **Ship** — approve push to private GitHub and deploy on Vercel (once, at the end).

## Stage Router
- **1. Research** (frontier model, high effort) -> Read `references/1-research.md`
- **2. Plan** (frontier model, high effort) -> Read `references/2-plan.md` + `references/design-craft.md`
- **3. Critique** (independent frontier reviewer, high effort) -> Read `references/3-critique.md`
- **4. Code** (frontier models, medium effort — split by UI/design, backend/core, and writing/docs) -> Read `references/4-code.md` + `references/design-craft.md`
- **5. Check** (independent frontier reviewer, medium effort) -> Read `references/5-check.md` + `references/design-craft.md`
- **6. Ship** (docs refresh, push gate, cleanup, wiki capture — medium effort) -> Read `references/6-ship.md`

## Fast Path: Small Feature or Fix (Existing App)
Skip stages 1–3. Read `references/design-craft.md` (if UI is touched) -> `references/4-code.md` -> `references/5-check.md` (scoped to the change). Always ask before pushing.
