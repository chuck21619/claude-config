# Pulls the latest instructions and copies them to ~/.claude/CLAUDE.md. Never fails.
$d = $PSScriptRoot
git -C $d pull -q --ff-only 2>$null | Out-Null
$t = Join-Path $HOME '.claude'
New-Item -ItemType Directory -Force $t | Out-Null
Copy-Item (Join-Path $d 'CLAUDE.md') (Join-Path $t 'CLAUDE.md') -Force -ErrorAction SilentlyContinue
exit 0
