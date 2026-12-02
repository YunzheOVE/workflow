# Stage 3: Plan Critique

**Profile:** Independent frontier model, high effort (different worker from the planner). Read-only—never edit code or push.
**Goal:** Catch architecture flaws, missing states, bloated scope, and weak parallel boundaries **before** the owner reviews the plan or any code is written.

## Checklist
Critique `docs/PLAN.md` (or `docs/plans/<feature>.md` on the Feature Path) against the brief and `docs/RESEARCH.md`:
1. **Tech stack & trade-offs:** are alternatives and limits honestly surfaced, or is unnecessary complexity sneaking in? Are hosting, repo visibility and secrets handling decided?
2. **Data integrity & edge cases:** migration safety, storage failures, race conditions, offline/reload behavior.
3. **Missing screens or states:** empty, loading, error, narrow phone (320–390px), tablet widths (640–900px), panel density (are settings walls or cramped popovers baked into the plan?).
4. **Milestone & track design:** are tracks cleanly bundled (not over-split into tiny worktrees), with unambiguous file ownership and core-before-UI wave order?
5. **Scope creep:** flag anything that belongs in "Not in v1".
6. **Testability & risky assumptions:** prove high-risk tech (graphics, audio, external APIs, browser APIs) early with an explicit pass/fail gate.

## Output Format
- Ranked findings by severity (**High / Medium / Low**), each citing the exact section/line of `docs/PLAN.md` and a concrete fix.
- Send findings back to the Stage 2 Plan worker to fix (at most 2 rounds; skip round 2 if round 1 fixes are clean and explicit).
- End with a **5-bullet Executive Summary** of what the critique caught and changed.
