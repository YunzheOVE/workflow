# Stage 2: Plan

**Profile:** Frontier model, high effort. Fresh worker reading only the brief + `docs/RESEARCH.md` + `references/design-craft.md`.
**Goal:** Give the owner full visibility and control over the **tech stack, architecture, hosting, scope, visual style, and every screen/panel layout** before a single line of code is written.

On the **Feature Path**, write `docs/plans/<feature>.md` instead, covering only what the feature adds or changes; skip Step 1 unless the feature needs a new dependency or service. Lead the feature plan with a short plain-English **"How It Works"** flow (3–6 steps: user trigger -> logic/state -> UI or storage, plus how it hooks into the existing app—no jargon) so the owner can picture the design before any code is written.

## Step 1 — Clarify Stack, Hosting & Trade-offs Before Locking (Mandatory)
If the tech stack isn't already locked by the owner, present **2–3 realistic stack options with honest trade-offs** (framework, styling, state/storage or database, auth, cost, complexity, maintenance) and ask the owner to confirm their pick before finalizing the plan. Always ask, each with a recommendation:
- **Hosting:** where it deploys (e.g. Vercel, Netlify, Cloudflare Pages, GitHub Pages, none/local-only).
- **Repo visibility:** public or private GitHub repo (public means every commit, including history, is world-readable).

## Step 2 — Deliverable: `docs/PLAN.md`
Lead `docs/PLAN.md` with a **concise "How It Works" Architecture & Stack Summary** (skimmable in 60 seconds):
- **Stack & Why:** 5-row table (Framework, Styling/UI, State/Logic, Persistence/Backend, Hosting/External APIs) + key trade-offs accepted. State the hosting target and repo visibility.
- **Data Flow:** concise 5–8 line ASCII diagram showing how data moves from UI -> stores/services -> storage/API.
- **Folder Map:** 1 line per top-level `src/` folder so the owner always knows where everything lives.
- **Scope Cut ("Not in v1"):** explicit list of features intentionally deferred so v1 ships lean and sharp. Build only the abstractions v1 actually uses (do not scaffold multi-tenant or multi-room registries for a single v1 screen).

Then include:
- **Every Screen & State:** idle, active, empty, loading, error, and open panels—desktop and phone.
- **Data Model & Shared Contracts:** exact types/schemas and file ownership boundaries.
- **Secrets & Config:** every env var or key the app needs, where it lives (`.env.local`, host settings), and which are safe to expose to the browser.
- **Milestones & Cohesive Tracks:** fewer, well-grouped tracks (bundle related UI panels onto one UI worker and related core/backend logic onto one core worker sequentially; parallelize only substantial independent tracks, max 3–4 concurrent workers per wave). Note which track is UI vs core/backend, which core wave merges before dependent UI waves, acceptance checks per track, unit test targets, and each parallel track's **dev server port** (3001, 3002, …; 3000 stays the owner's preview).

## Step 3 — Visual Gate Pack (Both Style AND Screen Layouts)
Before coding starts, produce **both** (static visuals shown inline as screenshots or Artifacts—no slow clickable flow prototypes):
1. **3 static visual style samples** (color palette, typography, mood).
2. **Static layout previews of every main screen and panel** (landing screen, settings panel, primary lists/drawers, secondary sheets) so the owner approves layout, hierarchy, and panel density up front.

## Step 4 — Handoff
Hand `docs/PLAN.md` to Stage 3 (Independent Critique) first. Fix critique findings before presenting the **short Executive Summary + concise Stack Summary + Visual Gate Pack** to the owner for approval.
