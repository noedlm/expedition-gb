# Build expedition-gb.gb using GBDK-2020 lcc (no GNU Make required on Windows).
# Prerequisites: set GBDK_HOME or GBDKDIR to the folder that contains bin\lcc.exe
#
#   PS> $env:GBDK_HOME = "C:\path\to\gbdk-2020"
#   PS> .\build.ps1

param(
    [switch]$Clean
)

$ErrorActionPreference = "Stop"

$root = $PSScriptRoot
$romName = "expedition-gb.gb"
$romPath = Join-Path $root $romName

$gbdk = $env:GBDK_HOME
if (-not $gbdk) { $gbdk = $env:GBDKDIR }
if (-not $gbdk) {
    Write-Error "Set GBDK_HOME or GBDKDIR to your GBDK-2020 root (folder containing bin\lcc.exe)."
}

$lcc = Join-Path $gbdk "bin\lcc.exe"
if (-not (Test-Path $lcc)) {
    $lcc = Join-Path $gbdk "bin/lcc.exe"
}
if (-not (Test-Path $lcc)) {
    Write-Error "lcc.exe not found under: $gbdk\bin\"
}

if ($Clean) {
    Get-ChildItem -Path $root -Include *.gb,*.ihx,*.map,*.noi,*.sym,*.lst,*.o,*.adb -Recurse -ErrorAction SilentlyContinue |
        Remove-Item -Force -ErrorAction SilentlyContinue
    if (Test-Path $romPath) { Remove-Item $romPath -Force }
    Write-Host "Cleaned build artifacts."
    exit 0
}

$main = Join-Path $root "src\main.c"
if (-not (Test-Path $main)) { Write-Error "Missing $main" }

Push-Location $root
try {
    & $lcc -o $romName $main
    Write-Host "Built $romPath"
    Write-Host "Open it in mGBA (https://mgba.io/) to verify."
}
finally {
    Pop-Location
}
