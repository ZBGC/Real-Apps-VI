# Install.ps1 - Installs Real Apps VI v1.5.2 (79 Labels via 1,024-slot VISE::_SET_TEXT_LABEL + Auto 10-Language i18n + 48 Native .dgtex Icons, In-App & Wallpapers).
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

function Ensure-ViseTextStoreConfig([string]$viseDir) {
    $iniPath = Join-Path $viseDir 'vise.ini'
    $lines = New-Object System.Collections.Generic.List[string]
    if (Test-Path -LiteralPath $iniPath) { foreach ($ln in (Get-Content -LiteralPath $iniPath)) { [void]$lines.Add([string]$ln) } } else { [void]$lines.Add('[vise]') }
    $inVise = $false; $viseEnd = -1; $hasMax = $false; $hasKib = $false; $changed = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $t = $lines[$i].Trim()
        if ($t -match '^\[(.+)\]$') {
            if ($inVise) { $viseEnd = $i; break }
            if ($Matches[1].ToLower() -eq 'vise') { $inVise = $true }
        } elseif ($inVise) {
            if ($t -match '^text_label_max_overrides\s*=\s*(\d+)') {
                $hasMax = $true
                if ([int]$Matches[1] -lt 1024) { $lines[$i] = 'text_label_max_overrides = 1024'; $changed = $true }
            } elseif ($t -match '^text_label_store_kib\s*=\s*(\d+)') {
                $hasKib = $true
                if ([int]$Matches[1] -lt 1024) { $lines[$i] = 'text_label_store_kib = 1024'; $changed = $true }
            }
        }
    }
    if (-not $inVise) {
        $lines.Insert(0, '[vise]'); $viseEnd = 1; $changed = $true
    } elseif ($viseEnd -lt 0) {
        $viseEnd = $lines.Count
    }
    if (-not $hasKib) { $lines.Insert($viseEnd, 'text_label_store_kib = 1024'); $changed = $true }
    if (-not $hasMax) { $lines.Insert($viseEnd, 'text_label_max_overrides = 1024'); $changed = $true }
    if ($changed) {
        [System.IO.File]::WriteAllLines($iniPath, $lines, (New-Object System.Text.UTF8Encoding($false)))
        Write-Host '  [OK] Configured vise.ini [vise]: text_label_max_overrides = 1024, text_label_store_kib = 1024' -ForegroundColor Cyan
    }
}

function Ensure-TtdbJunction([string]$viseDir) {
    $runnerTtdb = Join-Path $viseDir 'data\ttdb'
    $siblingTtdb = Join-Path (Split-Path -Parent $viseDir) 'game\data\ttdb'
    if ((Test-Path -LiteralPath $runnerTtdb) -or (Test-Path -LiteralPath $siblingTtdb)) { return }
    $gameDir = $null
    $vodkaCfg = Join-Path $env:APPDATA 'app.skuza.vodka\launcher-config.json'
    if (Test-Path -LiteralPath $vodkaCfg) {
        try { $gameDir = (Get-Content -LiteralPath $vodkaCfg -Raw | ConvertFrom-Json).paths.gameDir } catch {}
    }
    if (-not $gameDir -and (Test-Path 'C:\Games\Grand Theft Auto VI\game\data\ttdb')) { $gameDir = 'C:\Games\Grand Theft Auto VI\game' }
    if ($gameDir -and (Test-Path -LiteralPath (Join-Path $gameDir 'data\ttdb'))) {
        New-Item -ItemType Directory -Force -Path (Join-Path $viseDir 'data') | Out-Null
        cmd /c "mklink /J `"$runnerTtdb`" `"$(Join-Path $gameDir 'data\ttdb')`"" | Out-Null
        Write-Host "  [OK] Linked data\ttdb junction for vise-textures.asi" -ForegroundColor Cyan
    }
}

