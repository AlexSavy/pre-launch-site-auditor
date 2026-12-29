<#
.SYNOPSIS
    Installs pre-launch-site-auditor for Claude Code and/or Antigravity on Windows.
.EXAMPLE
    .\install.ps1
    .\install.ps1 -Target antigravity
    .\install.ps1 -Target both
#>
param(
    [ValidateSet("claude", "antigravity", "both")]
    [string]$Target = "claude"
)

$ErrorActionPreference = "Stop"
$SkillName = "pre-launch-site-auditor"
$SourceDir = $PSScriptRoot

function Install-SkillTo([string]$DestDir) {
    if (Test-Path $DestDir) {
        Remove-Item -Recurse -Force $DestDir
    }
    New-Item -ItemType Directory -Force -Path $DestDir | Out-Null
    Get-ChildItem -Path $SourceDir -Force | Where-Object {
        $_.Name -notin @(".git", "__pycache__")
    } | ForEach-Object {
        Copy-Item -Recurse -Force $_.FullName -Destination (Join-Path $DestDir $_.Name)
    }
    Write-Host "Installed $SkillName -> $DestDir" -ForegroundColor Green
}

if ($Target -eq "claude" -or $Target -eq "both") {
    Install-SkillTo (Join-Path $env:USERPROFILE ".claude\skills\$SkillName")
}
if ($Target -eq "antigravity" -or $Target -eq "both") {
    Install-SkillTo (Join-Path $env:USERPROFILE ".gemini\config\skills\$SkillName")
}

Write-Host "Done! Repo: https://github.com/AlexSavy/$SkillName" -ForegroundColor Cyan
