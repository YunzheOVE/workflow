# Stage 4: Code

**Profile (frontier models, medium effort):**
- **Frontend / UI / design track**
- **Backend / core logic / storage / migrations / tests track**
- **Writing track (README, docs wording, UX copy)**

## Execution Rules
1. **Read before writing:** read `docs/PLAN.md` (or `docs/plans/<feature>.md`), `references/design-craft.md`, and any framework bundled docs (e.g. `node_modules/next/dist/docs/`).
2. **Cohesive tracks & clean waves:**
   - Bundle related features onto one worker sequentially (e.g. one UI worker builds multiple panels/layout rather than 1 worker per panel).
   - Parallelize only substantial, genuinely independent tracks (max 3–4 concurrent workers per wave), each in its own top-level worktree/branch with explicit non-overlapping file ownership.
   - Merge backend/core wave before starting dependent UI waves.
3. **UI skills (every frontend worker):** apply the "While building UI" and "Before finishing any UI work" skills from `references/design-craft.md`.
4. **Verify before reporting (no per-milestone review check):**
   - Write small, focused unit tests for real business logic, state machines, and migrations.
   - Run typecheck, lint, unit tests, and production build.
   - Run scripted Playwright acceptance checks **strictly headless** (never `--headed`), checking alignment (`snapshot --boxes`). Do hands-on exploratory clicking and review screenshots in a **visible Orca browser tab** when running inside Orca, so the owner can watch (see `references/design-craft.md`). Assert **real visual/frame changes on click across every app mode** (not only `localStorage` flips or one happy-path mode).
   - **Ports:** a solo worker uses port 3000; parallel workers use their track's port from the plan (3001, 3002, …). Check it's free first and stop the server when done.
5. **Secrets & repo hygiene:** read keys from env vars only; add any new var to `.env.example` (names only, no values). Never commit `.env*` files (except `.env.example`) or paste keys into code, tests, or docs. Add `.gitignore` rules early for QA screenshot output (`docs/screenshots/`) and browser tool folders (`.playwright-cli/`); do not commit throwaway milestone logs (`docs/status/`) or spike harnesses (`docs/samples/`).
6. **Commit cleanly** with Conventional Commits. **Do NOT push.**
7. **Cleanup:** once a track branch is merged into the build branch, release the worker and remove its merged worktree and branch.