$target = Find-ViseDir $RunnerDir
if (-not $target) {
    $inputDir = Read-Host 'Enter your VISE / VODKA runner folder (the folder with vodka.exe and vise_core.dll)'
    $target = Find-ViseDir $inputDir
    if (-not $target) { throw 'Could not find vise_core.dll and plugins\vise-luau.asi in that folder. Install VISE 0.9.5+ first.' }
}

Write-Host "Installing Real Apps VI v1.5.2 (79 Labels + Auto 10-Language i18n + 48 Native .dgtex Icons, In-App & Wallpapers) into: $target" -ForegroundColor Cyan

# 1. Install Luau scripts
$scriptsDir = Join-Path $target 'scripts'
$libDir = Join-Path $scriptsDir 'lib'
New-Item -ItemType Directory -Force -Path $scriptsDir, $libDir | Out-Null
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'bin\scripts\real_apps_vi.luau') -Destination (Join-Path $scriptsDir 'real_apps_vi.luau') -Force
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'bin\scripts\lib\real_apps_vi_config.luau') -Destination (Join-Path $libDir 'real_apps_vi_config.luau') -Force
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'bin\scripts\lib\real_apps_vi_i18n.luau') -Destination (Join-Path $libDir 'real_apps_vi_i18n.luau') -Force

# Remove legacy picture_bind PNG folder (all 48 icons/inapp/wallpapers now stream natively via .dgtex!)
$oldIcons = Join-Path $scriptsDir 'real_apps_vi_icons'
if (Test-Path -LiteralPath $oldIcons) { Remove-Item -LiteralPath $oldIcons -Recurse -Force }

# 2. Install 48 native .dgtex visual overrides (icons\, inapp\, wallpapers\)
$texSrc = Join-Path $PSScriptRoot 'bin\mods\textures\real-apps'
$texDst = Join-Path $target 'mods\textures\real-apps'
if (Test-Path -LiteralPath $texDst) { Remove-Item -LiteralPath $texDst -Recurse -Force }
New-Item -ItemType Directory -Force -Path $texDst | Out-Null
Copy-Item -Path (Join-Path $texSrc '*') -Destination $texDst -Recurse -Force
$tCnt = (Get-ChildItem -Path $texDst -Recurse -Filter '*.dgtex').Count
Write-Host "  [OK] Installed $tCnt native .dgtex phone visuals (36 icons + 4 in-app + 8 Miami wallpapers; 0 picture_bind slots!)" -ForegroundColor Green

# 3. Configure vise.ini for 1,024-slot dedicated VISE::_SET_TEXT_LABEL store & ensure data\ttdb junction
Ensure-ViseTextStoreConfig $target
Ensure-TtdbJunction $target

# Windows checks every new file the first time a program opens it. The game reads all pictures while it starts, and that
# check made the first start so slow that no picture showed up. Opening them all once here gets it done before the game runs.
$pictures = @([System.IO.Directory]::GetFiles((Join-Path $target 'mods\textures'), '*.dgtex', [System.IO.SearchOption]::AllDirectories))
Write-Host "Preparing $($pictures.Count) pictures, so the game shows them on the first start (can take a minute) ..." -ForegroundColor Cyan
$workers = [runspacefactory]::CreateRunspacePool(1, 4); $workers.Open()
$jobs = foreach ($part in 0..3) {
    $ps = [powershell]::Create(); $ps.RunspacePool = $workers
    [void]$ps.AddScript({ param($all, $part) for ($i = $part; $i -lt $all.Count; $i += 4) { try { [void][System.IO.File]::ReadAllBytes($all[$i]) } catch {} } }).AddArgument($pictures).AddArgument($part)
    [pscustomobject]@{ Shell = $ps; Handle = $ps.BeginInvoke() }
}
foreach ($job in $jobs) { [void]$job.Shell.EndInvoke($job.Handle); $job.Shell.Dispose() }
$workers.Close()
Write-Host '  [OK] Pictures ready' -ForegroundColor Green

Write-Host 'Done! Start GTA VI and check vise.log for "[RealAppsVI] v1.4.0 loaded: 79 app label(s) overridden (79 native, 0 gameui, 0 failed)".' -ForegroundColor Green
