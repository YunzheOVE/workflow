# workflow

An agent- and model-agnostic **6-stage app build workflow skill** (plus a shared UI craft & verification floor) designed for Claude Code, Codex CLI, Cursor, Antigravity, and any other AI coding agent that reads `SKILL.md` skills.

It breaks software builds into **clean, fresh-worker stages** with **4 human decision gates** so you stay in control of product direction, tech stack trade-offs, UI layouts, and shipping—without drowning in boilerplate or chat history.

---

## Stages & Owner Gates

| Stage | Playbook | Profile | Human Gate |
|---|---|---|---|
| **1. Research** | `references/1-research.md` | Frontier model, high effort | **Gate 1 (Brief)** before starting -> **Gate 2 (Direction)** after research |
| **2. Plan** | `references/2-plan.md` + `references/design-craft.md` | Frontier model, high effort | **Gate 3 (Plan, Stack Card & Static Layouts)** after Critique fixes |
| **3. Critique** | `references/3-critique.md` | Independent frontier reviewer, high effort | Automatic before Gate 3 (read-only critique of `docs/PLAN.md`) |
| **4. Code** | `references/4-code.md` + `references/design-craft.md` | Frontier models, medium effort | Cohesive tracks (UI / core / docs), headless verification |
| **5. Check** | `references/5-check.md` + `references/design-craft.md` | Independent frontier reviewer, medium effort | Exploratory Mode Matrix + visual craft audit (read-only) |
| **6. Ship** | `references/6-ship.md` | Medium effort | **Gate 4 (Ship)** — final docs, secrets check, explicit push approval, live-site smoke test + rollback |

For a big feature in an existing app, use the **Feature Path** (Plan → Critique → Code → Check → Ship, with the plan in `docs/plans/<feature>.md`). For small features or bug fixes, use the **Fast Path** (skips Stages 1–3).

---

## Quick Install

### Option 1: Skillshare (Recommended — syncs Claude, Codex, Cursor & Antigravity)

```bash
skillshare install YunzheOVE/workflow
skillshare sync
```

Update later on any machine:

```bash
skillshare update --all && skillshare sync
```

### Option 2: Install Script (macOS / Linux / Windows)

Uses Skillshare automatically if installed; otherwise copies `SKILL.md` and `references/` into your detected agent skill folders (`~/.claude/skills/workflow`, `~/.codex/skills/workflow`, `~/.cursor/skills/workflow`).

**macOS / Linux:**
```bash
git clone https://github.com/YunzheOVE/workflow.git
cd workflow
./install.sh
# Optional: also install the portable AGENTS.md starter if you don't have one
./install.sh --with-agents-md
```

**Windows (PowerShell):**
```powershell
git clone https://github.com/YunzheOVE/workflow.git
cd workflow
.\install.ps1
# Optional: also install the portable AGENTS.md starter if you don't have one
.\install.ps1 -WithAgentsMd
```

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

Each stage hands off through files (`docs/RESEARCH.md`, `docs/PLAN.md`, code/tests) and ends with a **5-bullet Executive Summary** plus a copy-pasteable **Next stage prompt** for your next fresh session.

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

1. Install **Skillshare** and run `skillshare install YunzheOVE/workflow && skillshare sync`.
2. Install any companion skills you want from the list above.
3. Copy `templates/AGENTS.md` to `~/.codex/AGENTS.md` (and put `@~/.codex/AGENTS.md` in `~/.claude/CLAUDE.md` so Claude Code and Codex share one tiny global rules file).
4. *(Optional)* Clone your Obsidian wiki vault if you use cross-session memory (`wiki-capture` / `wiki-query`).

---

## License

MIT
