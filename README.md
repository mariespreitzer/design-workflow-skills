# Design Workflow Skills for Claude Code

Four orchestrator skills that chain together the best Claude Code design tools into complete, workflow-stage-aware bundles.

Designed by [Marie Spreitzer](https://github.com/mariespreitzer).
Built on skills from Paul Bakaus, Marie Claire Dean, Vercel Labs, Jesse Vincent, and Anthropic.

---

## What these do

| Skill | When to run | What it chains |
|-------|-------------|----------------|
| `/design-start` | Beginning of any design session | Design DNA → visual direction → emotional lens → delight targets |
| `/design-improve` | After coding any UI — before pushing | Audit → smart routing → targeted fixes → polish |
| `/design-ship` | Before any PR or production push | Harden → a11y → guidelines → Playwright → verify → PR |
| `/design-existing` | Reviewing or upgrading an existing site | Baseline audit → redesign plan → full improvement pipeline → delta |

These are **orchestrator skills** — they don't replace individual skills, they call them in the right order at the right time. Each bundle knows which skills to activate and when.

---

## Prerequisites

Install these first. The bundles call skills from each:

| Package | Install | Provides |
|---------|---------|----------|
| [impeccable](https://impeccable.style/) | `/plugin marketplace add pbakaus/impeccable` | `audit`, `harden`, `polish`, `bolder`, `quieter`, `distill`, `normalize` |
| [mariespreitzer/skill](https://github.com/mariespreitzer/skill) | `npx skills add mariespreitzer/skill` | `interfaces-that-feel` |
| [designer-skills](https://github.com/Owl-Listener/designer-skills) | `/plugin marketplace add Owl-Listener/designer-skills` | `typeset`, `colorize`, `arrange`, `adapt`, `animate`, `delight`, `clarify`, `onboard`, `delight-first-design` |
| [agent-skills](https://github.com/vercel-labs/agent-skills) | `/plugin marketplace add vercel-labs/agent-skills` | `web-accessibility`, `web-design-guidelines`, `webapp-testing` |
| [superpowers](https://github.com/obra/superpowers) | `/plugin marketplace add obra/superpowers` | `superpowers:verification-before-completion`, `superpowers:finishing-a-development-branch` |

---

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/mariespreitzer/design-workflow-skills/main/install.sh | bash
```

Or manually:

```bash
git clone https://github.com/mariespreitzer/design-workflow-skills
cd design-workflow-skills
bash install.sh
```

Restart Claude Code or open `/skills` to confirm all four skills are loaded.

---

## Usage

```
/design-start     — run at the top of any design session
/design-improve   — run after coding any UI component or page
/design-ship      — run before creating any PR
/design-existing  — run on any site that needs a design quality lift
```

### `/design-start`
Sets up visual direction and emotional framing before touching any code. Reads your `.impeccable.md` project DNA (or creates one), runs a quick visual direction interview (mood, color, type, layout, references, avoids), applies the interfaces-that-feel emotional lens, and sets delight targets. Outputs a Design Session Brief that governs every subsequent decision.

### `/design-improve`
Smart routing — diagnoses first, fixes only what's failing. Runs `audit` and `critique` to score your UI, then activates only the improvement skills for dimensions that score below passing. Always ends with `polish`.

### `/design-ship`
Pre-ship gate. Runs all gates in sequence: hardening edge cases, WCAG 2.1 AA accessibility check, Vercel web guidelines compliance, Playwright smoke tests, verification of correct behavior, then creates the PR. Blocked if any P0 issue remains.

### `/design-existing`
Full upgrade pipeline for existing projects. Documents the before state with audit scores, runs a complete premium redesign plan, applies systematic improvements in the right order (typography → color → layout → motion → delight → copy), and re-runs the audit to show the improvement delta.

---

## Credits

These bundles orchestrate skills created by others. Full attribution in [CREDITS.md](CREDITS.md).

If you know the original source for `critique`, `redesign-existing-projects`, or `emil-design-eng`, please [open an issue](https://github.com/mariespreitzer/design-workflow-skills/issues).

---

## License

MIT
