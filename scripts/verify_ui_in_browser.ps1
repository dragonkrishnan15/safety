<#
.SYNOPSIS
    Automated Headless Browser Visual Inspector & Screenshot Verifier.
.DESCRIPTION
    Uses installed Edge or Chrome to capture multi-viewport screenshots of a local HTML file
    or live web page at 375px, 768px, and 1440px to verify responsive layout integrity.
.PARAMETER TargetUrlOrPath
    Local HTML file path or live URL.
.PARAMETER OutputDir
    Directory to save screenshots. Defaults to './screenshots'.
#>

param(
    [Parameter(Mandatory=$true)]
    [string]$TargetUrlOrPath,
    [string]$OutputDir = "./screenshots"
)

# Resolve browser executable (Edge or Chrome)
$browserPath = ""
$edgePaths = @(
    "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe",
    "C:\Program Files\Microsoft\Edge\Application\msedge.exe"
)
$chromePaths = @(
    "C:\Program Files\Google\Chrome\Application\chrome.exe",
    "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
)

foreach ($p in ($edgePaths + $chromePaths)) {
    if (Test-Path $p) {
        $browserPath = $p
        break
    }
}

if (-not $browserPath) {
    Write-Error "Neither Microsoft Edge nor Google Chrome found in standard installation paths."
    exit 1
}

if (-not (Test-Path $OutputDir)) {
    New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null
}

# Format URL
$url = $TargetUrlOrPath
if (Test-Path $TargetUrlOrPath) {
    $fullPath = (Resolve-Path $TargetUrlOrPath).Path.Replace('\', '/')
    $url = "file:///$fullPath"
}

$viewports = @(
    @{ Name = "mobile_375px";  Width = 375;  Height = 812 },
    @{ Name = "tablet_768px";  Width = 768;  Height = 1024 },
    @{ Name = "desktop_1440px"; Width = 1440; Height = 900 }
)

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "     HEADLESS BROWSER VISUAL INSPECTION ENGINE" -ForegroundColor White
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "Target URL    : $url"
Write-Host "Browser Engine: $browserPath"
Write-Host "Output Dir    : $OutputDir"
Write-Host "------------------------------------------------------------"

foreach ($vp in $viewports) {
    $outFile = Join-Path $OutputDir "viewport_$($vp.Name).png"
    $windowSize = "--window-size=$($vp.Width),$($vp.Height)"
    
    $args = @(
        "--headless",
        "--disable-gpu",
        "--hide-scrollbars",
        $windowSize,
        "--screenshot=$outFile",
        $url
    )

    Start-Process -FilePath $browserPath -ArgumentList $args -Wait -NoNewWindow
    
    if (Test-Path $outFile) {
        Write-Host "  [CAPTURED] $($vp.Name) ($($vp.Width)x$($vp.Height)) -> $outFile" -ForegroundColor Green
    } else {
        Write-Host "  [WARN] Failed to capture $($vp.Name)" -ForegroundColor Yellow
    }
}

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "[OK] Visual inspection complete. Review screenshots in: $OutputDir" -ForegroundColor Green
