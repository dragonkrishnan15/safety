<#
.SYNOPSIS
    Automated Theme & Color Palette Remediator for Frontend Stylesheets.
.DESCRIPTION
    Swaps out mode-collapsed "AI Purple" and cyan neon defaults with curated,
    high-contrast, human-grade OKLCH / HSL designer color systems.
.PARAMETER TargetFile
    Path to target CSS stylesheet.
.PARAMETER Theme
    Target design palette: 'terracotta', 'cobalt', 'amber', 'emerald'. Default: 'terracotta'.
#>

param(
    [Parameter(Mandatory=$true)]
    [string]$TargetFile,
    [ValidateSet("terracotta", "cobalt", "amber", "emerald")]
    [string]$Theme = "terracotta"
)

if (-not (Test-Path $TargetFile)) {
    Write-Error "Target file '$TargetFile' does not exist."
    exit 1
}

$css = Get-Content -Path $TargetFile -Raw

# Palettes
$Themes = @{
    terracotta = @{
        Primary = "#c85a32"      # Warm Terracotta
        PrimaryGlow = "rgba(200, 90, 50, 0.25)"
        Accent = "#e07a5f"
        Surface = "#121110"
        Border = "rgba(255, 255, 255, 0.08)"
    }
    cobalt = @{
        Primary = "#2563eb"      # Electric Cobalt
        PrimaryGlow = "rgba(37, 99, 235, 0.25)"
        Accent = "#38bdf8"
        Surface = "#090d16"
        Border = "rgba(255, 255, 255, 0.08)"
    }
    amber = @{
        Primary = "#f59e0b"      # Telemetry Gold / Amber
        PrimaryGlow = "rgba(245, 158, 11, 0.25)"
        Accent = "#fbbf24"
        Surface = "#0c0d0e"
        Border = "rgba(255, 255, 255, 0.09)"
    }
    emerald = @{
        Primary = "#059669"      # Nordic Emerald
        PrimaryGlow = "rgba(5, 150, 105, 0.25)"
        Accent = "#34d399"
        Surface = "#0a100d"
        Border = "rgba(255, 255, 255, 0.08)"
    }
}

$selected = $Themes[$Theme]

# Backup original
Copy-Item -Path $TargetFile -Destination "$TargetFile.theme.bak" -Force

# Replace Purple / Indigo saturation
$newCss = $css -replace '#8b5cf6', $selected.Primary
$newCss = $newCss -replace '#6366f1', $selected.Primary
$newCss = $newCss -replace '#6c5ce7', $selected.Primary
$newCss = $newCss -replace 'rgba\(139,\s*92,\s*246,\s*0\.35\)', $selected.PrimaryGlow
$newCss = $newCss -replace 'rgba\(0,\s*243,\s*255,\s*0\.35\)', $selected.PrimaryGlow
$newCss = $newCss -replace '#00f3ff', $selected.Accent

Set-Content -Path $TargetFile -Value $newCss -Encoding utf8

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "         THEME & PALETTE REMEDIATOR APPLIED" -ForegroundColor White
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "Target File  : $TargetFile"
Write-Host "Applied Theme: $($Theme.ToUpper())" -ForegroundColor Green
Write-Host "Primary Color: $($selected.Primary)" -ForegroundColor Yellow
Write-Host "Backup Saved : $TargetFile.theme.bak" -ForegroundColor Gray
Write-Host "============================================================" -ForegroundColor Cyan
