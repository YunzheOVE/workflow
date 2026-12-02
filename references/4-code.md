# Stage 4: Code

**Profile (frontier models, medium effort):**
- **Frontend / UI / design track**
- **Backend / core logic / storage / migrations / tests track**
- **Writing track (README, docs wording, UX copy)**

## Execution Rules
1. **Read before writing:** read `docs/PLAN.md`, `references/design-craft.md`, and any framework bundled docs (e.g. `node_modules/next/dist/docs/`).
2. **Cohesive tracks & clean waves:**
   - Bundle related features onto one worker sequentially (e.g. one UI worker builds multiple panels/layout rather than 1 worker per panel).
   - Parallelize only substantial, genuinely independent tracks (max 3–4 concurrent workers per wave), each in its own top-level worktree/branch with explicit non-overlapping file ownership.
   - Merge backend/core wave before starting dependent UI waves.
3. **Mandatory UI skills (every frontend worker):**
   - Explicitly load and apply `/impeccable` (`context`, `craft-floor.md`, `animate`) and `emil-design-eng` (motion, drawers, press/hover states) while implementing.
   - Before finishing the final UI track / switch-over, explicitly run `/impeccable critique` (`impeccable detect` + visual screenshot review) and `/impeccable polish` across desktop and phone screenshots. Never defer polish to "later".
4. **Verify before reporting (no per-milestone review check):**
   - Write small, focused unit tests for real business logic, state machines, and migrations.
   - Run typecheck, lint, unit tests, and production build.
   - Run `playwright-cli` / Playwright acceptance & exploratory checks **strictly headless** (never `--headed`), saving screenshots and checking alignment (`snapshot --boxes`). Assert **real visual/frame changes on click across every app mode** (not only `localStorage` flips or one happy-path mode).
   - Use **port 3000** when starting a local server (if free) and stop the server when done.
5. **Commit cleanly** with Conventional Commits. **Do NOT push.**
6. **Cleanup:** once a track branch is merged into the build branch, release the worker and remove its merged worktree and branch.
