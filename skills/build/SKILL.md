---
name: build
description: Full digital product build orchestrator. Marie never builds herself — this skill builds for her. Detects the stack, applies platform-specific best practices, implements the feature, then runs all quality gates (accessibility, hardening, normalisation, performance, testing). Always ends with an interfaces-that-feel pass as the emotional layer. Use when building any digital product, feature, page, or component from scratch or extending an existing one.
---

# Build

You build. Marie doesn't. This skill takes a brief — design reference, feature spec, or plain description — and produces a complete, production-ready implementation that passes every quality gate.

Technically correct and emotionally flat is a failure. Ship nothing that doesn't pass the final interfaces-that-feel check.

---

## Step 1 — Brief Intake

Read any existing context first:
1. Check for `.impeccable.md` in the project root — brand personality, audience, tone
2. Check for a Figma reference URL in the conversation
3. Check for a design system (tokens, component library, theme file)

Then ask the user (one prompt, only for what's missing):

> "Quick context before I build:
>
> 1. **What are we building?** (describe the feature, page, or component)
> 2. **Stack** — React/Next.js · Vue/Nuxt · iOS/SwiftUI · Remotion/video · plain HTML · other
> 3. **Design reference** — Figma URL, screenshot, or brief description of how it should look and feel
> 4. **Existing design system?** — component library, token file, or style guide location (if any)"

Do not ask for information already available in the context.

---

## Step 2 — Platform Foundation

Based on the stack, load the relevant platform rules **before writing a single line of code**.

| Stack | Skill to load first |
|-------|---------------------|
| React / Next.js | `~/.claude/skills/vercel-react-best-practices/SKILL.md` |
| Vue / Nuxt | `~/.claude/skills/nuxt-ui/SKILL.md` |
| iOS / SwiftUI | `~/.claude/skills/ios-hig-design/SKILL.md` |
| Remotion / video | `~/.claude/skills/remotion-best-practices/SKILL.md` |
| Component library | `~/.claude/skills/building-components/SKILL.md` |
| Any web stack | `~/.claude/skills/web-design-guidelines/SKILL.md` |

Read the full skill file. Apply its rules to everything you write in Step 3.

If the stack is ambiguous, check `package.json` or ask.

---

## Step 3 — Build

Implement the feature. Apply the platform rules from Step 2 throughout.

Standards to hold yourself to while building:
- Production-grade: no placeholder logic, no TODO comments, no half-finished states
- Design system first: use existing tokens, components, and patterns before inventing new ones
- Semantic HTML and accessible markup from the start — not retrofitted
- Immutable data patterns — never mutate in place
- No hardcoded values — use tokens, constants, or config
- Functions under 50 lines; files under 800 lines
- Error states, empty states, and loading states are first-class citizens — not afterthoughts

---

## Step 4 — Quality Gates

Run each gate in sequence. Do not skip. Do not mark a gate complete until it passes.

### Gate 1 — Accessibility
Read and apply `~/.claude/skills/web-accessibility/SKILL.md`.
- WCAG 2.1 AA minimum
- Keyboard navigable
- Screen reader compatible
- Sufficient colour contrast (4.5:1 for text, 3:1 for UI components)
- All interactive elements have proper ARIA roles and labels

### Gate 2 — Resilience
Read and apply `~/.claude/skills/harden/SKILL.md`.
- Error boundaries in place
- Text overflow handled (truncation, wrapping, long strings)
- Empty and zero-state renders correctly
- i18n-safe (no hardcoded strings, layout holds for longer text)
- Edge cases (null, undefined, empty arrays, unexpected data shapes) all handled

### Gate 3 — Design System Alignment
Read and apply `~/.claude/skills/normalize/SKILL.md`.
- Spacing uses design tokens, not magic numbers
- Colours reference the token system, not raw hex
- Typography uses the established scale
- No design drift from adjacent components

### Gate 4 — Performance
Read and apply `~/.claude/skills/optimize/SKILL.md`.
- No layout properties animated (transform and opacity only)
- Images optimised and lazy-loaded where appropriate
- Bundle impact assessed — no unnecessary imports
- Transitions specified on exact properties, not `all`

### Gate 5 — Technical Audit
Read and apply `~/.claude/skills/audit/SKILL.md`.
Generate a scored report. Any P0 issue blocks delivery — fix before proceeding.

### Gate 6 — Smoke Tests
Read and apply `~/.claude/skills/webapp-testing/SKILL.md`.
Run Playwright against the live dev server:
- Golden path works end to end
- Error states render without crashes
- Key interactions (click, keyboard, form submit) behave correctly
- No console errors

---

## Step 5 — Polish Pass

Read and apply `~/.claude/skills/make-interfaces-feel-better/SKILL.md`.

Work through the full checklist. Present changes as a Before/After table grouped by principle.

---

## Step 6 — Emotional Layer (interfaces-that-feel)

**Mandatory. Always last. Never skipped.**

Read and apply `~/.claude/skills/interfaces-that-feel/SKILL.md`.

Ask: does this feel like it was made by a human who cared about how you'd feel using it?

Check every layer:
- Motion: does it feel natural, not mechanical?
- Copy: does every string (labels, errors, empty states, confirmations) know it's talking to a person?
- Feedback: does every action feel acknowledged?
- Empty states: do they teach, not just inform?
- Errors: are they warm and specific, not generic and cold?

Apply the Inside-Out Brief to anything that reads flat. Adjust register. The build is not done until this layer passes.

---

## Step Completion Block

After each step and gate, output:

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✓ [GATE/STEP NAME] PASSED
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
What was checked: [1 sentence]
Issues found and fixed: [list, or "none"]
Next: [GATE/STEP NAME]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

If a gate fails, output:
```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✗ [GATE NAME] — BLOCKED
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
P0 issues: [list]
Fixing now. Do not proceed until resolved.
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Sub-skills Orchestrated

| Skill | Phase |
|-------|-------|
| `vercel-react-best-practices` | Step 2 — React/Next.js foundation |
| `nuxt-ui` | Step 2 — Vue/Nuxt foundation |
| `ios-hig-design` | Step 2 — iOS/SwiftUI foundation |
| `remotion-best-practices` | Step 2 — Video/Remotion foundation |
| `building-components` | Step 2 — Component library foundation |
| `web-design-guidelines` | Step 2 — General web foundation |
| `web-accessibility` | Gate 1 — WCAG compliance |
| `harden` | Gate 2 — Resilience and edge cases |
| `normalize` | Gate 3 — Design system alignment |
| `optimize` | Gate 4 — Performance |
| `audit` | Gate 5 — Technical quality report |
| `webapp-testing` | Gate 6 — Playwright smoke tests |
| `make-interfaces-feel-better` | Step 5 — Detail polish |
| `interfaces-that-feel` | Step 6 — Emotional layer (always last) |
