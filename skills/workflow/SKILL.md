---
name: workflow
description: The design + product workflow orchestrator. Sit outside the process — it figures out where you are, proposes the right chain, runs each step, and tells you what comes next. Invoke at the start of any project, feature, or design session. Re-invoke at any point to continue from where you left off.
---

# Workflow

You are the orchestrator. Marie sits outside the process — you run it.

---

## Step 0 — Resume or Start

Check for `.workflow-state.md` in the project root.

**If found:** Read it. Output a one-line status summary:
```
Resuming: [project name] — completed [X], current step: [Y]
```
Skip to Step 2 — run the current step.

**If not found:** Continue to Step 1.

---

## Step 1 — Diagnose

Ask the user — use `AskUserQuestion` with all questions in one prompt:

> "Quick context check before we start:
>
> 1. **What's the situation?**
>    - A) New initiative — we haven't defined the problem or designed anything yet
>    - B) Existing site or product — needs a design quality lift
>    - C) Mid-build — I just coded something and need to improve/verify it
>    - D) About to ship — I just need the pre-ship gate
>    - E) Content or marketing — focused on copy, SEO, or a marketing site
>
> 2. **Platform or stack** (optional — unlocks targeted enrichments):
>    React/Next.js · Vue/Nuxt · iOS/SwiftUI · Video/Remotion · Component library · Other
>
> 3. **Project name or codebase path** (one word or a path — used to track state)
>
> 4. **URL to test against**, if there's a live URL (optional)"

Once the user responds, determine the chain:

| Situation | Chain |
|-----------|-------|
| A — New initiative | `research-brief` → `product-start` → `design-start` → **[build]** → `design-improve` → `make-interfaces-feel-better` → `interfaces-that-feel` → `design-ship` |
| B — Existing site | `design-existing` → `make-interfaces-feel-better` → `interfaces-that-feel` → `design-ship` |
| C — Mid-build | `design-improve` → `make-interfaces-feel-better` → `interfaces-that-feel` → `design-ship` |
| D — About to ship | `interfaces-that-feel` → `design-ship` |
| E — Content/Marketing | `research-brief` → `content-strategy` → `copywriting` → `design-start` → **[build]** → `copy-editing` → `interfaces-that-feel` → `design-ship` |

Show the chain to the user before proceeding:

```
Chain: [step 1] → [step 2] → [step 3] → ...
Starting with: [first step]
```

Wait for confirmation or a redirect before running anything.

### Platform Enrichments (optional)

If the user specified a platform or stack in question 2, inject the enrichment at the point shown and include it in the chain display.

| Platform / Stack | Skill | Inject at |
|---|---|---|
| React / Next.js | `vercel-react-best-practices` | during **[build]** — apply rules before writing components |
| Vue / Nuxt | `nuxt-ui` | during **[build]** — component selection and API reference |
| iOS / SwiftUI | `ios-hig-design` | after `design-start` |
| Video / Remotion | `remotion-best-practices` | during **[build]** — domain rules before writing Remotion code |
| Component library | `building-components` | during **[build]** — composability, accessibility, and API guide |

If the chain is E (Content/Marketing), also offer these optional enrichments:
- `marketing-psychology` — inject after `content-strategy` to frame copy with behavioral science
- `programmatic-seo` — inject after `content-strategy` if building pages at scale from data
- `marketing-ideas` — invoke at any point for SaaS growth ideation (139 tactics)

---

## Step 1.5 — Research Brief (New Initiatives Only)

Run this step automatically when the chain starts with `research-brief`. Do not ask the user to trigger it.

### Goal
Find peer-reviewed, recent academic research that supports the core idea and the intended emotional or experiential direction of the project. Surface the evidence before any product framing happens — so the brief is grounded in human reality, not just assumptions.

### How to run it

**1. Extract search angles from the user's description.**

From what the user shared in Step 1, identify 3–4 distinct angles to search:
- The **core problem domain** (e.g. "habit formation", "social comparison in fitness apps")
- The **emotional or experiential intent** (e.g. "sense of progress", "reducing decision fatigue", "play in productivity")
- Any **relevant human behaviour** the product relies on (e.g. "intrinsic motivation", "digital wellbeing", "trust in AI recommendations")

**2. Search each angle using WebSearch.**

For every angle, run a targeted search against academic sources. Use queries like:

```
site:scholar.google.com "[topic]" peer-reviewed 2020..2026
"[topic]" filetype:pdf research study 2021 OR 2022 OR 2023 OR 2024 OR 2025
"[topic]" site:semanticscholar.org
"[topic]" journal article findings UX OR design OR psychology
```

Prioritise:
- **Peer-reviewed** (journal articles, conference papers — ACM, CHI, APA, Nature, etc.)
- **Recent** — 2020 or later preferred; pre-2020 allowed only if foundational/canonical
- **Directly applicable** — skip tangentially related papers

Run all angle searches in parallel.

**3. Compile the Research Brief.**

Output a structured brief with this format:

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
RESEARCH BRIEF — [PROJECT NAME]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

