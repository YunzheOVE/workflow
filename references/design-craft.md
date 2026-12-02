# Design Craft & UI Verification Floor

Applies to **any** UI planning, implementation, or review across all projects. This file is the **only** place the UI skill list lives; stage files point here.

## Mandatory Skills (Call Explicitly — Never Skip)
Skill names are plain names; call them the way your agent does (see Shared Rules in `SKILL.md`).
- **While building UI:** the `impeccable` skill (`context`, `craft-floor.md`, `animate`) and `emil-design-eng` (motion, drawers, popovers, press/hover states). Use the project's `shadcn` skill where installed and `vercel-react-best-practices` for React/Next performance.
- **Before finishing any UI work:** run `impeccable` critique (`impeccable detect` + screenshot review) and `impeccable` polish across desktop and phone screenshots. Never defer polish to "later".
- **While reviewing UI:** `impeccable` critique (`critique-rubric.md` + `impeccable detect`), `web-design-guidelines`, `emil-design-eng` + `impeccable` animate for motion, and the axe check below.
- **Browser driving & layout verification:** inside Orca, Orca's embedded browser (the `orca-cli` skill) for anything the owner may want to watch; `playwright-cli`, strictly headless, for scripted suites and `snapshot --boxes` alignment checks (see Previews & Browser Checks).
- **Optional:** `impeccable` live for interactive variant picking when the owner asks.

## General Craft Habits
- **Visual warmth & cohesion:** one clear, intentional aesthetic per project (never generic boilerplate or mixed styles). Glass surfaces over scenes use a light veil + subtle blur + crisp top highlight and soft text shadow; never stack blurs.
- **Calm density (no walls of controls):** split any settings or control panel with more than ~5 controls into clean tabs or sections so each view fits comfortably without scrolling.
- **Dedicated space for primary lists:** queues, tasks, collections, or histories get their own spacious panel or view—never cram a full user list into a tiny popover.
- **Zero raw OS chrome:** never use `[scrollbar-gutter:stable]` on styled side sheets, leave unstyled native OS scrollbars showing, or drop raw native `<select>` dropdowns onto custom-styled panels.
- **Snappy, fluid transitions:** sheets, drawers, and modals must animate smoothly out of view (full off-screen slide + opacity fade, ~150–200 ms ease-out), never hanging visibly opaque while waiting to unmount. Press feedback (`scale(0.97)`), custom `ease-out` curves, no transition-property mismatches.
- **Immediate visible feedback in every mode:** every clickable control or interactive scene object must produce an unmistakable visible reaction on click from **initial load (`p = 0`) AND across every app mode** (idle, running, paused, break), not only in `localStorage` or one happy-path state.
- **Things stay put:** buttons, tabs, and headers never jump when state or content changes; pop-ups float over layouts without shifting them.
- **Phone layout from the start:** verify both desktop (1440×900) and phone (390×844, plus 320px narrow check and tablet 640–900px header clearance).

## Accessibility Check (axe)
- Preferred: add `@axe-core/playwright` as a dev dependency and, in a headless Playwright test per primary screen and open panel, run `const results = await new AxeBuilder({ page }).analyze()`; fail on any `serious` or `critical` violation.
- Quick one-off: `npx @axe-core/cli http://localhost:<port>/ --exit` (runs headless Chrome).
- Also tab through every screen: visible focus ring on every control, logical order, Escape closes sheets, no keyboard traps.

## Previews & Browser Checks
- **Never pop up external desktop browser windows:** always run Playwright / `playwright-cli` scripts **headless** (never `--headed`).
- **Let the owner watch (inside Orca):** whenever a worker starts its dev server and does hands-on browser work (exploratory clicking, trying modes, screenshots for review), it does it in a visible **Orca browser tab** in its own worktree: `orca tab create --url http://localhost:<port>/`, then `orca snapshot` / `orca click` / `orca fill` / `orca screenshot`, and `orca set device --name "iPhone 12"` for phone checks. Say the tab is open and which port it uses, so the owner can open that worker and watch live. Scripted Playwright suites stay headless (fast and repeatable); they don't need a tab.
- **Outside Orca:** everything runs headless; share screenshots inline instead.
- **Ports:** solo workers and owner previews use port **3000**; parallel workers use their track's port from the plan (3001, 3002, …). Check the port is free first and stop the server when done.
- **Live previews:** when the owner wants to inspect or watch live, serve on **port 3000**; inside Orca, open it in Orca's embedded browser (`orca tab create`, `orca snapshot`, `orca click`), otherwise tell the owner `http://localhost:3000/` is ready.
- **Design options before coding:** show static visuals inline as screenshots (or Artifacts)—never ask the owner to spin up a localhost page just to look at a mockup.

## Keep This Learning
When the owner corrects a general UI habit that could have prevented a mistake, add or sharpen one concise general rule here so every future agent inherits it.
