# Behavioral check with a fake CLI. No model calls.
$ErrorActionPreference = 'Stop'
$wrapper = Join-Path $PSScriptRoot 'claude-worker.ps1'
$pwsh = (Get-Process -Id $PID).Path
$root = Join-Path ([IO.Path]::GetTempPath()) ('test-claude-worker-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $root | Out-Null
$task = Join-Path $root 'task.txt'
$fake = Join-Path $root 'fake-claude'

try {
    Set-Content -LiteralPath $task -Value 'Fictitious test task'
    $argsList = @('-NoProfile', '-File', $wrapper, '-TaskFile', $task, '-Workspace', $root)
    if ($IsLinux) {
        [IO.File]::WriteAllText($fake, "#!/bin/sh`nprintf '%s\n' `"`$@`"`ncat >/dev/null`n")
        chmod +x $fake
        $argsList += @('-ClaudeExecutable', $fake)
        $actual = & $pwsh @argsList
        if ($LASTEXITCODE -ne 0 -or $actual -contains '--max-turns') {
            throw "Unexpected default CLI turn limit: $($actual -join ' ')"
        }
        $actual = & $pwsh @argsList -MaxTurns 12
        $index = [array]::IndexOf($actual, '--max-turns')
        if ($LASTEXITCODE -ne 0 -or $index -lt 0 -or $actual[$index + 1] -ne '12') {
            throw 'Explicit turn limit was not forwarded.'
        }
        foreach ($flag in @('--restricted', '--strict-mcp-config', '--disallowedTools', 'dontAsk')) {
            if ($actual -notcontains $flag) { throw "Missing protection: $flag" }
        }
    }
    else {
        $argsList += @('-ClaudeExecutable', $pwsh)
    }
    $actual = & $pwsh @argsList -DryRun | ConvertFrom-Json
    if ($LASTEXITCODE -ne 0 -or $null -ne $actual.maxTurns -or $actual.timeoutSeconds -ne 180) {
        throw 'DryRun should show no default turn limit and a 180s process timeout.'
    }
    $actual = & $pwsh @argsList -MaxTurns 12 -DryRun | ConvertFrom-Json
    if ($LASTEXITCODE -ne 0 -or $actual.maxTurns -ne 12) { throw 'DryRun did not show explicit limit.' }
    Write-Output 'OK: optional turn limit, existing timeout, no model calls'
}
finally {
    Remove-Item -LiteralPath $task, $fake -ErrorAction SilentlyContinue
    [IO.Directory]::Delete($root)
}
