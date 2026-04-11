#!/usr/bin/env bash
set -euo pipefail

SKILLS_DIR="${HOME}/.claude/skills"
REPO="mariespreitzer/design-workflow-skills"
BASE_URL="https://raw.githubusercontent.com/${REPO}/main"
SKILLS=(design-start design-improve design-ship design-existing)

echo "Installing design workflow skills for Claude Code..."
echo ""

mkdir -p "${SKILLS_DIR}"

for skill in "${SKILLS[@]}"; do
  mkdir -p "${SKILLS_DIR}/${skill}"
  curl -fsSL "${BASE_URL}/skills/${skill}/SKILL.md" \
    -o "${SKILLS_DIR}/${skill}/SKILL.md"
  echo "  installed: ${skill}"
done

echo ""
echo "Done. Restart Claude Code or open /skills to confirm."
echo ""
echo "Run:"
echo "  /design-start     — beginning of any design session"
echo "  /design-improve   — after coding any UI"
echo "  /design-ship      — before any PR"
echo "  /design-existing  — upgrading an existing site"
echo ""
echo "Prerequisites (install these first):"
echo "  /plugin marketplace add pbakaus/impeccable"
echo "  /plugin marketplace add Owl-Listener/designer-skills"
echo "  /plugin marketplace add vercel-labs/agent-skills"
echo "  /plugin marketplace add obra/superpowers"
