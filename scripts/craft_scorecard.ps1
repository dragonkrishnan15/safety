<#
.SYNOPSIS
    Design System Craft Scorecard & Entropy Auditor.
.DESCRIPTION
    Audits CSS files for design system consistency, token discipline, and visual entropy:
    - Counts unique colors (flags ad-hoc color explosion vs strict semantic token sets)
    - Counts unique font sizes (flags arbitrary type scales)
    - Counts unique border radii (flags inconsistent corner roundings)
    - Counts unique box-shadows (flags inconsistent elevation)
    - Outputs a Craft Discipline Score out of 100
.PARAMETER Target
    Path to file or directory. Defaults to current directory.
#>

param(
    [string]$Target = "."
)

if (-not (Test-Path $Target)) {
    Write-Error "Target path '$Target' does not exist."
    exit 1
}

$cssFiles = @()
if ((Get-Item $Target) -is [System.IO.DirectoryInfo]) {
    $cssFiles = Get-ChildItem -Path $Target -Include @("*.css", "*.scss", "*.less") -Recurse -File -ErrorAction SilentlyContinue
} else {
    $cssFiles = @(Get-Item $Target)
}

if ($cssFiles.Count -eq 0) {
    Write-Host "No CSS files found in target."
    exit 0
}

$allContent = ""
foreach ($f in $cssFiles) {
    $allContent += (Get-Content -Path $f.FullName -Raw) + "`n"
}

# 1. Extract Unique Hex Colors
$hexMatches = [regex]::Matches($allContent, '#([a-fA-F0-9]{6}|[a-fA-F0-9]{3})\b') | ForEach-Object { $_.Value.ToLower() } | Select-Object -Unique

# 2. Extract Unique Font Sizes
$fontSizeMatches = [regex]::Matches($allContent, 'font-size:\s*([0-9\.]+(px|rem|em|%))') | ForEach-Object { $_.Groups[1].Value } | Select-Object -Unique

# 3. Extract Unique Border Radii
$radiusMatches = [regex]::Matches($allContent, 'border-radius:\s*([0-9\.]+(px|rem|em|%))') | ForEach-Object { $_.Groups[1].Value } | Select-Object -Unique

# 4. Extract Unique Box Shadows
$shadowMatches = [regex]::Matches($allContent, 'box-shadow:\s*([^;]+);') | ForEach-Object { $_.Groups[1].Value.Trim() } | Select-Object -Unique

# 5. Extract Unique Fonts
$fontFamilyMatches = [regex]::Matches($allContent, 'font-family:\s*([^;]+);') | ForEach-Object { $_.Groups[1].Value.Trim() } | Select-Object -Unique

# Scoring Discipline
# Strict human design systems have: <= 12 colors, <= 7 font sizes, <= 4 radii, <= 4 shadows
$colorScore = [Math]::Max(0, 100 - ([Math]::Max(0, $hexMatches.Count - 10) * 5))
$typeScore = [Math]::Max(0, 100 - ([Math]::Max(0, $fontSizeMatches.Count - 8) * 8))
$radiusScore = [Math]::Max(0, 100 - ([Math]::Max(0, $radiusMatches.Count - 4) * 12))
$shadowScore = [Math]::Max(0, 100 - ([Math]::Max(0, $shadowMatches.Count - 4) * 12))

$totalCraftScore = [Math]::Round(($colorScore * 0.3) + ($typeScore * 0.3) + ($radiusScore * 0.2) + ($shadowScore * 0.2))

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "         DESIGN SYSTEM CRAFT & ENTROPY SCORECARD" -ForegroundColor White
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "Audited Files       : $($cssFiles.Count) CSS stylesheets"
Write-Host "Token Discipline    : $totalCraftScore / 100" -ForegroundColor ($(if ($totalCraftScore -ge 80) { "Green" } elseif ($totalCraftScore -ge 60) { "Yellow" } else { "Red" }))
Write-Host "------------------------------------------------------------"
Write-Host "METRICS BREAKDOWN:" -ForegroundColor White
Write-Host "  Unique Hex Colors : $($hexMatches.Count) $(if ($hexMatches.Count -le 10) { '[EXCELLENT]' } else { '[HIGH ENTROPY - Consolidate into tokens]' })" -ForegroundColor ($(if ($hexMatches.Count -le 10) { 'Green' } else { 'Yellow' }))
Write-Host "  Font Size Steps   : $($fontSizeMatches.Count) $(if ($fontSizeMatches.Count -le 8) { '[EXCELLENT]' } else { '[TOO MANY STEPS - Use 6-step scale]' })" -ForegroundColor ($(if ($fontSizeMatches.Count -le 8) { 'Green' } else { 'Yellow' }))
Write-Host "  Border Radii Steps: $($radiusMatches.Count) $(if ($radiusMatches.Count -le 4) { '[EXCELLENT]' } else { '[INCONSISTENT CORNERS - Use sm/md/lg]' })" -ForegroundColor ($(if ($radiusMatches.Count -le 4) { 'Green' } else { 'Yellow' }))
Write-Host "  Box Shadow Styles : $($shadowMatches.Count) $(if ($shadowMatches.Count -le 4) { '[EXCELLENT]' } else { '[CHAOTIC ELEVATIONS]' })" -ForegroundColor ($(if ($shadowMatches.Count -le 4) { 'Green' } else { 'Yellow' }))
Write-Host "  Font Families     : $($fontFamilyMatches.Count) $(if ($fontFamilyMatches.Count -le 3) { '[TWO-FONT SYSTEM PASSED]' } else { '[TOO MANY TYPEFACES]' })" -ForegroundColor ($(if ($fontFamilyMatches.Count -le 3) { 'Green' } else { 'Yellow' }))
Write-Host "============================================================" -ForegroundColor Cyan

if ($totalCraftScore -ge 80) {
    Write-Host "[VERDICT] Cohesive Human-Grade Craft. Tight token discipline." -ForegroundColor Green
} else {
    Write-Host "[VERDICT] High Design Entropy. Consolidate arbitrary values into CSS variables." -ForegroundColor Yellow
}
