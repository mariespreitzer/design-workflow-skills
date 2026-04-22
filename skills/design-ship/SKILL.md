---
name: design-ship
description: Run before any PR, merge, or production push. Ship-readiness gate — sweeps for security vulnerabilities first, then hardens edge cases, verifies performance, accessibility, design fidelity against Figma, runs Playwright smoke tests, code review, proves the feature works, then creates the PR. Blocked if any P0 issue remains. Use when about to push UI changes, before creating a pull request, or before deploying any frontend work.
---

# Design Ship

Pre-ship gate. Run all gates in sequence. Do not skip.

**If any gate produces a P0 issue — stop. Fix it. Then restart from that gate.**

---

## Gate 0 — Security

Read `~/.claude/skills/security-bundle/SKILL.md` and follow its full 10-step instructions:
- Rate limiting on all endpoints (auth routes: 5 attempts / 15 minutes max)
- Secret scanning — no hardcoded API keys, tokens, or passwords in source
- Input sanitization and output encoding (XSS prevention)
- Authentication and authorization correctness
- CSRF protection where applicable
- SQL injection prevention (parameterized queries only)
- Security headers (CSP, HSTS, X-Frame-Options, X-Content-Type-Options)
- Dependency audit for known CVEs

**Block on any P0 security finding.** Nothing ships with an unresolved security issue.

---

## Gate 1 — Harden

Read `~/.claude/skills/harden/SKILL.md` and follow its full instructions:
- Edge cases, error states, empty states
- Text overflow and internationalization resilience
- Graceful degradation when APIs fail or data is missing
- Form validation and destructive action confirmation (specific, not vague)

---

## Gate 2 — Performance

Read `~/.claude/skills/optimize/SKILL.md` and follow its full instructions:
- Core Web Vitals targets: LCP < 2.5s, INP < 200ms, CLS < 0.1
- Bundle size — flag any regression from main branch
- Images: correct format (WebP/AVIF), lazy-loaded, sized for viewport
- Animations: 60fps, GPU-accelerated properties only, no layout thrash
- No render-blocking resources

**Block if LCP > 4s or CLS > 0.25 on any page touched by this PR.**

---

## Gate 3 — Accessibility

Read `~/.claude/skills/web-accessibility/SKILL.md` and follow its full instructions:
- WCAG 2.1 AA compliance
- Semantic HTML, keyboard navigation, ARIA attributes
- Color contrast: 4.5:1 minimum for normal text, 3:1 for large text and UI components
- Screen reader support and focus management

---

## Gate 4 — Web Guidelines

Read `~/.claude/skills/web-design-guidelines/SKILL.md` and follow its full instructions:
- Vercel web interface guidelines compliance
- Flag any violations

---

## Gate 5 — Figma QA (conditional)

If a Figma reference exists for any component or page in this PR:

Read and invoke `~/.claude/skills/figma-qa/SKILL.md`:
- Design token accuracy (colors, spacing, typography)
- Visual hierarchy and composition fidelity
- All Figma variants and states covered

**Block on high-severity token violations** (wrong semantic color tokens, spacing scale non-compliance).

If no Figma reference exists: skip this gate and note it in the checklist.

---

## Gate 6 — Functional Verification

Read `~/.claude/skills/webapp-testing/SKILL.md` and follow its full instructions:
- Playwright smoke test of all critical user flows touched by this PR
- Screenshot key states: default, hover, active, error, empty, loading
- Browser console must be clean (no errors, no warnings)

---

## Gate 7 — Code Review

Invoke `superpowers:code-reviewer`:
- Review all changed files
- Address CRITICAL and HIGH issues before proceeding
- Document MEDIUM issues in the PR description for future follow-up

---

## Gate 8 — Completion Verification

Invoke `superpowers:verification-before-completion`:
- Produce fresh evidence that the feature works as intended
- No completion claim without proof
- Diff behavior between main and the changes where relevant

---

## Gate 9 — Ship

Invoke `superpowers:finishing-a-development-branch`:
- Verify all tests pass
- Create PR with comprehensive summary: what changed, why, security notes, test plan
- Execute merge workflow per user preference

---

## Ship-Readiness Checklist

Output this before Gate 9:

```
## Ship Readiness — [feature/branch name]

### Gate Results
- Security:         [ pass | P0 issues: X ]
- Harden:           [ pass | issues: X ]
- Performance:      [ pass | LCP: Xs · INP: Xms · CLS: X ]
- Accessibility:    [ pass | WCAG issues: X ]
- Web guidelines:   [ pass | violations: X ]
- Figma QA:         [ pass | violations: X ] OR [ skipped — no reference ]
- Webapp testing:   [ pass | failures: X ]
- Code review:      [ pass | CRITICAL: X · HIGH: X ]
- Verification:     [ pass | blocked: reason ]

### P0 Issues Remaining
[List each with gate and description, or "None — clear to ship"]

### Decision
[ SHIP — proceeding to PR ]
[ BLOCKED — fix [issue] before continuing ]
```

---

## Credits

This skill orchestrates:

| Skill | Author | Source |
|-------|--------|--------|
| `security-bundle` | Marie Spreitzer | — |
| `harden` | Paul Bakaus | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) |
| `optimize` | Marie Spreitzer | — |
| `web-accessibility` | Vercel Labs | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) |
| `web-design-guidelines` | Vercel Labs | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) |
| `figma-qa` | Marie Spreitzer | — |
| `webapp-testing` | Vercel Labs | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) |
| `superpowers:code-reviewer` | Jesse Vincent | [obra/superpowers](https://github.com/obra/superpowers) |
| `superpowers:verification-before-completion` | Jesse Vincent | [obra/superpowers](https://github.com/obra/superpowers) |
| `superpowers:finishing-a-development-branch` | Jesse Vincent | [obra/superpowers](https://github.com/obra/superpowers) |

Bundle designed by [Marie Spreitzer](https://github.com/mariespreitzer).
