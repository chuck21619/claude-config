#!/bin/bash
# One-time setup on a Mac: clone, back up any existing ~/.claude/CLAUDE.md,
# and add a SessionStart hook so every session pulls the latest copy.
set -e
DIR="$HOME/claude-config"
[ -d "$DIR/.git" ] || git clone -q https://github.com/chuck21619/claude-config.git "$DIR"
mkdir -p "$HOME/.claude"
F="$HOME/.claude/CLAUDE.md"
if [ -f "$F" ] && ! cmp -s "$F" "$DIR/CLAUDE.md"; then
  cp "$F" "$F.backup-$(date +%Y%m%d%H%M%S)"
  echo "Backed up your old ~/.claude/CLAUDE.md (copy anything you want into $DIR/CLAUDE.md)."
fi
/usr/bin/python3 - "$HOME/.claude/settings.json" "bash \"$DIR/sync.sh\"" <<'PY'
import json, os, sys
path, cmd = sys.argv[1], sys.argv[2]
s = json.load(open(path)) if os.path.exists(path) and os.path.getsize(path) else {}
groups = s.setdefault("hooks", {}).setdefault("SessionStart", [])
if not any("claude-config" in h.get("command", "") for g in groups for h in g.get("hooks", [])):
    groups.append({"hooks": [{"type": "command", "command": cmd}]})
    json.dump(s, open(path, "w"), indent=2)
PY
bash "$DIR/sync.sh"
echo "Done. ~/.claude/CLAUDE.md now comes from $DIR/CLAUDE.md and updates each session."
