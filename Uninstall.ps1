# Uninstall.ps1 - Removes Real Apps VI from a VISE 0.9.5+ runner folder.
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
            if (Test-Path -LiteralPath (Join-Path $d 'vise_core.dll')) {
                return (Resolve-Path -LiteralPath $d).Path
            }
        }
    }
    return $null
}

$target = Find-ViseDir $RunnerDir
if (-not $target) {
    $inputDir = Read-Host 'Enter your VISE / VODKA runner folder'
    $target = Find-ViseDir $inputDir
    if (-not $target) { throw 'Could not find vise_core.dll in that folder.' }
}

$files = @(
    (Join-Path $target 'scripts\real_apps_vi.luau'),
    (Join-Path $target 'scripts\lib\real_apps_vi_config.luau'),
    (Join-Path $target 'scripts\lib\real_apps_vi_i18n.luau')
)
foreach ($f in $files) {
    if (Test-Path -LiteralPath $f) {
        Remove-Item -LiteralPath $f -Force
        Write-Host "Removed $f"
    }
}
foreach ($dirRel in @('scripts\real_apps_vi_icons', 'mods\textures\real-apps')) {
    $d = Join-Path $target $dirRel
    if (Test-Path -LiteralPath $d) {
        Remove-Item -LiteralPath $d -Recurse -Force
        Write-Host "Removed $d"
    }
}
Write-Host 'Real Apps VI uninstalled cleanly.' -ForegroundColor Green
