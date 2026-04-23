# Design Workflow Skills for Claude Code

Slash commands that run design, product, and code quality checks automatically — at the right stage of your workflow. Type `/workflow` in Claude Code and it routes you through the whole process.

Designed by [Marie Spreitzer](https://github.com/mariespreitzer).
Built on skills from Paul Bakaus, Marie Claire Dean, Vercel Labs, Jesse Vincent, leonxlnx, and Anthropic.

---

## Quick Start

**Step 1 — Install Claude Code** if you haven't already: [claude.ai/code](https://claude.ai/code)

**Step 2 — Install the skills:**

```bash
curl -fsSL https://raw.githubusercontent.com/mariespreitzer/design-workflow-skills/main/install.sh | bash
```

**Step 3 — Type this in any Claude Code session:**

```
/workflow
```

It asks two questions, figures out where you are, and runs the right chain. That's it.

> **Before running, install prerequisites** — see the [Prerequisites](#prerequisites) section below.
> Without them, some skills will fail silently at runtime.

---

## What it does

Six slash commands. One orchestrator that runs them in the right order.

```
[research-brief] → /product-start → /design-start → [you build] → /design-improve → /design-ship
                                           ↑
                                /design-existing  (existing sites — starts here)
```

`research-brief` is an automatic inline step — `/workflow` runs it before `product-start` for new initiatives. It surfaces peer-reviewed academic research grounding the project before any product framing begins.

| Skill | When to run | What it chains |
|-------|-------------|----------------|
| `/workflow` | **Always — start here** | Orchestrates the full chain. Diagnoses where you are, runs each step, pauses for approval, resumes across sessions. For new initiatives: automatically runs a research-brief step before product-start. |
| `/product-start` | Before any design — new initiative | Problem framing → business context → user research → competitive landscape → user definition → constraints |
| `/design-start` | Beginning of any design session | Research context → design DNA → product context → visual direction → platform constraints → emotional lens → delight targets |
| `/design-improve` | After coding any UI — before pushing | Figma QA → audit → smart routing → targeted fixes → polish → code review → user validation |
| `/design-ship` | Before any PR or production push | Security → harden → performance → a11y → web guidelines → Figma QA → Playwright → code review → verify → PR |
| `/design-existing` | Reviewing or upgrading an existing site | User research → baseline audit → redesign plan → full improvement pipeline (with perf + security) → code review → delta |

---

## What the output looks like

<details>
<summary><strong>/workflow</strong> — step completion block</summary>

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✓ DESIGN-START COMPLETE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

What just happened:
Design Session Brief created. Visual direction: editorial sans, warm
neutral palette, airy grid. Emotional lens: quiet confidence with one
moment of personality in the success state. Delight target: the empty
state — currently forgettable, will become the personality moment.

Next step: BUILD
What it will do: You build. The Design Session Brief is your north star.

Ready to continue? Say "done building" or "/workflow continue".
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

</details>

<details>
<summary><strong>/design-improve</strong> — improvement report</summary>

```
## Design Improvement Report — Button component

### Figma Reference
2 token violations: incorrect --color-primary usage in hover + disabled states

### Before Scores
Audit health: 61/100
Critique (heuristics): 24/40
Failing dimensions: performance, motion, accessibility

### Improvements Made
optimize       → interaction latency reduced from 340ms to 80ms
animate + emil-design-eng → spring easing on press state; correct transform-origin from trigger
web-accessibility → focus ring restored; aria-label added to icon-only button

### Code Review
1 HIGH resolved: missing key prop in mapped list. Clean.

### After
Audit health: 88/100  (+27)
Remaining P0 issues: none
```

</details>

<details>
<summary><strong>/design-ship</strong> — ship readiness checklist</summary>

```
## Ship Readiness — dashboard-filter-panel

### Gate Results
- Security:         pass
- Harden:           pass
- Performance:      pass | LCP: 1.2s · INP: 84ms · CLS: 0.02
- Accessibility:    pass
- Web guidelines:   pass
- Figma QA:         1 violation: spacing token mismatch on mobile breakpoint (fixed)
- Webapp testing:   pass
- Code review:      pass | 1 MEDIUM noted in PR
- Verification:     pass

### P0 Issues Remaining
None — clear to ship

### Decision
SHIP — proceeding to PR
```

</details>

---

## Prerequisites

Install these before running the curl command. The bundles call skills from each — missing packages cause silent runtime failures.

```bash
# In Claude Code — run each line separately
/plugin marketplace add pbakaus/impeccable
/plugin marketplace add Owl-Listener/designer-skills
/plugin marketplace add vercel-labs/agent-skills
/plugin marketplace add obra/superpowers
/plugin marketplace add leonxlnx/taste-skill
npx skills add mariespreitzer/skill
```

| Package | Provides |
|---------|----------|
| [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | `audit`, `harden`, `polish`, `bolder`, `quieter`, `distill`, `normalize`, `critique` |
| [mariespreitzer/skill](https://github.com/mariespreitzer/skill) | `interfaces-that-feel`, `business-design`, `user-testing`, `figma-qa`, `optimize`, `security-bundle`, `overdrive` |
| [Owl-Listener/designer-skills](https://github.com/Owl-Listener/designer-skills) | `typeset`, `colorize`, `arrange`, `adapt`, `animate`, `delight`, `clarify`, `onboard` |
| [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) | `web-accessibility`, `web-design-guidelines`, `webapp-testing` |
| [obra/superpowers](https://github.com/obra/superpowers) | `superpowers:code-reviewer`, `superpowers:verification-before-completion`, `superpowers:finishing-a-development-branch` |
| [leonxlnx/taste-skill](https://github.com/leonxlnx/taste-skill) | `high-end-visual-design`, `redesign-existing-projects` |

> **Three skills have no known install source yet:** `critique`, `redesign-existing-projects`, and `emil-design-eng` are called by these bundles but their original repos haven't been confirmed. They may already be included via the packages above. If a skill fails silently, this is the likely cause — [open an issue](https://github.com/mariespreitzer/design-workflow-skills/issues) if you know the source.

---

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/mariespreitzer/design-workflow-skills/main/install.sh | bash
```

Or clone and run manually:

```bash
git clone https://github.com/mariespreitzer/design-workflow-skills
cd design-workflow-skills
bash install.sh
```

Restart Claude Code after installing. Type `/skills` to confirm all six skills appear.

---

## Usage

```
/workflow
```

Two questions. It routes you from there. State is saved to `.workflow-state.md` in your project — re-invoke in a new session to resume.

Or skip the orchestrator and run individual stages directly:

```
/product-start    — problem framing before any design
/design-start     — visual direction + emotional setup
/design-improve   — diagnose + fix after coding any UI
/design-ship      — full pre-ship gate before any PR
/design-existing  — full upgrade pipeline for existing sites
```

---

## Credits

Full attribution in [CREDITS.md](CREDITS.md).

If you know the original source for `critique`, `redesign-existing-projects`, or `emil-design-eng`, please [open an issue](https://github.com/mariespreitzer/design-workflow-skills/issues).

---

## License

MIT
