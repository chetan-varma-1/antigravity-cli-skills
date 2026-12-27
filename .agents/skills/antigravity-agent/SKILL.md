---
name: antigravity-agent
description: Delegate a scoped coding task or review from your primary coding agent to the local Google Antigravity CLI (agy), or resume a delegated run.
---

# Delegate to Antigravity

The primary coding agent selects the task and verifies the result. Antigravity executes it through the local CLI.

1. **Scope the task.** Give Antigravity one bounded task, the repository or worktree, the files it may touch, and what to check.
2. **Use the local commands first.** Follow the [command reference](references/cli-commands.md). Check access with `agy login --status`. If a command fails or local help lacks detail, use `search_documents` from the `google-developer-knowledge` MCP server. Include the Antigravity CLI command or feature and any relevant error text. Use results from `antigravity.google` to diagnose the issue and retry when appropriate. Follow the [troubleshooting reference](references/cli-commands.md#troubleshooting-and-additional-cli-details) for full pages and fallback links.
3. **Choose model and permissions.** Use `agy models` when choosing a model. Prefer low effort for straightforward work and higher effort for complex tasks. Check `agy usage` before long runs. Use `plan` for read-only work and `accept-edits` for authorized edits. Use `auto` only for authorized autonomous commands. Enable the sandbox and never use `--dangerously-skip-permissions`.
4. **Run and verify.** From the target repository, use the [direct CLI command](references/cli-commands.md#delegate-and-resume) or the [Windows PowerShell wrapper](scripts/delegate.ps1) with an explicit mode and finite timeout. Check the response and stderr for errors or denied actions. Inspect the diff or verify the review findings yourself, run focused checks, and report the result. Save the conversation ID for follow-ups.

