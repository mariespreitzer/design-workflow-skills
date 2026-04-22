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
>
> 2. **Project name or codebase path** (one word or a path — used to track state)
>
> 3. **URL to test against**, if there's a live URL (optional)"

Once the user responds, determine the chain:

| Situation | Chain |
|-----------|-------|
| A — New initiative | `product-start` → `design-start` → **[build]** → `design-improve` → `design-ship` |
| B — Existing site | `design-existing` → `design-ship` |
| C — Mid-build | `design-improve` → `design-ship` |
| D — About to ship | `design-ship` |

Show the chain to the user before proceeding:

```
Chain: [step 1] → [step 2] → [step 3] → ...
Starting with: [first step]
```

Wait for confirmation or a redirect before running anything.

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
and I'll run /design-improve automatically.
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

| Skill | When |
|-------|------|
| `product-start` | New initiative — problem framing |
| `design-start` | Session setup — visual direction + emotional lens |
| `design-improve` | Post-build — diagnostic + targeted improvements |
| `design-existing` | Existing site — full upgrade pipeline |
| `design-ship` | Pre-ship gate — security, perf, a11y, review, PR |

Bundle designed by [Marie Spreitzer](https://github.com/mariespreitzer).
