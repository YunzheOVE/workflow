# Stage 5: Final Check

**Profile:** Independent frontier reviewer, medium effort (never the worker that wrote the code). Read-only—do **not** edit code or push.
**Frequency:** Once at the end after all tracks are merged (no per-milestone review checks).

## Verification Steps
1. **Code & logic review (`ponytail-review` skill):** check correctness, data loss / migration safety, dead code, and scope alignment. Keep multi-tab edge checks lean for single-user apps (flag only if data could be lost).
2. **Security, secrets & repo cleanliness:**
   - No env files tracked: verify `git ls-files` contains no tracked `.env*` files other than `.env.example`, and `.gitignore` covers `.env*`, QA screenshots (`docs/screenshots/`), and browser tool folders (e.g. `.playwright-cli/`).
   - No keys in code or history: run `gitleaks git --redact` (or `gitleaks detect --redact` on older versions) if installed; otherwise search `git log -p` for key-shaped strings (`sk-`, `AKIA`, `ghp_`, `-----BEGIN … PRIVATE KEY`).
   - Only intentionally public values use the browser-exposed prefix (`NEXT_PUBLIC_`, `VITE_`, …).
   - `npm audit --omit=dev --audit-level=high` (or the project's package manager equivalent): no unaddressed high/critical issues.
   - **No repo bloat:** flag tracked QA screenshot dumps, throwaway milestone/sample/spike folders (`docs/status/`, `docs/samples/`, rejected `art/`), unused scaffolding, or unexpected tracked binaries (`>1 MB`).
   - Any secret found is a **HOLD**: tell the owner to rotate it, since removing it from git does not un-leak it.
3. **Automated checks:** run typecheck, lint, unit tests, and production build.
4. **Browser click-through (desktop 1440×900, tablet 640–900px, phone 390×844 + 320px):**
   - Serve the production build on **port 3000** (when free). Run scripted Playwright acceptance checks **strictly headless** (never `--headed`—never pop up a desktop browser window). Inside Orca, do the exploratory click-through below in a **visible Orca browser tab** so the owner can watch. Stop the server when finished.
   - **Exploratory Mode × Interaction Matrix (mandatory):** do not only run coder-written happy-path scripts. Act like a real user clicking every interactive control and scene object across **every app mode** (e.g., idle, running, paused, break/secondary states), verifying a real **visual/pixel delta** in each mode (not just `localStorage` or DOM flags).
   - Run the "Reviewing UI" skills and the **axe check** from `references/design-craft.md`.
5. **Visual & Craft Audit (do NOT rely only on script PASS/FAIL):** capture screenshots of every primary screen and open panel/sheet and review them through the `design-taste` lens and the **Owner's Recurring Preferences** in `references/design-craft.md`. Report what actually looks or feels off (alignment, density, raw OS chrome, transitions, click feedback across modes, layout stability, phone widths), not a pass/fail tick per item.

## Verdict & Fix Loop
- Return a **short Executive Summary** + verdict (**PASS — ready for preview/ship** or **HOLD** with ranked High/Medium/Low findings and `file:line` evidence).
- Route fixes back to the appropriate coder (UI track vs core track). At most 2 fix rounds; if blockers remain after round 2, escalate to the owner.
