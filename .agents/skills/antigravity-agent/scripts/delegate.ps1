<#
Delegate a task to the Antigravity CLI (agy) from another coding agent.

Runs agy in headless (print) mode with JSON output, checks authentication
first, and prints the response text on stdout. The conversation ID and token
usage go to stderr so stdout stays clean for capture.

Usage:
  powershell -File delegate.ps1 -Prompt "Add docstrings to src/api.py"
  powershell -File delegate.ps1 -Prompt "Review src/cache.py" -Mode plan -Sandbox
  powershell -File delegate.ps1 -Prompt "Continue the cache module" -Conversation <id>
  powershell -File delegate.ps1 -Prompt "List the steps" -RawJson   # full JSON envelope

Exit codes: 0 = the run completed with status SUCCESS; 1 = agy failed
(unknown model, bad conversation ID, no response); 2 = local preflight
failure (agy missing or not signed in); 3 = print timeout (the response is
partial, but the conversation was still created and is resumable via
-Conversation). A run with soft-denied tool permissions still exits 0 —
check the stderr notice and verify the work yourself; do not treat a clean
exit as proof the task succeeded.
#>
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Prompt,

    # Model slug. Run `agy models` to list what the account can use.
    [string]$Model,

    # Reasoning effort. `none` skips thinking where supported.
    [ValidateSet('', 'none', 'low', 'medium', 'high', 'xhigh', 'max')]
    [string]$Effort,

    # Execution mode. Omit to use the account default (auto, else default).
    [ValidateSet('', 'accept-edits', 'auto', 'plan')]
    [string]$Mode,

    # Resume a previous conversation by its ID.
    [string]$Conversation,

    # Continue the most recent conversation in this workspace.
    [switch]$ContinueLatest,

    # Inline JSON schema string, path to a .json schema file, or a primitive
    # type name (string, number, integer, boolean). Inline JSON is written to
    # a temp file because PowerShell 5.1 and cmd strip quotes from inline JSON.
    [string]$JsonSchema,

    # Time limit for the run, passed to --print-timeout. '0' = no limit.
    [string]$Timeout = '15m',

    # Run agy with terminal sandbox restrictions enabled.
    [switch]$Sandbox,

    # Extra directories to add to the agy workspace (repeatable).
    [string[]]$AddDir,

    # Print the full JSON envelope instead of the response text.
    [switch]$RawJson
)

# --- Locate agy (installed by default at %LOCALAPPDATA%\agy\bin) ------------
$agyPath = $null
$cmd = Get-Command agy -ErrorAction SilentlyContinue
if ($cmd) {
    $agyPath = $cmd.Source
} else {
    $fallback = Join-Path $env:LOCALAPPDATA 'agy\bin\agy.exe'
    if (Test-Path $fallback) { $agyPath = $fallback }
}
if (-not $agyPath) {
    [Console]::Error.WriteLine("delegate.ps1: agy not found on PATH or at %LOCALAPPDATA%\agy\bin.")
    [Console]::Error.WriteLine("Install it: irm https://antigravity.google/cli/install.ps1 | iex")
    exit 2
}

# --- Preflight: headless runs use cached credentials ------------------------
& $agyPath login --status *> $null
if ($LASTEXITCODE -ne 0) {
    [Console]::Error.WriteLine("delegate.ps1: not signed in to Antigravity. Headless runs reuse cached credentials.")
    [Console]::Error.WriteLine("Sign in once interactively (run 'agy login'), then retry.")
    exit 2
}

# --- Build the argument list ------------------------------------------------
$argList = @('-p', $Prompt, '--output-format', 'json')
if ($Model)          { $argList += @('--model', $Model) }
if ($Effort)          { $argList += @('--effort', $Effort) }
if ($Mode)            { $argList += @('--mode', $Mode) }
if ($Conversation)    { $argList += @('--conversation', $Conversation) }
if ($ContinueLatest)  { $argList += @('-c') }
if ($Sandbox)         { $argList += @('--sandbox') }
foreach ($dir in $AddDir) { $argList += @('--add-dir', $dir) }
if ($Timeout)         { $argList += @('--print-timeout', $Timeout) }

if ($JsonSchema) {
    if (Test-Path $JsonSchema) {
        $argList += @('--json-schema', $JsonSchema)
    } elseif ($JsonSchema.TrimStart().StartsWith('{')) {
        # PowerShell 5.1 and cmd strip quotes from inline JSON, so write it
        # to a file and pass the path (per the Antigravity headless docs).
        $schemaFile = Join-Path ([System.IO.Path]::GetTempPath()) ("agy-schema-" + [guid]::NewGuid().ToString() + ".json")
        Set-Content -Path $schemaFile -Value $JsonSchema -Encoding UTF8
        $argList += @('--json-schema', $schemaFile)
    } else {
        # Primitive type name: string, number, integer, boolean.
        $argList += @('--json-schema', $JsonSchema)
    }
}

# --- Run ---------------------------------------------------------------------
$stdout = & $agyPath @argList
$exitCode = $LASTEXITCODE
$raw = if ($stdout) { $stdout -join "`n" } else { '' }

$envelope = $null
if ($raw) {
    try { $envelope = $raw | ConvertFrom-Json } catch { $envelope = $null }
}

if ($exitCode -eq 0 -and ($null -eq $envelope -or $envelope.status -ne 'SUCCESS')) {
    $exitCode = 1
}

if ($envelope.conversation_id -and (-not $RawJson -or $exitCode -ne 0)) {
    [Console]::Error.WriteLine("conversation_id: " + $envelope.conversation_id)
}

if ($RawJson) {
    if ($raw) { $raw }
    exit $exitCode
}

# --- Interpret the envelope --------------------------------------------------
if ($exitCode -eq 0 -and $envelope -and $envelope.status -eq 'SUCCESS') {
    if ($envelope.PSObject.Properties['response']) { $envelope.response }
    if ($envelope.PSObject.Properties['usage'] -and $envelope.usage) {
        [Console]::Error.WriteLine(("usage: input={0} output={1} thinking={2} total={3}" -f `
            $envelope.usage.input_tokens, $envelope.usage.output_tokens, `
            $envelope.usage.thinking_tokens, $envelope.usage.total_tokens))
    }
    exit 0
}

# Failure: surface whatever the CLI told us.
if ($envelope) {
    if ($envelope.PSObject.Properties['error'] -and $envelope.error) {
        $err = $envelope.error
        if ($err -is [string]) {
            [Console]::Error.WriteLine("delegate.ps1: agy failed (status=" + $envelope.status + "): " + $err)
        } else {
            [Console]::Error.WriteLine("delegate.ps1: agy failed (status=" + $envelope.status + "): " + ($err | ConvertTo-Json -Compress))
        }
    } else {
        [Console]::Error.WriteLine("delegate.ps1: agy failed (status=" + $envelope.status + ").")
    }
} elseif ($raw) {
    [Console]::Error.WriteLine("delegate.ps1: agy produced non-JSON output:")
    [Console]::Error.WriteLine($raw)
} else {
    [Console]::Error.WriteLine("delegate.ps1: agy exited " + $exitCode + " with no output. See stderr above for diagnostics.")
}
exit $exitCode
