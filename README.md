<p align="center">
  <img src="./assets/antigravity-skills-logo.png" alt="Antigravity CLI Skills logo" width="184">
</p>

<h1 align="center">Antigravity CLI Skills</h1>

<p align="center">
  Use Google Antigravity as a subagent in <strong>Claude Code, Codex, OpenCode, or Cursor</strong>.
</p>

<p align="center">
  <a href="SETUP.md">Setup guide</a> ·
  <a href=".agents/skills/antigravity-agent/references/cli-commands.md">CLI reference</a> ·
  <a href=".agents/skills/antigravity-agent/scripts/delegate.ps1">PowerShell wrapper</a> ·
  <a href="LICENSE">MIT license</a>
</p>

## How it works

Keep the same delegation workflow when you switch coding agents. With the [`antigravity-agent` skill](.agents/skills/antigravity-agent/SKILL.md), your primary agent hands a review or code change to the local `agy` CLI, then checks the result.

![Claude Code, Codex, OpenCode or Cursor uses the skill to scope a task for Antigravity CLI. The diff or findings return to the primary agent for verification.](assets/delegation-workflow.svg)

## Demo · Antigravity writes the fix, Claude reviews it

> Use antigravity-agent to fix free shipping on orders of $50 or more. Let Antigravity edit shipping.js. You review the diff and run tests.

![Illustrated Claude Code session showing Antigravity fixing the shipping threshold and Claude reviewing the diff and running three passing tests.](assets/delegation-demo.gif)

This illustrated Claude Code session uses the diff and test results from a real Antigravity run. [Download the 18-second demo (MP4)](assets/delegation-demo.mp4)

## Quick start

1. [Install Antigravity CLI](SETUP.md#1-install-and-sign-in-to-antigravity-cli) and run `agy login`.
2. Copy the [skill folder](.agents/skills/antigravity-agent/) into `.agents/skills/` in your project. For Claude Code, use `.claude/skills/`.
3. Start a new session and try a read-only review.

> Use the antigravity-agent skill to review my current diff for regressions. Verify each finding against the code and cite the file and line. Leave files unchanged.

Your primary agent needs local shell access. Delegated tasks use your Antigravity account and quota. [Google's docs MCP](SETUP.md#3-optional-google-documentation-mcp) is optional for troubleshooting.

For similar delegation skills targeting other CLIs (including Claude Code), see [delegate-skills](https://github.com/amElnagdy/delegate-skills).
