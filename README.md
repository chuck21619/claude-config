# claude-config

One `CLAUDE.md` for every Claude Code session: Mac, Windows and cloud (including from iPhone).
Edit `CLAUDE.md` here; each machine pulls it at the start of every session.

- **Mac:** `curl -fsSL https://raw.githubusercontent.com/chuck21619/claude-config/main/install-mac.sh | bash`
- **Windows (PowerShell):** `irm https://raw.githubusercontent.com/chuck21619/claude-config/main/install-windows.ps1 | iex`
- **Cloud:** the cloud environment's setup script runs `sync.sh` at the start of each session.

Changes reach a machine the next time a session starts there (the sync runs at session start).
