# Antigravity CLI commands

Run these from the target repository or worktree.

| Command | Use |
| --- | --- |
| `agy --version` | Check the installed version |
| `agy login --status` | Check sign-in. If signed out, have the user run `agy login` |
| `agy models` | List model IDs available to the account |
| `agy usage` | Check quota before a long run |
| `agy --help` or `agy help <subcommand>` | Check flags in the installed CLI |

On Windows, if `agy` is missing from PATH, check `%LOCALAPPDATA%\agy\bin\agy.exe`.

## Delegate and resume

Use the CLI directly from the target repository on any supported platform.

```sh
agy -p "Review src/cache.py for stale reads. Cite file and line." --mode plan --sandbox --print-timeout 5m --output-format json
```

Windows users can use the PowerShell wrapper with the absolute path to the skill directory.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "<skill-path>\scripts\delegate.ps1" -Prompt "Review src/cache.py for stale reads. Cite file and line." -Mode plan -Sandbox -Timeout 5m
```

Use `--mode accept-edits` (`-Mode accept-edits` in the wrapper) for authorized
workspace edits. Choose a model ID from `agy models` and omit the effort
override if the model ID already includes it. For a follow-up, reuse the
working directory and pass `--conversation <id>` (`-Conversation <id>` in
the wrapper).

Check stderr for denied actions even if the run exits successfully. The JSON
response includes `conversation_id` when a conversation was created.

## Troubleshooting and additional CLI details

Use the `google-developer-knowledge` MCP server when a local command fails or
the local reference and help are insufficient. Call `search_documents` with
“Antigravity CLI” and the failing command, error, or feature. Prefer results
from `antigravity.google`. Use `get_documents` with the returned document ID
if you need the full page. If MCP is unavailable or has no relevant result,
open the [CLI reference](https://antigravity.google/docs/cli/reference/) or
[headless guide](https://antigravity.google/docs/cli/headless/) directly.