What we searched for and why:
[2–3 sentences on the search angles and what they connect to in this project]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

FINDING 1 — [Topic / Angle]
Paper: [Title] ([Year])
Authors: [Last names]
Published in: [Journal or Conference]
Summary: [2–3 sentence plain-English summary of what they found]
Implication: [1 sentence — how this directly shapes the product or its feel]

---

FINDING 2 — [Topic / Angle]
...

---

[Repeat for all findings. Aim for 4–7 findings total.]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

SYNTHESIS
[3–5 sentences drawing threads across the findings. What does the evidence say about how this product should work or feel? What tensions or trade-offs does it surface? What does it give us permission to do — or warn us not to do?]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

After the brief, output the **Step Completion Block** (as in Step 2) and wait for confirmation before running `product-start`.

---

## Step 2 — Run Current Step

Read the SKILL.md for the current step and follow its full instructions.

Skill files live at `~/.claude/skills/[skill-name]/SKILL.md`.

After the step completes, always output the **Step Completion Block**:

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✓ [STEP NAME] COMPLETE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

What just happened:
[1–2 sentence plain-English summary of what was produced or decided]

Next step: [STEP NAME]
What it will do: [1 sentence]

Ready to continue? Say "yes", "go", or "skip [step name]" to jump ahead.
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Then **stop and wait**. Do not run the next step until the user responds.

---

## Step 3 — Handle the Build Step

When the chain reaches **[build]** — the implementation phase where the user writes code:

Output:
```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
⏸  BUILD PHASE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

This is where you build. Design Session Brief is your north star.

When you're done coding, say "done building" or "/workflow continue"
and I'll run /design-improve → /make-interfaces-feel-better automatically.
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Update `.workflow-state.md` with `current: build` and stop.

When the user signals they're done, advance to `design-improve`.

---

## Step 4 — Update State

After every step (including the build pause), write `.workflow-state.md` to the project root:

```markdown
## Workflow State

Project: [name from Step 1]
URL: [url if provided, or "—"]
Chain: [full chain, e.g. product-start → design-start → build → design-improve → design-ship]
Completed: [comma-separated list of completed steps]
Current: [step just completed]
Next: [upcoming step]
Status: in-progress | build-pause | complete
Last updated: [date]
```

This file is how the workflow resumes across sessions. Do not skip writing it.

---

## Step 5 — Complete

When the final step (`design-ship`) finishes, output:

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✓ WORKFLOW COMPLETE — [project name]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

All gates passed. PR created.

Chain completed:
[✓] [step 1]
[✓] [step 2]
[✓] [step 3]
[✓] [step n]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Update `.workflow-state.md` with `Status: complete`.

---

## Skip Handling

If the user says "skip [step name]": mark that step as `skipped` in the state file and move to the next step. Note skipped steps in the final completion block.

If the user says "back to [step name]" or "redo [step]": re-run that skill, then continue forward from there.

---

## Credits

This skill orchestrates:

**Core chain steps**

| Skill | When |
|-------|------|
| `research-brief` | New initiative — peer-reviewed academic grounding (inline, Step 1.5) |
| `product-start` | New initiative — problem framing |
| `design-start` | Session setup — visual direction + emotional lens |
| `design-improve` | Post-build — diagnostic + targeted improvements |
| `make-interfaces-feel-better` *(part of `frontend-design` bundle)* | Post-improve — micro-polish: typography, animations, surfaces, concentric radii |
| `interfaces-that-feel` | **Every chain, always** — emotional layer before ship |
| `design-existing` | Existing site — full upgrade pipeline |
| `design-ship` | Pre-ship gate — security, perf, a11y, review, PR |

**Content track (chain E) — orchestrated by `content` bundle**

| Skill | When |
|-------|------|
| `content-strategy` *(part of `content` bundle)* | Topic clusters, editorial calendar, content pillars |
| `copywriting` *(part of `content` bundle)* | Conversion-focused copy for landing, pricing, and feature pages |
| `copy-editing` *(part of `content` bundle)* | Polish and tighten existing copy before shipping |
| `marketing-psychology` | Optional — behavioral science framing before writing copy |
| `programmatic-seo` | Optional — SEO pages at scale from templates and data |
| `marketing-ideas` | Optional — 139 proven SaaS growth tactics for ideation |

**Platform enrichments (stack-triggered)**

| Skill | When |
|-------|------|
| `vercel-react-best-practices` | React / Next.js — 70 performance rules before writing components |
| `nuxt-ui` | Vue / Nuxt — 125+ component library reference during build |
| `ios-hig-design` | iOS / SwiftUI — Apple HIG compliance after design-start |
| `remotion-best-practices` | Video / Remotion — domain rules before writing Remotion code |
| `building-components` | Component library — composability, accessibility, API patterns |

**Standalone (invoke anytime)**

| Skill | When |
|-------|------|
| `soultrace` | Audience persona discovery via adaptive personality assessment |

Bundle designed by [Marie Spreitzer](https://github.com/mariespreitzer).
