# Stage 6: Ship

**Goal:** Leave the owner with a clear high-level map of the finished app, get explicit push/deploy approval, confirm the live site works, clean up workspaces, and capture lessons.

## Step 1 — Final High-Level Docs (medium effort, or lightweight pass)
- Refresh `README.md` in the owner's style, leading with the final **1-Page "How It Works" Architecture & Stack Card** (stack, data flow diagram, folder map, local run commands) so the owner can re-orient in 60 seconds months later.
- Refresh `DESIGN.md` and `PRODUCT.md` so they accurately match what shipped (no stale routes, dropped features, or old counts).

## Step 2 — Pre-Push Security Pass
Re-run the **Security & secrets** step from `references/5-check.md` on the final branch (it may have changed since the check). On a **public** repo, treat any hit as a blocker. Confirm the host has every env var listed in the plan's **Secrets & Config** section.

## Step 3 — Owner Preview & Push Gate (Mandatory)
- If the owner wants to test live first, start the production build on **port 3000**; if running inside Orca, open it in an Orca browser tab (`orca tab create --url http://localhost:3000/`), otherwise tell the owner `http://localhost:3000/` is ready.
- Note the current live deployment (URL or commit) as the **rollback point** before anything ships.
- Present a **5-bullet Executive Summary** (what shipped, verification results, target repo, its visibility & branch, host from the plan) and ask for explicit approval before pushing:
  - Merge to `main`, push, and deploy to the planned host (recommended)
  - Push feature branch first (preview deploy / PR)
  - Tweak something first

**Push once, at the end, only after explicit approval.** Never change a repo's visibility without asking.

## Step 4 — Post-Deploy Smoke Test
Once the deploy finishes, check the **live URL** headless:
- It returns 200, every primary screen renders, the core action works (e.g. start and pause the timer), and the console has no errors.
- Screenshot desktop and phone and show them inline.
- **If it fails:** tell the owner right away with the evidence and the rollback options, and roll back only on their OK:
  - Vercel: Instant Rollback in the dashboard, or `vercel rollback <previous-deployment-url>`.
  - Other hosts: redeploy the rollback point, or `git revert` the release commit and push (push needs approval).

## Step 5 — Cleanup & Self-Improvement
- Stop any local preview server.
- Release finished workers and remove merged worktrees and branches.
- Use the `wiki-capture` skill in quick mode to stage reusable lessons into the configured Obsidian vault (skip if no wiki is configured).
- If the owner caught any repeatable craft or process gap during this build, add or sharpen one general line in `references/design-craft.md` or the relevant stage file so future builds improve automatically.
