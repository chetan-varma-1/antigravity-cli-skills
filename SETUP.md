# Setup

## 1. Install and sign in to Antigravity CLI

You need a coding agent with local shell access and a working `agy` installation on the same machine. Use the official [Antigravity CLI installation guide](https://antigravity.google/docs/getting-started/?tab=cli) for platform requirements and installer details.

On Windows, run the official installer in PowerShell.

```powershell
irm https://antigravity.google/cli/install.ps1 | iex
```

On macOS or Linux, run the official shell installer.

```sh
curl -fsSL https://antigravity.google/cli/install.sh | bash
```

Open a fresh terminal, verify the binary, and complete sign-in.

```sh
agy --version
agy login
agy login --status
```

## 2. Install the skill in your project

Copy the entire [antigravity-agent](.agents/skills/antigravity-agent/) folder into your project using the location for your primary agent. Keep `SKILL.md`, `references/`, and `scripts/` together.

| Primary agent | Project folder for the skill |
| --- | --- |
| Codex | `.agents/skills/antigravity-agent/` · [Docs](https://developers.openai.com/api/reference/cli) |
| Claude Code | `.claude/skills/antigravity-agent/` · [Docs](https://code.claude.com/docs/en/skills) |
| OpenCode | `.agents/skills/antigravity-agent/` or `.opencode/skills/antigravity-agent/` · [Docs](https://opencode.ai/docs/skills/) |
| Cursor / Grok Build editor | `.agents/skills/antigravity-agent/` or `.cursor/skills/antigravity-agent/` · [Docs](https://docs.grok.com/build/agents-window/skills#skill-directories) |

Start a new session from the target project and ask your agent to use the `antigravity-agent` skill. You can test the CLI directly from that project first.

```sh
agy -p "Reply with AGY_READY. Do not read or change project files." --mode plan --sandbox --print-timeout 1m --output-format json
```

See the [command reference](.agents/skills/antigravity-agent/references/cli-commands.md) for model selection, resuming conversations, and the optional Windows PowerShell wrapper.

## 3. Optional Google documentation MCP

Configure **Google Developer Knowledge MCP** in your primary coding agent. It includes the official Antigravity CLI docs. The skill starts with local commands and consults MCP when a command fails or local help lacks detail. [Google's MCP setup guide](https://developers.google.com/knowledge/mcp)

For Codex, add this entry to `~/.codex/config.toml`.

```toml
[mcp_servers.google-developer-knowledge]
url = "https://developerknowledge.googleapis.com/mcp"
```

Run `codex mcp list` and open a new Codex session. Ask it to use `search_documents` to find the Antigravity CLI headless mode guide, then use `get_documents` to open the result. Public document search and retrieval work without credentials, subject to shared rate limits.

For other agents, configure the same URL as a remote Streamable HTTP MCP server using the agent's MCP settings. If the server is unavailable, use the official [CLI reference](https://antigravity.google/docs/cli/reference/) and [headless mode guide](https://antigravity.google/docs/cli/headless/) directly.
