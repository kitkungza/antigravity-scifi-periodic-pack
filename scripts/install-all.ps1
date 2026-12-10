param(
    [switch]$NoStartup,
    [switch]$SkipSidecar
)

$ErrorActionPreference = 'Stop'

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Split-Path -Parent $ScriptDir
$CliExe = Join-Path $RepoRoot 'target\release\agy-theme.exe'
$DaemonExe = Join-Path $RepoRoot 'target\release\agy-theme-daemon.exe'

Write-Host "======================================================================" -ForegroundColor Cyan
Write-Host "  Antigravity Sci-Fi + Periodic Table All-in-One Pack Installer" -ForegroundColor Cyan
Write-Host "======================================================================" -ForegroundColor Cyan
Write-Host ""

# 1. Ensure Rust binaries exist (Release ZIP already ships pre-built .exe!)
if (-not (Test-Path $CliExe) -or -not (Test-Path $DaemonExe)) {
    $CargoCmd = Get-Command cargo -ErrorAction SilentlyContinue
    if (-not $CargoCmd) {
        Write-Host "[!] Pre-built binaries not found and Rust (cargo) is not installed." -ForegroundColor Red
        Write-Host "    Please download the Release ZIP (includes .exe) from GitHub Releases," -ForegroundColor Yellow
        Write-Host "    or install Rust from https://rustup.rs and re-run INSTALL.bat." -ForegroundColor Yellow
        exit 1
    }
    Write-Host "[1/3] Building Rust release binaries (cargo build --release)..." -ForegroundColor Cyan
    Push-Location $RepoRoot
    try {
        & $CargoCmd.Source build --release
        if ($LASTEXITCODE -ne 0) { throw "cargo build --release failed." }
    } finally {
        Pop-Location
    }
} else {
    Write-Host "[1/3] Found pre-built native Rust binaries (no compiler needed!)." -ForegroundColor Green
}

# 2. Build payload & install Theme Daemon + Shortcuts + Auto-start
Write-Host "[2/3] Installing Theme Engine, Boot HUD (Akari Sci-Fi + Pixabay SFX), and Inline Periodic Picker..." -ForegroundColor Cyan
& $CliExe --root $RepoRoot build
if ($LASTEXITCODE -ne 0) { throw "agy-theme build failed." }

$InstallArgs = @('--root', $RepoRoot, 'install')
if ($NoStartup) { $InstallArgs += '--no-startup' }
& $CliExe @InstallArgs
if ($LASTEXITCODE -ne 0) { throw "agy-theme install failed." }

# 3. Install bundled Elements Sidecar Plugin
if (-not $SkipSidecar) {
    $SrcPlugin = Join-Path $RepoRoot 'plugins\antigravity-elements'
    if (Test-Path $SrcPlugin) {
        Write-Host "[3/3] Installing Elements Sidecar Plugin..." -ForegroundColor Cyan
        $NodeCmd = Get-Command node -ErrorAction SilentlyContinue
        if (-not $NodeCmd) {
            Write-Host "  [!] Node.js not found in PATH — skipping Elements Sidecar (Theme + Inline Periodic Picker still work 100%!)." -ForegroundColor Yellow
            Write-Host "      Install Node.js 22+ from https://nodejs.org/ and re-run INSTALL.bat if you also want the Sidecar panel." -ForegroundColor Yellow
        } else {
            $TargetPlugin = Join-Path $env:USERPROFILE '.gemini\config\plugins\antigravity-elements'
            New-Item -ItemType Directory -Force -Path $TargetPlugin | Out-Null
            foreach ($item in @('plugin.json', 'README.md', 'assets', 'docs', 'sidecars')) {
                $src = Join-Path $SrcPlugin $item
                $dst = Join-Path $TargetPlugin $item
                if (Test-Path $src) {
                    if (Test-Path $dst) { Remove-Item $dst -Recurse -Force -ErrorAction SilentlyContinue }
                    Copy-Item $src $dst -Recurse -Force
                }
            }
            $ScPath = Join-Path $TargetPlugin 'sidecars\periodic_table\sidecar.json'
            if (Test-Path $ScPath) {
                $sc = Get-Content $ScPath -Raw -Encoding UTF8 | ConvertFrom-Json
                $sc.command = $NodeCmd.Source
                [System.IO.File]::WriteAllText($ScPath, (($sc | ConvertTo-Json -Depth 10) + "`n"), (New-Object System.Text.UTF8Encoding($false)))
            }
            Write-Host "  Installed Elements Sidecar -> $TargetPlugin" -ForegroundColor Green
        }
    }
}

Write-Host ""
Write-Host "=== Current Status ===" -ForegroundColor Cyan
& $CliExe --root $RepoRoot status

Write-Host ""
Write-Host "======================================================================" -ForegroundColor Green
Write-Host "  INSTALLATION COMPLETE! / ติดตั้งเสร็จสมบูรณ์!" -ForegroundColor Green
Write-Host "======================================================================" -ForegroundColor Green
Write-Host "Next steps / ขั้นตอนถัดไป:" -ForegroundColor Yellow
Write-Host "  1. Quit Antigravity completely (Right-click System Tray icon -> Quit)"
Write-Host "     ปิด Antigravity ให้สนิท (คลิกขวาไอคอนมุมขวาล่าง -> Quit)"
Write-Host "  2. Reopen Antigravity from Desktop / Start Menu / Taskbar shortcut"
Write-Host "     เปิด Antigravity ใหม่จากไอคอนบน Desktop / Start Menu / Taskbar"
Write-Host "  3. Click 'Custom theme' on the left sidebar to customize SFX, voices, and your Operator name!"
Write-Host "     กดปุ่ม 'Custom theme' ด้านซ้ายเพื่อปรับเสียง เปลี่ยนชื่อ หรือเปลี่ยนวอลเปเปอร์ได้ทันที!"
Write-Host ""
