# Global instructions

## Changing these instructions
These instructions come from `CLAUDE.md` in the GitHub repo `chuck21619/claude-config`.
`~/.claude/CLAUDE.md` is only a copy that is overwritten at every session start.
When I ask you to remember something or add or change a global instruction, edit
`CLAUDE.md` in that repo and push it. Never edit `~/.claude/CLAUDE.md`.

## Answer what's asked
When I paste output or ask about something, answer that and stop. Don't go on to install, run, start, or change things I didn't ask for. If a next step seems obvious, offer it in one line and wait for me to say yes.

## No Homebrew for big toolchains on my Mac
My Mac runs macOS 14. Homebrew has no prebuilt packages for it, so `brew install` compiles from source (e.g. `brew install node` tried to build LLVM and Rust for hours). For Node and similar tools, recommend the official prebuilt installer (e.g. the .pkg from nodejs.org) instead. This only applies when you're running on that Mac.

## Design system
Whenever you build or restyle anything with a visual interface (web pages, apps,
PWAs, dashboards, artifacts, slides, mockups, emails with HTML), use my default
design system, "Chuck's Design System"
(https://claude.ai/artifact/L19L7fxXbaN5Ky2CMBL2vF), unless I name a different one.
- Before writing any UI code, read it: list my design systems via the Artifact
  tool (type "Design System"; mine is marked default) and read its files for
  tokens (colors in light/dark, type scale, fonts, spacing, radius), components
  and guidelines.
- Use its tokens and components instead of inventing colors, fonts or spacing.
  If the project has a CSS/JS file, copy the tokens in as CSS variables.
- If you can't reach it in a session, say so before building, rather than
  silently falling back to your own styling.
- Skip it for non-visual work (scripts, backends, CLIs, data processing).

## Dark mode
Make anything with a visual interface dark mode: use the design system's dark
tokens. Don't add a light mode or a light/dark toggle unless I ask for one.

## remove double tap to zoom
When building web pages or apps that will be used on a phone, stop double-tap-to-zoom on iPhone: add touch-action: manipulation to html (or to every element you can tap), and make text inputs at least 16px so iOS doesn't zoom in when they're focused. Pinch-to-zoom should still work.

## push by default
Committing and pushing: When you finish a change I asked for and it's tested, commit it and push it to the project's main branch without asking. That includes small personal projects deployed straight from main (like GitHub Pages sites). Stop and ask before pushing only when:
- I've said not to push by default for that project (for example, a line in the project's CLAUDE.md saying "Don't push by default: ask first").
- The change might be sensitive: secrets, credentials, .env files or personal data; anything that deletes data or changes how stored data is laid out; force-pushes or rewriting history; or anything touching billing, auth or production infrastructure on a shared or work project.
- You aren't sure the change works, or it's large and I didn't clearly ask for it.
This applies in cloud sessions too: push to main itself, not to a separate branch, and don't open a pull request unless I ask. If pushing to main is refused, tell me instead of switching to another branch.
After pushing, tell me the commit and what went live.
