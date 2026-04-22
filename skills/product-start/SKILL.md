---
name: product-start
description: Run at the beginning of any significant product or feature work — before design-start, before writing requirements, before wireframing. Frames the problem, maps the business model, scans the competitive landscape, defines the user, and sets success metrics. Always run this before design-start when the work involves a feature decision, a new product, or stakeholder alignment.
---

# Product Start

Establish the product foundation before any design or development begins. Run once per initiative.

---

## Step 1 — Problem Framing

Define the problem before proposing any solution. Answer these questions — use `AskUserQuestion` to gather answers the user hasn't already given:

1. **What is the problem?** One clear sentence. Not a solution. Not a feature. The problem.
2. **Who has this problem?** Be specific — role, context, frequency.
3. **How do they solve it today?** Current workarounds, tools, or habits.
4. **What makes the current solution inadequate?** Where it breaks, costs too much, or frustrates.
5. **What does "better" look like for them?** In their words, not ours.

Synthesize into a Problem Statement:
```
## Problem Statement

User: [specific person in specific context]
Problem: [one sentence]
Current solution: [what they do today]
Why it falls short: [the gap]
Better looks like: [success from their perspective]
```

---

## Step 2 — Business Context

Read `~/.claude/skills/business-design/SKILL.md` and apply the full framework:

- **Three WHATs** — what's being sold, the unit of sale, and the implied incentive
- **Profit Tree** — which lever does this work move: more customers, more spend per customer, or lower cost to serve?
- **Strategic fit** — does this work strengthen or dilute the core value proposition?

Then define:
- **Primary metric** — the one number that moves if this works (activation rate, retention, NPS, revenue, time-to-value)
- **Guardrail metrics** — what must not get worse (churn, support tickets, error rate)
- **Success in 30 days** — a concrete, observable outcome

---

## Step 3 — User Research & Existing Behavior

If there is an existing product or comparable flow to test against:

Read and invoke `~/.claude/skills/user-testing/SKILL.md` on the closest available implementation. Run it against the flow most relevant to the problem.

If no live product exists yet, skip to Step 4.

Document findings:
```
USER RESEARCH FINDINGS:
Where users succeed: [what's working]
Where users fail: [friction and confusion]
What users actually do vs. what we expect: [behavioral gaps]
Key accessibility / inclusion gaps: [who is excluded today]
```

---

## Step 4 — Competitive Landscape

Use `~/.claude/skills/research-scout/SKILL.md` or web search to map the space:

1. **Direct competitors** — who solves the same problem for the same user today?
2. **Indirect competitors** — what workarounds do users rely on instead?
3. **Best-in-class references** — who does any part of this exceptionally well, even in adjacent categories?
4. **Gaps and opportunities** — where are competitors weak, slow, or ignoring users?

Summarize in a table:

```
| Player | Strengths | Weaknesses | What we can learn |
|--------|-----------|------------|-------------------|
| [name] | [2–3 things] | [2–3 things] | [one lesson] |
```

---

## Step 5 — User Definition

Synthesize the research into a working user definition. This is not a marketing persona — it is a behavioral portrait grounded in Steps 1–4.

```
## Working User Definition

Who: [role + context + trigger for using this]
Goal: [the job they're trying to get done]
Fear: [what failure looks like for them]
Measure of success: [how they know it worked]
Current frustration: [the specific friction we're targeting]
Accessibility or inclusion notes: [any specific needs to design for]
```

---

## Step 6 — Constraints & Risks

Name what limits the solution space before design begins:

- **Technical constraints** — what the current stack can and can't do
- **Timeline** — when does this need to ship, and what's driving that?
- **Regulatory / legal** — any compliance, privacy, or data concerns?
- **Organizational** — stakeholder sign-off needed? Dependencies on other teams?
- **Known risks** — what could make this fail that has nothing to do with the design?

---

## Output: Product Brief

Produce one **Product Brief** at the end of this skill. This feeds directly into `design-start`.

```
## Product Brief — [initiative name] — [date]

### Problem Statement
User: [specific person in specific context]
Problem: [one sentence]
Current solution: [what they do today]
Gap: [why it falls short]
Better looks like: [user's definition of success]

### Business Context
Selling: [what, at what unit, with what implied incentive]
Profit lever: [more customers | more spend | lower cost]
Primary metric: [the one number]
Guardrail metrics: [what must not worsen]
Success in 30 days: [concrete outcome]

### What We Learned From Users
[Top 3–5 findings from user research or "No existing product to test"]

### Competitive Landscape
[Summary table or top 3 insights]

### User Definition
Who: [role + context]
Goal: [job to be done]
Fear: [failure mode]
Measure: [how they know it worked]
Friction target: [specific thing we're fixing]

### Constraints
Timeline: [when + why]
Technical: [limits]
Regulatory: [any]
Risks: [top 2–3]

### Handoff to Design
This brief feeds into /design-start. The Visual Direction Interview in design-start should
reference the User Definition and Problem Statement above to ensure aesthetics serve function.
```

---

## Credits

This skill orchestrates:

| Skill | Author | Source |
|-------|--------|--------|
| `business-design` | Marie Spreitzer | — |
| `user-testing` | Marie Spreitzer | — |
| `research-scout` | Marie Spreitzer | — |

Bundle designed by [Marie Spreitzer](https://github.com/mariespreitzer).
