---
name: workflow
description: End-to-end build workflow for new apps and features (research, plan, critique, code, check, ship), plus shared UI design craft. Use whenever starting a new app/site/tool/game, running any build stage, or doing UI design/implementation work.
---

# App Build Workflow

Follow **only** the stage requested. Read that stage's file in `references/` before starting and ignore the other stages. For any UI design, coding, or review work, also read `references/design-craft.md` and the `design-taste` skill.

## First-Time Setup (Offer Once)
Before the first stage in a session, check the global rules file your agent loads every session (e.g. `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, or your agent's equivalent). If it doesn't mention `workflow`, offer once to add the starter lines from `templates/AGENTS.md` (in this skill's folder). On a yes, merge them into the existing file (never overwrite, skip anything already covered) and show what changed. On a no, carry on without asking again this session.

## Shared Rules (All Stages)
- **Skill names are plain names:** when a step says "use the `impeccable` skill", call it however your agent calls skills (e.g. `/skill`, `$skill`, or by name). If a named skill isn't installed, say so once and carry on with the step's intent.
- **Hand off through files, not chat history:** each stage runs in a fresh worker and passes state via `docs/RESEARCH.md`, `docs/PLAN.md`, and code/tests.
- **Standalone manual handoff:** at the end of every stage, print a ready-to-paste 1-line **Next stage prompt** (e.g., `Use workflow Stage 2 (Plan). Chosen direction: <X>.`) so the owner can run the next stage manually in a fresh session without an orchestrator.
- **Memory & capture (if an Obsidian wiki is configured):** if the session did not start with injected vault memory, read `hot.md` and `_meta/profile.md` before starting; before finishing any stage that changes files or establishes durable decisions/preferences, stage a quick note with the `wiki-capture` skill in quick mode (skip quietly if no wiki is configured).
- **Keep the owner in control:** every stage ends with a **short Executive Summary**, sized to the work (decisions made, what changed, open risks, what needs deciding) so the owner never has to wade through long docs to steer. After coding a feature or change, always include a short, plain-English **"How it works under the hood"** walkthrough so the owner understands what was built without reading every diff.
- **Ask before assuming:** never start Research on a fuzzy brief, and never lock a Plan without the owner choosing the direction, tech stack trade-offs, hosting, style, and screen/panel layouts.
- **Ports & watching:** solo workers and owner previews use port **3000**; parallel workers each take their own port (`3000 + track number`: 3001, 3002, …), check it's free first, and stop their server when done. Inside Orca, hands-on browser work happens in a visible Orca browser tab so the owner can watch; scripted tests stay headless.
- **No secrets or bloat in git:** never commit `.env*` files, API keys, tokens, credentials, bulk QA screenshots (`docs/screenshots/`), or throwaway milestone/spike scratch folders (`docs/status/`, `docs/samples/`, rejected `art/` spikes). Keep secrets in `.env.local` (git-ignored) and the host's environment settings; keep only durable docs and a few compact `README` showcase images in git.
- **Git hygiene:** use Conventional Commits (`type(scope): summary`). Never add `Co-authored-by:` or AI agent attribution trailers to commits or PRs. **Never `git push` without explicit approval.**
- **Scope & truth:** only edit files inside your assigned scope. Treat current code and passing tests as more authoritative than old notes.

## Owner Gates (4 checkpoints)
1. **Brief** — clarify goal, audience, platform, constraints before Research starts.
2. **Direction** — pick product direction from Research before Planning starts.
3. **Plan, Stack & Layouts** — approve the concise Architecture & Stack Summary (with trade-offs, hosting and repo visibility), "Not in v1" cut list, 3 static style samples, and static layouts of every main screen & panel before any code is written.
4. **Ship** — approve the push and deploy to the host chosen in the Plan (once, at the end).

## Stage Router
- **1. Research** (frontier model, high effort) -> Read `references/1-research.md`
- **2. Plan** (frontier model, high effort) -> Read `references/2-plan.md` + `references/design-craft.md`
- **3. Critique** (independent frontier reviewer, high effort) -> Read `references/3-critique.md`
- **4. Code** (frontier models, medium effort — split by UI/design, backend/core, and writing/docs) -> Read `references/4-code.md` + `references/design-craft.md`
- **5. Check** (independent frontier reviewer, medium effort) -> Read `references/5-check.md` + `references/design-craft.md`
- **6. Ship** (docs refresh, security check, push gate, post-deploy check, cleanup, wiki capture — medium effort) -> Read `references/6-ship.md`

## Choosing a Path
- **Full path (new app or rebuild):** Stages 1–6, all 4 gates.
- **Feature Path (big feature in an existing app):** skip Research unless the direction is unclear (then run a short Research limited to the feature). Run Plan -> Critique -> Code -> Check -> Ship. Write the plan as `docs/plans/<feature>.md` scoped to the feature (stack is already set; cover only new screens/panels, states, data changes and tracks). Gates: Plan & Layouts (for the touched screens) and Ship.
- **Fast Path (small feature or fix):** skip Stages 1–3. Read `references/design-craft.md` (if UI is touched) -> `references/4-code.md` -> `references/5-check.md` (scoped to the change). Always ask before pushing.

If unsure which path fits, ask the owner with a recommendation (new screens or data model changes -> Feature Path; one component or bug -> Fast Path).
