<p align="center">
  <img src="./antigravity%20skills%20logo.png" alt="Antigravity CLI Skills logo" width="184">
</p>

<h1 align="center">Antigravity CLI Skills</h1>

<p align="center">
  Use Google Antigravity as a subagent in <strong>Claude Code, Codex, OpenCode, or Cursor</strong>.
</p>

<p align="center">
  <a href="SETUP.md">Setup guide</a> ·
  <a href=".agents/skills/antigravity-agent/references/cli-commands.md">CLI reference</a> ·
  <a href="LICENSE">MIT license</a>
</p>

Keep the same delegation workflow when you switch coding agents. With the [`antigravity-agent` skill](.agents/skills/antigravity-agent/SKILL.md), your primary agent hands a review or code change to the local `agy` CLI, then checks the result.

## Demo

![Codex reproduces a shipping fee bug, Antigravity changes the threshold from > to >=, and Codex verifies all three tests pass.](assets/delegation-demo.gif)

Antigravity fixes a one-character bug in `shipping.js`. Codex verifies that free shipping starts at exactly $50. [Download the 16-second replay (MP4)](assets/delegation-demo.mp4)

## Quick start

1. [Install Antigravity CLI](SETUP.md#1-install-and-sign-in-to-antigravity-cli) and run `agy login`.
2. Copy the [skill folder](.agents/skills/antigravity-agent/) into `.agents/skills/` in your project. For Claude Code, use `.claude/skills/`.
3. Start a new session and try a read-only review.

> Use the antigravity-agent skill to review my current diff for regressions. Verify each finding against the code and cite the file and line. Leave files unchanged.

Your primary agent needs local shell access. Delegated tasks use your Antigravity account and quota. [Google's docs MCP](SETUP.md#3-optional-google-documentation-mcp) is optional for troubleshooting.
