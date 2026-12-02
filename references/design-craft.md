# Design Craft & UI Verification Floor

Applies to **any** UI planning, implementation, or review across all projects.

## Mandatory Skills (Call Explicitly — Never Skip)
- **Designing / building / refining UI:** load and follow `/impeccable` (`context`, `craft-floor.md`, `critique` + `impeccable detect`, `audit`, `polish`; `live` for interactive browser variant picking when requested).
- **Motion, drawers, popovers, press/hover states:** load and follow `emil-design-eng` + `/impeccable animate`.
- **Browser driving & layout verification:** `playwright-cli` (strictly headless: exploratory click-through across all modes, screenshots, and `snapshot --boxes` alignment checks) paired with `/impeccable critique` + `web-design-guidelines`.
- **Component primitives:** use the project's `shadcn` skill where installed; use `vercel-react-best-practices` for React/Next performance.

## General Craft Habits
- **Visual warmth & cohesion:** one clear, intentional aesthetic per project (never generic boilerplate or mixed styles). Glass surfaces over scenes use a light veil + subtle blur + crisp top highlight and soft text shadow; never stack blurs.
- **Calm density (no walls of controls):** split any settings or control panel with more than ~5 controls into clean tabs or sections so each view fits comfortably without scrolling.
- **Dedicated space for primary lists:** queues, tasks, collections, or histories get their own spacious panel or view—never cram a full user list into a tiny popover.
- **Zero raw OS chrome:** never use `[scrollbar-gutter:stable]` on styled side sheets, leave unstyled native Windows scrollbars showing, or drop raw native `<select>` dropdowns onto custom-styled panels.
- **Snappy, fluid transitions:** sheets, drawers, and modals must animate smoothly out of view (full off-screen slide + opacity fade, ~150–200 ms ease-out), never hanging visibly opaque while waiting to unmount.
- **Immediate visible feedback in every mode:** every clickable control or interactive scene object must produce an unmistakable visible reaction on click from **initial load (`p = 0`) AND across every app mode** (idle, running, paused, break), not only in `localStorage` or one happy-path state.
- **Things stay put:** buttons, tabs, and headers never jump when state or content changes; pop-ups float over layouts without shifting them.
- **Phone layout from the start:** verify both desktop (1440×900) and phone (390×844, plus 320px narrow check and tablet 640–900px header clearance).

## Previews & Browser Checks
- **Never pop up external desktop browser windows:** always run Playwright / `playwright-cli` scripts **headless** (never `--headed`).
- **Live previews:** when the owner wants to inspect or watch live, serve on **port 3000** whenever free; inside Orca, open it in Orca's embedded browser (`orca tab create`, `orca snapshot`, `orca click`), otherwise tell the owner `http://localhost:3000/` is ready.
- **Design options before coding:** show static visuals inline as screenshots (or Artifacts)—never ask the owner to spin up a localhost page just to look at a mockup.

## Keep This Learning
When the owner corrects a general UI habit that could have prevented a mistake, add or sharpen one concise general rule here so every future agent inherits it.
