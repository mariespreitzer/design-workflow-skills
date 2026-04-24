#!/usr/bin/env bash
set -euo pipefail

SKILLS_DIR="${HOME}/.claude/skills"
REPO="mariespreitzer/design-workflow-skills"
BASE_URL="https://raw.githubusercontent.com/${REPO}/main"
SKILLS=(workflow product-start design-start design-improve design-ship design-existing content build)

# Check Claude Code is installed
if [ ! -d "${HOME}/.claude" ]; then
  echo ""
  echo "Error: Claude Code doesn't appear to be installed."
  echo "Install it first at https://claude.ai/code, then re-run this script."
  echo ""
  exit 1
fi

# Trap errors with a user-readable message
trap 'echo ""; echo "Install failed. Check your internet connection and try again."; echo "If the problem persists, open an issue: https://github.com/${REPO}/issues"; exit 1' ERR

echo ""
echo "Installing design workflow skills..."
echo ""

mkdir -p "${SKILLS_DIR}"

for skill in "${SKILLS[@]}"; do
  mkdir -p "${SKILLS_DIR}/${skill}"
  curl -fsSL "${BASE_URL}/skills/${skill}/SKILL.md" \
    -o "${SKILLS_DIR}/${skill}/SKILL.md"
  echo "  ✓ ${skill}"
done

echo ""
echo "Done."
echo ""
echo "Restart Claude Code, then type:"
echo "  /workflow"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "IMPORTANT: Install prerequisites first (if you haven't)."
echo "In Claude Code, run each of these:"
echo ""
echo "  /plugin marketplace add pbakaus/impeccable"
echo "  /plugin marketplace add Owl-Listener/designer-skills"
echo "  /plugin marketplace add vercel-labs/agent-skills"
echo "  /plugin marketplace add obra/superpowers"
echo "  /plugin marketplace add leonxlnx/taste-skill"
echo "  npx skills add mariespreitzer/skill"
echo ""
echo "Without prerequisites, skills will fail silently at runtime."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Note: critique, redesign-existing-projects, and emil-design-eng"
echo "are used by these bundles but have no confirmed install source."
echo "See https://github.com/${REPO}/issues for updates."
echo ""
