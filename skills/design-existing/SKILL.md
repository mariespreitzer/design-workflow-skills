---
name: design-existing
description: Run on any existing website or app that needs a design quality lift. Full upgrade pipeline — user research to understand current pain points, baseline audit, premium redesign plan, systematic improvements (performance → typography → color → layout → motion → delight → copy → security), code review, then a final audit and user validation showing the improvement delta. Use when upgrading an existing project, reviewing a live site, or when someone asks to improve, redesign, or refresh an existing interface.
---

# Design Existing

Full upgrade pipeline for existing projects. Documents before/after improvement delta.

---

## Step 0 — User Research (understand before changing)

Before touching anything, surface what's actually broken from the user's perspective.

Read and invoke `~/.claude/skills/user-testing/SKILL.md` on the existing site or app. Run it across the critical flows: onboarding, core task, error states.

Document findings:
```
USER RESEARCH FINDINGS:
Top pain points: [ranked list]
Friction moments: [where users got stuck or confused]
Delight moments: [what's already working — do not break these]
Accessibility blockers: [any exclusion found]
```

These findings prioritize what Step 3 must address. If research reveals a flow is fundamentally broken, address that flow first regardless of the improvement order.

---

## Step 1 — Baseline (document before state)

Run `audit` and `critique`. Record the scores as your before snapshot.

```
BEFORE:
Audit health: [score]/100
Heuristics: [score]/40
Top P0/P1 issues: [list]
User research P0s: [from Step 0]
```

Do not start improvements until this is saved.

---

## Step 2 — Redesign Plan

Read `~/.claude/skills/redesign-existing-projects/SKILL.md` and follow its full instructions:
- Scan codebase to understand current design patterns, stack, and component structure
- Audit typography, color, layout, interactivity, content, components, iconography, code quality
- Diagnose generic patterns (AI slop, safe defaults, over-used conventions)
- Produce a prioritized upgrade plan with what to change and in what order

**Review the plan before proceeding.** If scope is larger than expected, confirm with the user before continuing.

---

## Step 3 — Systematic Improvements

Run skills in this exact order. Each builds on the previous. Read each SKILL.md and follow its full instructions.

All skill files live at `~/.claude/skills/[skill-name]/SKILL.md`.

1. **`optimize`** — Performance foundation: Core Web Vitals, bundle size, image optimization, render-blocking resources. Fix before anything visual — slow load undermines every design improvement.
2. **`typeset`** — Typography foundation: font choices, hierarchy, scale, line-length, leading
3. **`colorize`** — Color system: introduce strategic color, apply semantically (states, hierarchy, categories)
4. **`arrange`** — Layout + spacing: visual rhythm, grid structure, whitespace, hierarchy
5. **`adapt`** — Responsive: breakpoints, touch targets, mobile behavior, content priority
6. **`normalize`** — Design system alignment: tokens, spacing scale, component consistency
7. **`animate`** — Motion layer: entrance animations, micro-interactions, transitions with correct easing. Cross-reference `~/.claude/skills/emil-design-eng/SKILL.md` for every animation craft decision.
8. **`delight`** — Joy layer: success states, empty states, personality moments, proportional celebration
9. **`onboard`** — First-time experience (only if the project has onboarding or needs it)
10. **`clarify`** — Copy cleanup: error messages, labels, help text, empty states, button copy
11. **`security-bundle`** — Security pass: rate limiting, secret scanning, input sanitization, XSS/CSRF prevention, auth hardening, dependency audit. All P0 security findings block progress.

**Optional escalation:** If the goal is premium or showcase quality, run `~/.claude/skills/overdrive/SKILL.md` after Step 10 — shaders, spring physics, scroll-driven reveals, 60fps animations. Propose 2–3 directions to the user before proceeding.

---

## Step 4 — Final Polish + Code Review

**Polish:** Read `~/.claude/skills/polish/SKILL.md` and follow its full instructions:
- Alignment, spacing consistency, micro-details
- Interaction states across all components
- Cross-browser and cross-device check
- Console clean (no errors or warnings)

**Code Review:** Invoke `superpowers:code-reviewer`:
- Review all changed files against the upgrade plan
- Address CRITICAL and HIGH issues before Step 5
- Document MEDIUM issues in the report

---

## Step 5 — After Snapshot + Validation

**Re-run scores:** Run `audit` and `critique`. Compare to Step 1.

**Figma QA (conditional):** If a Figma reference exists for this project, run `~/.claude/skills/figma-qa/SKILL.md` to verify the redesign matches design intent — tokens, hierarchy, variant coverage.

**User validation:** Re-run `~/.claude/skills/user-testing/SKILL.md` on the upgraded flows. Compare findings against Step 0. Every Step 0 pain point should be explicitly resolved or explained.

---

## Output: Upgrade Report

```
## Design Upgrade Report — [project name]

### Before
Audit health: [score]/100
Heuristics: [score]/40
Top user pain points: [from Step 0]
Top issues: [from Step 1]

### Changes Made
0.  User Research:  [key pain points surfaced]
1.  Performance:    [LCP/CLS improvements, bundle delta]
2.  Typography:     [summary of changes]
3.  Color:          [summary of changes]
4.  Layout:         [summary of changes]
5.  Responsive:     [summary of changes]
6.  Normalize:      [summary of changes]
7.  Motion:         [summary of changes]
8.  Delight:        [summary of changes]
9.  Onboard:        [summary or "skipped — no onboarding"]
10. Copy:           [summary of changes]
11. Security:       [findings resolved or "no P0 issues found"]
12. Polish:         [summary of changes]
13. Code Review:    [CRITICAL/HIGH issues found and resolved]
14. Overdrive:      [summary or "skipped"]

### After
Audit health: [score]/100  (+[delta] from before)
Heuristics:   [score]/40   (+[delta] from before)
Figma QA:     [fidelity status or "no reference"]
User pain points resolved: [list vs Step 0, or "all resolved"]
Remaining:    [list or "none"]
```

---

## Credits

This skill orchestrates:

| Skill | Author | Source |
|-------|--------|--------|
| `user-testing` | Marie Spreitzer | — |
| `audit` | Paul Bakaus | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) |
| `normalize`, `polish` | Paul Bakaus | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) |
| `typeset`, `colorize`, `arrange`, `adapt` | Marie Claire Dean | [Owl-Listener/designer-skills](https://github.com/Owl-Listener/designer-skills) |
| `animate`, `delight`, `onboard`, `clarify` | Marie Claire Dean | [Owl-Listener/designer-skills](https://github.com/Owl-Listener/designer-skills) |
| `optimize` | Marie Spreitzer | — |
| `security-bundle` | Marie Spreitzer | — |
| `overdrive` | Marie Spreitzer | — |
| `figma-qa` | Marie Spreitzer | — |
| `emil-design-eng` | Unknown | — |
| `critique` | Unknown | — |
| `redesign-existing-projects` | Unknown | — |
| `superpowers:code-reviewer` | Jesse Vincent | [obra/superpowers](https://github.com/obra/superpowers) |

Bundle designed by [Marie Spreitzer](https://github.com/mariespreitzer).
