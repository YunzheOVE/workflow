# Stage 5: Final Check

**Profile:** Independent frontier reviewer, medium effort (never the worker that wrote the code). Read-only—do **not** edit code or push.
**Frequency:** Once at the end after all tracks are merged (no per-milestone review checks).

## Verification Steps
1. **Code & logic review (`/ponytail-review`):** check correctness, data loss / migration safety, dead code, security, and scope alignment. Keep multi-tab edge checks lean for single-user apps (flag only if data could be lost).
2. **Automated checks:** run typecheck, lint, unit tests, and production build.
3. **Headless browser click-through (desktop 1440×900, tablet 640–900px, phone 390×844 + 320px):**
   - Serve production build on **port 3000** (when free) and run Playwright acceptance scripts + exploratory `playwright-cli` checks **strictly headless** (never `--headed`—never pop up a desktop browser window). Stop the server when finished.
   - **Exploratory Mode × Interaction Matrix (mandatory):** do not only run coder-written happy-path scripts. Act like a real user clicking every interactive control and scene object across **every app mode** (e.g., idle, running, paused, break/secondary states), verifying a real **visual/pixel delta** in each mode (not just `localStorage` or DOM flags).
   - Run `web-design-guidelines` + accessibility/contrast/keyboard focus checks (`axe`).
4. **Mandatory Visual & Craft Audit (Do NOT rely only on script PASS/FAIL):**
   - **Real visual & alignment inspection:** capture screenshots of every primary screen and open panel/sheet and run `/impeccable critique` (`critique-rubric.md` + `impeccable detect` / `playwright-cli snapshot --boxes`) to catch misaligned rows, excessive spacing, raw native `<select>`/inputs, cramped layouts, or visual regressions.
   - **Initial-state & all-mode click feedback:** verify every interactive element produces an unmistakable **visible change on first load (`p = 0`) AND across all modes**, not only a storage flag or late-state change.
   - **Motion & exit transitions (`emil-design-eng` + `/impeccable animate`):** verify press feedback (`scale(0.97)`), custom `ease-out` curves, fast exit transitions (full off-screen slide + opacity fade ≤200 ms, no hanging opaque boxes), and zero Tailwind/CSS transition property mismatches.
   - **Panel density & ergonomics:** inspect rendered screenshots of every panel—flag cluttered walls of controls (>5 controls stacked without tabs) or cramped popovers hiding primary lists.
   - **Scrollbar chrome:** verify no native Windows gray scrollbars or `[scrollbar-gutter:stable]` gutters appear on styled sheets.

## Verdict & Fix Loop
- Return a **5-bullet Executive Summary** + verdict (**PASS — ready for preview/ship** or **HOLD** with ranked High/Medium/Low findings and `file:line` evidence).
- Route fixes back to the appropriate coder (UI track vs core track). At most 2 fix rounds; if blockers remain after round 2, escalate to the owner.
