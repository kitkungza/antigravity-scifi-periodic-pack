$ErrorActionPreference = 'Stop'

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Split-Path -Parent $ScriptDir
$CliExe = Join-Path $RepoRoot 'target\release\agy-theme.exe'

Write-Host "======================================================================" -ForegroundColor Yellow
Write-Host "  Uninstalling Antigravity Sci-Fi + Periodic Table Pack..." -ForegroundColor Yellow
Write-Host "======================================================================" -ForegroundColor Yellow

if (Test-Path $CliExe) {
    & $CliExe --root $RepoRoot uninstall
} else {
    Write-Host "[!] agy-theme.exe not found; skipping daemon uninstall." -ForegroundColor DarkYellow
}

$TargetPlugin = Join-Path $env:USERPROFILE '.gemini\config\plugins\antigravity-elements'
if (Test-Path $TargetPlugin) {
    Remove-Item $TargetPlugin -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "[uninstall] Removed Elements Sidecar plugin: $TargetPlugin" -ForegroundColor Green
}

Write-Host ""
Write-Host "Uninstall complete! Restart Antigravity to restore the default UI." -ForegroundColor Green
