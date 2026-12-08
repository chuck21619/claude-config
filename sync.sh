#!/bin/bash
# Pulls the latest instructions and copies them to ~/.claude/CLAUDE.md. Never fails.
D="$(cd "$(dirname "$0")" && pwd)"
git -C "$D" pull -q --ff-only >/dev/null 2>&1
mkdir -p "$HOME/.claude"
cp "$D/CLAUDE.md" "$HOME/.claude/CLAUDE.md" 2>/dev/null
exit 0
