# workflow

An agent- and model-agnostic **6-stage app build workflow skill** (plus a shared UI craft & verification floor) designed for Claude Code, Codex CLI, Cursor, Antigravity, and any other AI coding agent that reads `SKILL.md` skills.

It breaks software builds into **clean, fresh-worker stages** with **4 human decision gates** so you stay in control of product direction, tech stack trade-offs, UI layouts, and shipping—without drowning in boilerplate or chat history.

---

## Stages & Owner Gates

| Stage | Playbook | Profile | Human Gate |
|---|---|---|---|
| **1. Research** | `references/1-research.md` | Frontier model, high effort | **Gate 1 (Brief)** before starting -> **Gate 2 (Direction)** after research |
| **2. Plan** | `references/2-plan.md` + `references/design-craft.md` | Frontier model, high effort | **Gate 3 (Plan, Stack Summary & Static Layouts)** after Critique fixes |
| **3. Critique** | `references/3-critique.md` | Independent frontier reviewer, high effort | Automatic before Gate 3 (read-only critique of `docs/PLAN.md`) |
| **4. Code** | `references/4-code.md` + `references/design-craft.md` | Frontier models, medium effort | Cohesive tracks (UI / core / docs), headless verification |
| **5. Check** | `references/5-check.md` + `references/design-craft.md` | Independent frontier reviewer, medium effort | Exploratory Mode Matrix + visual craft audit (read-only) |
| **6. Ship** | `references/6-ship.md` | Medium effort | **Gate 4 (Ship)** — final docs, secrets check, explicit push approval, live-site smoke test + rollback |

For a big feature in an existing app, use the **Feature Path** (Plan → Critique → Code → Check → Ship, with the plan in `docs/plans/<feature>.md`). For small features or bug fixes, use the **Fast Path** (skips Stages 1–3).

---

## Quick Install

### Option 1: Let your agent install it (any agent)

Paste this into your AI coding agent (Claude Code, Codex, Cursor, Antigravity, Gemini, …):

```text
Install the `workflow` skill from https://github.com/YunzheOVE/workflow into your global skills folder (the whole repo: SKILL.md, references/ and templates/). Then offer to add the starter rules from templates/AGENTS.md to my global rules file.
```

Your agent knows where its own skills and rules live, so there are no paths to set up. To update later, ask it to "update the workflow skill from GitHub".

### Option 2: Skillshare (one install, synced to every agent)

```bash
skillshare install YunzheOVE/workflow
skillshare sync
```

Update later with `skillshare update --all && skillshare sync`.

### First run

The first time you use the skill, it checks whether your agent's global rules file mentions `workflow`. If not, it offers once to merge in the short starter from `templates/AGENTS.md`. This step is optional: agents find the skill from its description either way; the rules file just makes it always-on and adds commit rules.

---

## How to Run Each Stage Manually

Open any AI coding agent in your project repo and name **`workflow` + the stage**:

- **Stage 1 (Research):** `Use workflow Stage 1 (Research) for <your app idea>.`
- **Stage 2 (Plan):** `Use workflow Stage 2 (Plan). Chosen direction: <X>.`
- **Stage 3 (Critique):** `Use workflow Stage 3 (Critique) on docs/PLAN.md.`
- **Stage 4 (Code):** `Use workflow Stage 4 (Code) for <track/scope> from docs/PLAN.md.`
- **Stage 5 (Check):** `Use workflow Stage 5 (Check) on this branch.`
- **Stage 6 (Ship):** `Use workflow Stage 6 (Ship).`
- **Feature Path (Big feature, existing app):** `Use workflow Feature Path to plan <feature>.`
- **Fast Path (Small fix/feature):** `Use workflow Fast Path to <fix/add X>.`

Each stage hands off through files (`docs/RESEARCH.md`, `docs/PLAN.md`, code/tests) and ends with a **short Executive Summary** (sized to the work) plus a copy-pasteable **Next stage prompt** for your next fresh session.

---

## Recommended Companion Skills

`workflow` works standalone, and pairs best with these skills installed globally (e.g. via Skillshare):

- **UI design, critique & polish:** `impeccable`, `emil-design-eng`, `web-design-guidelines`
- **Headless browser testing:** `playwright-cli`
- **Lean code review:** `ponytail-review`
- **Deep user research (X / Reddit / web):** `agent-reach`
- **Optional long-term memory across sessions:** `obsidian-wiki` (`wiki-capture`, `wiki-query`, `wiki-ingest`)
- **Framework-specific (optional):** `vercel-react-best-practices`, project-level `shadcn`

---

## Multi-Machine / Laptop Setup

1. Install the skill (either option above) on the new machine.
2. Install any companion skills you want from the list above.
3. Bring your own global rules file over, or accept the first-run offer to start from `templates/AGENTS.md`.
4. *(Optional)* Clone your Obsidian wiki vault if you use cross-session memory (`wiki-capture` / `wiki-query`).

---

## License

MIT
