# Stage 6: Ship

**Goal:** Leave the owner with a clear high-level map of the finished app, get explicit push/deploy approval, clean up workspaces, and capture lessons.

## Step 1 — Final High-Level Docs (medium effort, or lightweight pass)
- Refresh `README.md` in the owner's style, leading with the final **1-Page "How It Works" Architecture & Stack Card** (stack, data flow diagram, folder map, local run commands) so the owner can re-orient in 60 seconds months later.
- Refresh `DESIGN.md` and `PRODUCT.md` so they accurately match what shipped (no stale routes, dropped features, or old counts).

## Step 2 — Owner Preview & Push Gate (Mandatory)
- If the owner wants to test live first, start the production build on **port 3000**; if running inside Orca, open it in an Orca browser tab (`orca tab create --url http://localhost:3000/`), otherwise tell the owner `http://localhost:3000/` is ready.
- Present a **5-bullet Executive Summary** (what shipped, verification results, target repo & branch) and ask for explicit approval before pushing:
  - Merge to `main`, push to private GitHub, and deploy on Vercel (recommended)
  - Push feature branch first (Vercel preview / PR)
  - Tweak something first

**Push once, at the end, only after explicit approval.**

## Step 3 — Cleanup & Self-Improvement
- Stop any local preview server.
- Release finished workers and remove merged worktrees and branches.
- Run `/wiki-capture --quick` to stage reusable lessons into the configured Obsidian vault (skip if no wiki is configured).
- If the owner caught any repeatable craft or process gap during this build, add or sharpen one general line in `references/design-craft.md` or the relevant stage file so future builds improve automatically.
