---
name: design-start
description: Run at the beginning of any design session — before touching any UI, when asked to design X, start a new design project, set up visual direction, or begin any UX/product work. Establishes research context, project design DNA, product framing, visual direction, platform constraints, emotional lens, and delight targets. Always run this before delight-first-design, interfaces-that-feel, frontend-design, or any visual implementation.
---

# Design Start

Sets up everything needed before any design work begins. Run once per session.

---

## Step 0 — Research Context

Before establishing visual direction, ground the session in real-world context.

Use web search or `~/.claude/skills/research-scout/SKILL.md` to gather:

1. **Competitive landscape** — 3–5 comparable products or interfaces in this space. Note what they do well and where they fall flat.
2. **Reference patterns** — Any design trends, interactions, or visual languages gaining traction in this category right now.
3. **Audience signals** — Any available data on how target users behave, what tools they use daily, what frustrates them.

Summarize findings in 5–8 bullet points. These inform every decision that follows. If this is a repeat session on a known project, look only for what's changed since last time.

---

## Step 1 — Restore or Establish Project Design DNA

Check for `.impeccable.md` in the project root:

- **If found:** Read it. Summarize the key constraints (brand personality, aesthetic direction, banned patterns) at the top of your response.
- **If not found:** Read `~/.claude/skills/teach-impeccable/SKILL.md` and follow its full instructions — ask the 3 questions, gather context, save `.impeccable.md` before continuing.

---

## Step 2 — Product & Business Context

Run this step for any product, feature, or UX decision. Skip only for isolated component or visual explorations with no product dimension.

Read `~/.claude/skills/business-design/SKILL.md` and apply:
- **Three WHATs** — what's being sold, the unit of sale, and the implied incentive
- **Profit Tree** — which lever does this design work move (more customers, more spend, lower costs)?
- **User job-to-be-done** — what is the user trying to accomplish, and what is currently getting in the way?
- **Success metric** — what does a 30-day win look like for this work?

---

## Step 3 — Visual Direction Interview

Ask the user these questions to establish visual direction. Use `AskUserQuestion` with all questions in one prompt so they can answer in one pass:

> "Before we set visual direction, a few quick questions:
> 1. **What are we designing?** (type — app / website / poster / component — and one sentence on what it does)
> 2. **Mood in 3–5 words** — what should it feel like?
> 3. **Color direction** — warm / cool / neutral? Bold or muted? Any specific hues or hex values?
> 4. **Typography feel** — serif or sans? Editorial/expressive or clean/functional? Heavy or light?
> 5. **Layout** — airy and spacious, or dense and packed? Strict grid or organic?
> 6. **References** — any brands, apps, sites, films, physical objects, or eras that feel right?
> 7. **Hard avoids** — what style would completely miss the mark?"

Once the user responds, synthesize their answers into a Visual Direction Brief:

```
## Visual Direction Brief — [date]

### Mood
[3–5 words from the user's response]

### Color Palette
- Primary: [hex + description]
- Secondary: [hex + description]
- Accent: [hex + description]
- Neutral: [hex + description]
- Background: [hex + description]

### Typography
- Heading feel: [from user's response]
- Body feel: [inferred from heading direction]
- Scale: [inferred from layout philosophy]

### Layout
[2–3 sentences derived from user's layout + mood answers]

### References
[List what user named; note the design qualities they imply]

### What to avoid
[Directly from user's hard avoids + anything implied by their references]
```

This brief governs every color, type, and layout decision in this session.

---

## Step 4 — Platform Context

Apply platform-specific constraints before designing anything:

- **Apple platforms (iOS / macOS / watchOS / visionOS):** Read `~/.claude/skills/apple-hig/SKILL.md` and note which HIG guidelines apply. Flag any patterns in the Visual Direction Brief that conflict with HIG.
- **Web (Vercel / Next.js stack):** Note that `web-design-guidelines` and `web-interface-guidelines` will govern the ship gate.
- **Enterprise / SaaS / agency-quality web:** Read `~/.claude/skills/high-end-visual-design/SKILL.md` for taste calibration — note the banned defaults and premium signals relevant to this category.
- **Any platform with meaningful motion:** Note `~/.claude/skills/emil-design-eng/SKILL.md` as the animation craft reference for the session. Flag it here so it's available during implementation.

---

## Step 5 — Emotional Lens

Read `~/.claude/skills/interfaces-that-feel/SKILL.md` for the full framework. Then answer these 3 questions for the specific work ahead:

1. **Does it have a voice?** What is the specific tone — who wrote this, and what do they sound like?
2. **Is the emotion earned?** Which moments deserve acknowledgment? Which ones just need to work?
3. **Does it know when to step back?** Where will restraint create more impact than expression?

---

## Step 6 — Delight Targets

Using the emotional lens from Step 5, answer these 4 questions for the specific work ahead:

1. Where is the moment of surprise?
2. Where is the earned satisfaction?
3. Where is the personality?
4. What's currently forgettable that we're going to fix?

---

## Output: Design Session Brief

Produce one **Design Session Brief** before starting any implementation:

```
## Design Session Brief — [date]

### Research Context
[5–8 bullets: competitors, patterns, audience signals]

### Project Design DNA
[Key constraints from .impeccable.md]

### Product Context
Implied incentive: [the metric that drives revenue]
Profit lever: [which branch of the tree this touches]
User job: [what user is trying to do and what blocks them]
Success in 30 days: [concrete outcome]

### Visual Direction
Mood: [3–5 words]
Primary: [hex] — [description]
Secondary: [hex] — [description]
Accent: [hex] — [description]
Neutral: [hex] — [description]
Background: [hex] — [description]
Typography: [heading feel] / [body feel]
Layout: [1–2 sentences on grid, density, whitespace]
Avoid: [3–5 explicit things not present in the inspiration]

### Platform Notes
[HIG constraints / taste calibration flags / motion reference]

### Emotional Lens
Voice: [who sounds like this]
Earned moments: [what gets acknowledged vs. what just works]
Restraint zones: [where to hold back]

### Delight Targets
Surprise: [the unexpected moment we're designing for]
Satisfaction: [the feedback loop that makes completion feel good]
Personality: [the layer that makes it feel human]
Eliminating: [what's currently generic that we're replacing]
```

This brief is the north star for the session. Do not start implementing until it is complete.

---

## Credits

This skill orchestrates:

| Skill | Author | Source |
|-------|--------|--------|
| `research-scout` | Marie Spreitzer | — |
| `teach-impeccable` | Paul Bakaus | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) |
| `business-design` | Marie Spreitzer | — |
| `apple-hig` | Marie Spreitzer | — |
| `high-end-visual-design` | leonxlnx | [leonxlnx/taste-skill](https://github.com/leonxlnx/taste-skill) |
| `interfaces-that-feel` | Marie Spreitzer | — |
| `emil-design-eng` | Unknown | — |

Bundle designed by [Marie Spreitzer](https://github.com/mariespreitzer).
