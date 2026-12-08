# One-time setup on Windows: clone, back up any existing ~/.claude/CLAUDE.md,
# and add a SessionStart hook so every session pulls the latest copy.
$ErrorActionPreference = 'Stop'
$dir = Join-Path $HOME 'claude-config'
if (-not (Test-Path (Join-Path $dir '.git'))) { git clone -q https://github.com/chuck21619/claude-config.git $dir }
$cd = Join-Path $HOME '.claude'
New-Item -ItemType Directory -Force $cd | Out-Null
$f = Join-Path $cd 'CLAUDE.md'
if ((Test-Path $f) -and ((Get-FileHash $f).Hash -ne (Get-FileHash (Join-Path $dir 'CLAUDE.md')).Hash)) {
  Copy-Item $f "$f.backup-$(Get-Date -Format yyyyMMddHHmmss)"
  Write-Host "Backed up your old ~/.claude/CLAUDE.md (copy anything you want into $dir\CLAUDE.md)."
}
$sp = Join-Path $cd 'settings.json'
$s = if ((Test-Path $sp) -and (Get-Item $sp).Length) { Get-Content $sp -Raw | ConvertFrom-Json } else { [pscustomobject]@{} }
if (-not $s.PSObject.Properties['hooks']) { $s | Add-Member hooks ([pscustomobject]@{}) }
if (-not $s.hooks.PSObject.Properties['SessionStart']) { $s.hooks | Add-Member SessionStart @() }
$cmd = 'powershell -NoProfile -ExecutionPolicy Bypass -File "' + ((Join-Path $dir 'sync.ps1') -replace '\\','/') + '"'
$exists = @($s.hooks.SessionStart | ForEach-Object { $_.hooks } | Where-Object { $_.command -like '*claude-config*' }).Count -gt 0
if (-not $exists) {
  $s.hooks.SessionStart = @($s.hooks.SessionStart) + @([pscustomobject]@{ hooks = @([pscustomobject]@{ type = 'command'; command = $cmd }) })
  [IO.File]::WriteAllText($sp, ($s | ConvertTo-Json -Depth 32), (New-Object Text.UTF8Encoding $false))
}
& (Join-Path $dir 'sync.ps1')
Write-Host "Done. ~/.claude/CLAUDE.md now comes from $dir\CLAUDE.md and updates each session."
