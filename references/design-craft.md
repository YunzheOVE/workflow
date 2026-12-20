# Design Craft & UI Verification Floor

Applies to **any** UI planning, implementation, or review across all projects. This file is the **only** place the UI skill list lives; stage files point here. The design judgment itself (why details matter, what good feels like) lives in the `design-taste` skill. Read it for any UI work. This file covers which tools help and how to verify.

## Skills That Help (use what the work calls for)
Skill names are plain names; call them the way your agent does (see Shared Rules in `SKILL.md`). Scale the effort to the change: a one-line tweak needs a look at the result, not a full critique.
- **Building UI:** `impeccable` (start with `context`; read `craft-floor.md` before UI edits; `animate` for motion) and `emil-design-eng` for motion and component feel (drawers, popovers, press and hover states). Use the project's `shadcn` skill where installed, and `vercel-react-best-practices` for React/Next performance.
- **Before calling UI work done:** look at desktop and phone screenshots with fresh eyes. For anything beyond a small tweak, run an `impeccable` critique and polish pass (`impeccable detect` + screenshot review). Polish is part of the work, not a later phase.
- **Reviewing UI:** `impeccable` critique (`critique-rubric.md` + `impeccable detect`), `web-design-guidelines`, `emil-design-eng` + `impeccable` animate for motion, and the axe check below.
- **Browser driving & layout verification:** inside Orca, Orca's embedded browser (the `orca-cli` skill) for anything the owner may want to watch; `playwright-cli`, strictly headless, for scripted suites and `snapshot --boxes` alignment checks (see Previews & Browser Checks).
- **Optional:** `impeccable` live for interactive variant picking when the owner asks.

## Owner's Recurring Preferences
Lessons from past corrections, each with the reason behind it. Treat them as strong defaults: break one only when the project clearly calls for it, and say so.
- **One intentional aesthetic per project.** Mixed or boilerplate styles read as unfinished. For glass over scenes, the owner likes a light veil, subtle blur, a crisp top highlight and soft text shadow. Stacked blurs turn muddy.
- **Calm density.** When a settings or control panel starts to feel like a wall (often past ~5 controls), group it into tabs or sections so each view fits without scrolling.
- **Primary lists get real room.** Queues, tasks, collections and histories deserve their own panel or view. A full list crammed into a popover feels like an afterthought.
- **No raw OS chrome on custom surfaces.** Unstyled native scrollbars and raw `<select>` dropdowns on styled panels break the illusion. Style them, or use a component that fits (and skip `[scrollbar-gutter:stable]` on styled side sheets).
- **Overlays leave cleanly.** Sheets, drawers and modals should feel instant and fully leave the screen: slide off and fade, typically around 150–200 ms with ease-out, never hanging half-visible while they unmount. Presses get subtle feedback, like a slight scale-down.
- **Every control visibly responds, in every state.** A click should produce a reaction the user can see, from first load and in every app mode (idle, running, paused, break), not only in one happy path or in `localStorage`.
- **Things stay put.** Buttons, tabs and headers don't jump when content or state changes. Pop-ups float over the layout instead of pushing it.
- **Design for phone from the start.** Check desktop (1440×900), phone (390×844 plus a 320px narrow check) and tablet (640–900px, where headers often collide).
- **Photos are not sprites.** `image-rendering: pixelated` is for pixel art only. Screenshots and photos use `image-rendering: auto` and display near their captured width, or the text becomes unreadable.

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
When the owner corrects something, put general taste lessons (why a detail matters) in the `design-taste` skill, and recurring project-workflow preferences or tooling habits here. Write each as intent + reason + one example, not an absolute rule.
