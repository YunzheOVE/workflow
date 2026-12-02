# Stage 1: Research

**Profile:** Frontier model, high effort.
**Goal:** Deep, evidence-backed product discovery before any architecture or UI is planned. Research dictates product direction—invest real depth here.

## Step 1 — Clarifying Questions First (Mandatory)
Before researching, check if the owner's request leaves any key direction open. If so, stop and ask concise clarifying questions (each with a recommended option):
- **Who is it for?** (mainly the owner, specific niche, or public users)
- **Core job-to-be-done / main goal** (what makes it genuinely useful day-to-day?)
- **Platform & constraints** (web desktop/mobile, local-only vs accounts/backend, solo vs social)
- **Vibe / tone** (calm utility, playful, editorial, etc.)

Wait for answers before running deep research.

## Step 2 — Deep Multi-Source Research
Investigate at least **5 real competing or adjacent products** and **real user sentiment** (not marketing copy):
- **X (Twitter):** search posts about similar products and **read the replies** to see what users genuinely praise, request, and complain about.
- **Reddit & TikTok:** search real user threads, workflows, workarounds, and why people churn or switch away.
- **Product Hunt / App Store / GitHub discussions:** capture recurring feature requests and paywall/UX frustrations.
- **Tools:** use built-in web search/fetch first; whenever X, Reddit, TikTok, YouTube, or other platforms are blocked or miss replies/bodies, invoke the **`agent-reach`** skill (`agent-reach` CLI) to pull actual posts and comments.

Every claim must have a real source link. Borrow patterns and insights—never names, artwork, or copy.

## Step 3 — Deliverable: `docs/RESEARCH.md`
Write `docs/RESEARCH.md` containing:
1. **Product Landscape:** 5+ competitors with links and what each actually nails or misses.
2. **What Users Love vs Hate:** concrete quotes/patterns from X replies, Reddit, TikTok, and reviews.
3. **Keep / Skip / Gap List:** table-stakes to keep, bloat/annoyances to skip, and the real unmet gap.
4. **2–3 Distinct Product Directions:** concrete, meaningfully different directions (each with core hook, complexity/backend need, and main risk) plus one clear recommendation.

## Step 4 — Handoff (Owner Gate: Direction)
Return a **5-bullet Executive Summary** naming the top insight, the 2–3 directions, and your recommendation so the owner picks the direction before Stage 2 (Plan) starts.
