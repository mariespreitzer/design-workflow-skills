---
name: content
description: Full content creation pipeline — strategy, writing, and editing. Use when planning what content to create, writing marketing copy for any page, or polishing existing copy. Orchestrates content-strategy, copywriting, and copy-editing. Always ends with an interfaces-that-feel pass on copy voice. Triggers on content strategy, what should I write, blog strategy, topic clusters, marketing copy, landing page copy, homepage copy, pricing page, feature page, edit this copy, polish this, refresh this content.
---

# Content

Full pipeline from strategy through polished copy. Diagnoses where you are and chains the right skills.

---

## Step 0 — Diagnose

Ask the user (one prompt):

> "Where are you in the content process?
>
> A) **Strategy** — I need to figure out what content to create (topics, pillars, editorial calendar)
> B) **Writing** — I need marketing copy for a page (homepage, landing, pricing, features, about)
> C) **Editing** — I have existing copy that needs polishing, tightening, or refreshing
> D) **Full pipeline** — start from strategy and take it all the way to polished, ship-ready copy"

Determine the chain:

| Situation | Chain |
|-----------|-------|
| A — Strategy | `content-strategy` → `interfaces-that-feel` (copy voice) |
| B — Writing | `copywriting` → `interfaces-that-feel` (copy voice) |
| C — Editing | `copy-editing` → `interfaces-that-feel` (copy voice) |
| D — Full pipeline | `content-strategy` → `copywriting` → `copy-editing` → `interfaces-that-feel` |

Show the chain and wait for confirmation before starting.

---

## Step 1 — Run the Chain

Read and follow the full SKILL.md for each step in sequence.

Skill files:
- `~/.claude/skills/content-strategy/SKILL.md`
- `~/.claude/skills/copywriting/SKILL.md`
- `~/.claude/skills/copy-editing/SKILL.md`

After each step, output a **Step Completion Block**:

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✓ [STEP NAME] COMPLETE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
What just happened: [1–2 sentences]
Next step: [STEP NAME] — [1 sentence on what it will do]
Say "go" to continue or "skip [step]" to jump ahead.
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Stop and wait after each block.

---

## Final Step — interfaces-that-feel (Copy Voice Pass)

**Always run last, on every chain.** Read and apply `~/.claude/skills/interfaces-that-feel/SKILL.md`.

Focus the pass on copy voice specifically:
- Does the copy know it's talking to a person, not a user?
- Is the voice warm, specific, and earned — not generic filler?
- Does it carry the right emotional register for where the reader is in their journey?
- Do microcopy moments (errors, empty states, confirmation messages, CTAs) feel human?
- Is there a moment of unexpected warmth or delight anywhere in the copy?

Apply the Inside-Out Brief to any passage that reads flat. Adjust register. Tighten voice. Do not just rephrase — make it feel like it was written by someone who cared.
