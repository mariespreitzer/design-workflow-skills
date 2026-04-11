---
name: design-start
description: Run at the beginning of any design session — before touching any UI, when asked to design X, start a new design project, set up visual direction, or begin any UX/product work. Establishes project design DNA, visual direction, emotional lens, and delight targets in one setup sequence. Always run this before delight-first-design, interfaces-that-feel, frontend-design, or any visual implementation.
---

# Design Start

Sets up everything needed before any design work begins. Run once per session.

---

## Step 1 — Restore or Establish Project Design DNA

Check for `.impeccable.md` in the project root:

- **If found:** Read it. Summarize the key constraints (brand personality, aesthetic direction, banned patterns) at the top of your response.
- **If not found:** Read `~/.claude/skills/teach-impeccable/SKILL.md` and follow its full instructions — ask the 3 questions, gather context, save `.impeccable.md` before continuing.

---

## Step 2 — Visual Direction Brief

Read `~/.claude/skills/pinterest-visual-direction/SKILL.md` and follow its full instructions:
- Fetch pins from all 4 boards (ui-design, poster-design, mobile-ui, editorial-design)
- Analyze for color palette, typography mood, layout style, textures, what to avoid
- Output the Visual Direction Brief in the format specified by that skill

This brief governs every color, type, and layout decision in this session. Every subsequent design choice references it.

---

## Step 3 — Emotional Lens

Read `~/.claude/skills/interfaces-that-feel/SKILL.md` for the full framework. Then answer these 3 questions for the specific work ahead:

1. **Does it have a voice?** What is the specific tone — who wrote this, and what do they sound like?
2. **Is the emotion earned?** Which moments deserve acknowledgment? Which ones just need to work?
3. **Does it know when to step back?** Where will restraint create more impact than expression?

---

## Step 4 — Delight Targets

Read `~/.claude/skills/delight-first-design/SKILL.md` for the full framework. Then answer these 4 questions:

1. Where is the moment of surprise?
2. Where is the earned satisfaction?
3. Where is the personality?
4. What's currently forgettable that we're going to fix?

---

## Step 5 — Business Context (optional)

Only run this step if the work involves a product or feature decision that will need stakeholder alignment or business justification.

Read `~/.claude/skills/business-design/SKILL.md` and apply:
- **Three WHATs** — what's being sold, the unit of sale, and the implied incentive
- **Profit Tree** — which lever does this design work move (more customers, more spend, lower costs)?

---

## Output: Design Session Brief

Produce one **Design Session Brief** before starting any implementation:

```
## Design Session Brief — [date]

### Project Design DNA
[Key constraints from .impeccable.md]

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

### Emotional Lens
Voice: [who sounds like this]
Earned moments: [what gets acknowledged vs. what just works]
Restraint zones: [where to hold back]

### Delight Targets
Surprise: [the unexpected moment we're designing for]
Satisfaction: [the feedback loop that makes completion feel good]
Personality: [the layer that makes it feel human]
Eliminating: [what's currently generic that we're replacing]

### Business Context (if applicable)
Implied incentive: [the metric that drives revenue]
Profit lever: [which branch of the tree this touches]
```

This brief is the north star for the session. Do not start implementing until it is complete.

---

## Credits

This skill orchestrates:

| Skill | Author | Source |
|-------|--------|--------|
| `teach-impeccable` | Paul Bakaus | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) |
| `pinterest-visual-direction` | Marie Claire Dean | [Owl-Listener/designer-skills](https://github.com/Owl-Listener/designer-skills) |
| `interfaces-that-feel` | Marie Claire Dean | [Owl-Listener/designer-skills](https://github.com/Owl-Listener/designer-skills) |
| `delight-first-design` | Marie Claire Dean | [Owl-Listener/designer-skills](https://github.com/Owl-Listener/designer-skills) |
| `business-design` | Marie Claire Dean | [Owl-Listener/designer-skills](https://github.com/Owl-Listener/designer-skills) |

Bundle designed by [Marie Spreitzer](https://github.com/mariespreitzer).
