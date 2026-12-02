param(
    [switch]$WithAgentsMd
)

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

function Install-Direct {
    $targets = @(
        (Join-Path $HOME ".claude\skills"),
        (Join-Path $HOME ".codex\skills"),
        (Join-Path $HOME ".cursor\skills")
    )
    $installed = 0
    foreach ($base in $targets) {
        $parent = Split-Path -Parent $base
        if (Test-Path $parent) {
            $dest = Join-Path $base "workflow"
            New-Item -ItemType Directory -Force -Path $dest | Out-Null
            Copy-Item -Force (Join-Path $ScriptDir "SKILL.md") (Join-Path $dest "SKILL.md")
            $refsDest = Join-Path $dest "references"
            if (Test-Path $refsDest) { Remove-Item -Recurse -Force $refsDest }
            Copy-Item -Recurse -Force (Join-Path $ScriptDir "references") $refsDest
            Write-Host "Installed workflow skill -> $dest"
            $installed++
        }
    }
    if ($installed -eq 0) {
        $dest = Join-Path $HOME ".claude\skills\workflow"
        New-Item -ItemType Directory -Force -Path $dest | Out-Null
        Copy-Item -Force (Join-Path $ScriptDir "SKILL.md") (Join-Path $dest "SKILL.md")
        Copy-Item -Recurse -Force (Join-Path $ScriptDir "references") (Join-Path $dest "references")
        Write-Host "Installed workflow skill -> $dest"
    }
}

if (Get-Command skillshare -ErrorAction SilentlyContinue) {
    Write-Host "Skillshare detected — installing from local folder..."
    skillshare install $ScriptDir --name workflow --force
    skillshare sync
} else {
    Write-Host "Skillshare not found — installing directly into detected agent skill folders..."
    Install-Direct
}

if ($WithAgentsMd) {
    $codexDir = Join-Path $HOME ".codex"
    $claudeDir = Join-Path $HOME ".claude"
    New-Item -ItemType Directory -Force -Path $codexDir, $claudeDir | Out-Null

    $agentsDest = Join-Path $codexDir "AGENTS.md"
    if (Test-Path $agentsDest) {
        Write-Host "Skipped $agentsDest (already exists)."
    } else {
        Copy-Item (Join-Path $ScriptDir "templates\AGENTS.md") $agentsDest
        Write-Host "Installed starter AGENTS.md -> $agentsDest"
    }

    $claudeMd = Join-Path $claudeDir "CLAUDE.md"
    if (-not (Test-Path $claudeMd)) {
        Set-Content -Path $claudeMd -Value "@~/.codex/AGENTS.md"
        Write-Host "Created $claudeMd importing ~/.codex/AGENTS.md"
    }
}

Write-Host 'Done! Try: "Use workflow Stage 1 (Research) for <your app idea>."'
