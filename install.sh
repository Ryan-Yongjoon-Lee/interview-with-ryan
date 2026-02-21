#!/bin/bash
set -e

SKILL_NAME="interview"
SKILL_DIR="$HOME/.claude/skills/$SKILL_NAME"
REPO_URL="https://raw.githubusercontent.com/Ryan-Yongjoon-Lee/interview-with-ryan/main"

echo "Installing interview-with-ryan skill..."

# Create skill directory
mkdir -p "$SKILL_DIR"

# Download skill file
curl -sL "$REPO_URL/skill/SKILL.md" -o "$SKILL_DIR/SKILL.md"

echo ""
echo "Installed successfully to $SKILL_DIR"
echo ""
echo "Usage: Type /interview in Claude Code to start a critical requirements interview."
echo "       Type /interview [topic] to start with a specific topic."
echo ""
echo "To uninstall: rm -rf $SKILL_DIR"
