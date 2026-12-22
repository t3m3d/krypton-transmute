# Krypton Transmute — Windows ARM64 port preflight.
# This script diagnoses the host and toolchain; it does not build or install.
$ErrorActionPreference = "Stop"

function Write-Check([string]$Name, [bool]$Ok, [string]$Detail) {
    $mark = if ($Ok) { "[PASS]" } else { "[BLOCK]" }
    $color = if ($Ok) { "Green" } else { "Yellow" }
    Write-Host "$mark $Name — $Detail" -ForegroundColor $color
}

$nativeArch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
$isArm64 = $nativeArch -eq "Arm64"
Write-Check "Native host architecture" $isArm64 "Detected $nativeArch; Windows ARM64 is required for native validation."

$ps = $PSVersionTable.PSVersion.ToString()
Write-Check "PowerShell" ($PSVersionTable.PSVersion.Major -ge 5) "PowerShell $ps"

$python = Get-Command python -ErrorAction SilentlyContinue
if ($python) {
    $pyArch = & python -c "import platform; print(platform.machine())" 2>$null
    Write-Check "Python runtime" ($pyArch -match "ARM64|aarch64") "python=$($python.Source); architecture=$pyArch"
} else {
    Write-Check "Python runtime" $false "Python 3 not found. Toolbox conversion currently depends on src/toolkit.py."
}

$kcc = Get-Command kcc -ErrorAction SilentlyContinue
if ($kcc) {
    $version = & kcc --version 2>&1 | Select-Object -First 1
    Write-Check "Krypton compiler present" $true "$($kcc.Source); $version"
} else {
    Write-Check "Krypton compiler present" $false "kcc not found on PATH. A Windows ARM64-capable driver is required."
}

$ffmpeg = Get-Command ffmpeg -ErrorAction SilentlyContinue
Write-Check "Optional FFmpeg provider" ([bool]$ffmpeg) $(if ($ffmpeg) { $ffmpeg.Source } else { "Not installed; MKV/WebM and extra codecs must remain unavailable." })

$repoRoot = Split-Path -Parent $PSScriptRoot
$required = @("src\transmute.ks", "src\engine.ks", "src\toolkit.py")
foreach ($relative in $required) {
    $exists = Test-Path (Join-Path $repoRoot $relative)
    Write-Check "Source: $relative" $exists $(if ($exists) { "found" } else { "missing" })
}

Write-Host ""
Write-Host "Preflight only. A successful preflight does not mean the Windows ARM64 port is built."
Write-Host "See windows\README.md for required backend, GUI, compiler, and release gates."
