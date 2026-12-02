# Stage 2: Plan

**Profile:** Frontier model, high effort. Fresh worker reading only the brief + `docs/RESEARCH.md` + `references/design-craft.md`.
**Goal:** Give the owner full visibility and control over the **tech stack, architecture, scope, visual style, and every screen/panel layout** before a single line of code is written.

## Step 1 — Clarify Stack & Trade-offs Before Locking (Mandatory)
If the tech stack isn't already locked by the owner, present **2–3 realistic stack options with honest trade-offs** (framework, styling, state/storage or database, auth/hosting, cost, complexity, maintenance) and ask the owner to confirm their pick before finalizing the plan.

## Step 2 — Deliverable: `docs/PLAN.md`
Lead `docs/PLAN.md` with a **1-Page "How It Works" Architecture & Stack Card** (skimmable in 60 seconds):
- **Stack & Why:** 5-row table (Framework, Styling/UI, State/Logic, Persistence/Backend, Hosting/External APIs) + key trade-offs accepted.
- **Data Flow:** concise 5–8 line ASCII diagram showing how data moves from UI -> stores/services -> storage/API.
- **Folder Map:** 1 line per top-level `src/` folder so the owner always knows where everything lives.
- **Scope Cut ("Not in v1"):** explicit list of features intentionally deferred so v1 ships lean and sharp.

Then include:
- **Every Screen & State:** idle, active, empty, loading, error, and open panels—desktop and phone.
- **Data Model & Shared Contracts:** exact types/schemas and file ownership boundaries.
- **Milestones & Cohesive Tracks:** fewer, well-grouped tracks (bundle related UI panels onto one UI worker and related core/backend logic onto one core worker sequentially; parallelize only substantial independent tracks, max 3–4 concurrent workers per wave). Note which track is UI vs core/backend, which core wave merges before dependent UI waves, acceptance checks per track, and unit test targets.

## Step 3 — Visual Gate Pack (Both Style AND Screen Layouts)
Before coding starts, produce **both** (static visuals shown inline as screenshots or Artifacts—no slow clickable flow prototypes):
1. **3 static visual style samples** (color palette, typography, mood).
2. **Static layout previews of every main screen and panel** (landing screen, settings panel, primary lists/drawers, secondary sheets) so the owner approves layout, hierarchy, and panel density up front.

## Step 4 — Handoff
Hand `docs/PLAN.md` to Stage 3 (Independent Critique) first. Fix critique findings before presenting the **5-bullet Executive Summary + 1-Page Stack Card + Visual Gate Pack** to the owner for approval.
