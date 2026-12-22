# Install.ps1 - Installs Real Apps VI v1.3.0 into a VISE 0.9.5+ runner folder (VODKA / larp / VIctory).
[CmdletBinding()]
param([string]$RunnerDir)
$ErrorActionPreference = 'Stop'

function Find-ViseDir([string]$hint) {
    $candidates = @()
    if ($hint) { $candidates += $hint }
    $vodkaCfg = Join-Path $env:APPDATA 'app.skuza.vodka\launcher-config.json'
    if (Test-Path -LiteralPath $vodkaCfg) {
        try {
            $exe = (Get-Content -LiteralPath $vodkaCfg -Raw | ConvertFrom-Json).paths.larpExe
            if ($exe) { $candidates += (Split-Path -Parent $exe) }
        } catch {}
    }
    $candidates += (Join-Path $env:LOCALAPPDATA 'VODKA')
    foreach ($c in $candidates) {
        if (-not $c) { continue }
        foreach ($d in @($c, (Join-Path $c 'bin'))) {
            if ((Test-Path -LiteralPath (Join-Path $d 'vise_core.dll')) -and (Test-Path -LiteralPath (Join-Path $d 'plugins\vise-luau.asi'))) {
                return (Resolve-Path -LiteralPath $d).Path
            }
        }
    }
    return $null
}

$target = Find-ViseDir $RunnerDir
if (-not $target) {
    $inputDir = Read-Host 'Enter your VISE / VODKA runner folder (the folder with vodka.exe and vise_core.dll)'
    $target = Find-ViseDir $inputDir
    if (-not $target) {
        throw 'Could not find vise_core.dll and plugins\vise-luau.asi in that folder. Install VISE 0.9.5+ first.'
    }
}

Write-Host "Installing Real Apps VI v1.3.0 into: $target"
$scriptsDir = Join-Path $target 'scripts'
$libDir = Join-Path $scriptsDir 'lib'
$iconsDir = Join-Path $scriptsDir 'real_apps_vi_icons'
New-Item -ItemType Directory -Force -Path $scriptsDir, $libDir, $iconsDir | Out-Null

Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'bin\scripts\real_apps_vi.luau') -Destination (Join-Path $scriptsDir 'real_apps_vi.luau') -Force
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'bin\scripts\lib\real_apps_vi_config.luau') -Destination (Join-Path $libDir 'real_apps_vi_config.luau') -Force
Copy-Item -Path (Join-Path $PSScriptRoot 'bin\scripts\real_apps_vi_icons\*.png') -Destination $iconsDir -Force

Write-Host 'Done! Start GTA VI and check vise.log for "[RealAppsVI] v1.3.0 loaded", icons, in-app branding & Miami wallpapers.' -ForegroundColor Green
