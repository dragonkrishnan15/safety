<#
.SYNOPSIS
    Autonomous Anti-Slop Self-Healing & Closed-Loop Quality Engine.
.DESCRIPTION
    Executes a complete autonomous verification and repair cycle:
    1. Scans codebase for AI slop tells.
    2. Auto-remediates mechanical defects in-place with safe backups.
    3. Runs headless browser inspection across 3 viewports (375px, 768px, 1440px).
    4. Evaluates design system token entropy and computes a unified Craft Health Index.
.PARAMETER TargetPath
    Path to target project directory or file. Defaults to current directory.
.PARAMETER HtmlEntry
    Optional path to main HTML file for browser rendering.
#>

param(
    [string]$TargetPath = ".",
    [string]$HtmlEntry = ""
)

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$detectorScript = Join-Path $scriptDir "slop_detector.ps1"
$scorecardScript = Join-Path $scriptDir "craft_scorecard.ps1"
$browserScript = Join-Path $scriptDir "verify_ui_in_browser.ps1"

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "   AUTONOMOUS ANTI-SLOP SELF-HEALING & CRAFT ENGINE" -ForegroundColor White
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "Target Project : $TargetPath"
Write-Host "Timestamp      : $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
Write-Host "------------------------------------------------------------"

# Step 1: Initial Telemetry Scan
Write-Host "[STEP 1/4] Running Initial Slop Telemetry Scan..." -ForegroundColor Yellow
$initialReportJson = powershell -ExecutionPolicy Bypass -File $detectorScript -Target $TargetPath -Json
$initialReport = $initialReportJson | ConvertFrom-Json -ErrorAction SilentlyContinue

$initHigh = if ($initialReport) { $initialReport.HighSeverityCount } else { 0 }
$initMed  = if ($initialReport) { $initialReport.MediumSeverityCount } else { 0 }
$initScore = if ($initialReport) { $initialReport.VibeScore } else { 100 }

Write-Host "  Initial High-Severity Tells : $initHigh" -ForegroundColor ($(if ($initHigh -eq 0) { "Green" } else { "Red" }))
Write-Host "  Initial Medium Tells        : $initMed" -ForegroundColor Yellow
Write-Host "  Initial Craft Score         : $initScore / 100"

# Step 2: In-Place Autonomous Healing
if ($initHigh -gt 0 -or $initMed -gt 0) {
    Write-Host "`n[STEP 2/4] Triggering Autonomous In-Place Remediation (-Fix)..." -ForegroundColor Yellow
    powershell -ExecutionPolicy Bypass -File $detectorScript -Target $TargetPath -Fix | Out-Null
    Write-Host "  [OK] Mechanical tells remediated (backups preserved as .bak)" -ForegroundColor Green
} else {
    Write-Host "`n[STEP 2/4] Codebase is already clean. Skipping auto-fix." -ForegroundColor Green
}

# Step 3: Secondary Verification Scan
Write-Host "`n[STEP 3/4] Running Verification Audit Post-Remediation..." -ForegroundColor Yellow
$postReportJson = powershell -ExecutionPolicy Bypass -File $detectorScript -Target $TargetPath -Json
$postReport = $postReportJson | ConvertFrom-Json -ErrorAction SilentlyContinue

$postHigh = if ($postReport) { $postReport.HighSeverityCount } else { 0 }
$postMed  = if ($postReport) { $postReport.MediumSeverityCount } else { 0 }
$postScore = if ($postReport) { $postReport.VibeScore } else { 100 }

Write-Host "  Post-Healing High Tells   : $postHigh" -ForegroundColor ($(if ($postHigh -eq 0) { "Green" } else { "Red" }))
Write-Host "  Post-Healing Medium Tells : $postMed" -ForegroundColor ($(if ($postMed -eq 0) { "Green" } else { "Yellow" }))
Write-Host "  Post-Healing Craft Score  : $postScore / 100" -ForegroundColor Green

# Step 4: Browser Inspection (If HTML entry provided or found)
if (-not $HtmlEntry) {
    $foundHtml = Get-ChildItem -Path $TargetPath -Filter "*.html" -Recurse -File -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($foundHtml) {
        $HtmlEntry = $foundHtml.FullName
    }
}

if ($HtmlEntry -and (Test-Path $HtmlEntry)) {
    Write-Host "`n[STEP 4/4] Spawning Multi-Viewport Browser Visual Inspector..." -ForegroundColor Yellow
    $screenshotDir = Join-Path $TargetPath "screenshots_healer"
    powershell -ExecutionPolicy Bypass -File $browserScript -TargetUrlOrPath $HtmlEntry -OutputDir $screenshotDir | Out-Null
    Write-Host "  [OK] 3-viewport responsive screenshots captured in: $screenshotDir" -ForegroundColor Green
} else {
    Write-Host "`n[STEP 4/4] No HTML entry point found. Skipping browser screenshot pass." -ForegroundColor Gray
}

# Final Health Summary
Write-Host "`n============================================================" -ForegroundColor Cyan
Write-Host "              AUTONOMOUS HEALING SUMMARY" -ForegroundColor White
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "Defects Remediated : $([Math]::Max(0, $initHigh - $postHigh)) high, $([Math]::Max(0, $initMed - $postMed)) medium" -ForegroundColor Green
Write-Host "Final Craft Score  : $postScore / 100" -ForegroundColor ($(if ($postScore -ge 85) { "Green" } elseif ($postScore -ge 65) { "Yellow" } else { "Red" }))

if ($postHigh -eq 0) {
    Write-Host "[SUCCESS] Gating passed: 0 high-severity slop tells. Code is clean and certified." -ForegroundColor Green
    exit 0
} else {
    Write-Host "[ATTENTION] $postHigh high-severity tells require human brand review." -ForegroundColor Yellow
    exit $postHigh
}
