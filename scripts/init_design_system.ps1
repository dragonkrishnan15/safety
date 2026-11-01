<#
.SYNOPSIS
    Initializes durable DESIGN.md and PRODUCT.md governance files in a target project.
.PARAMETER TargetDir
    Project root directory. Defaults to current directory.
.PARAMETER Genre
    Structural genre: utilitarian-dense, editorial-authoritative, warm-consumer, industrial-brutalist.
#>

param(
    [string]$TargetDir = ".",
    [ValidateSet("utilitarian-dense", "editorial-authoritative", "warm-consumer", "industrial-brutalist")]
    [string]$Genre = "utilitarian-dense"
)

$targetPath = Resolve-Path $TargetDir -ErrorAction SilentlyContinue
if (-not $targetPath) {
    Write-Error "Target directory '$TargetDir' does not exist."
    exit 1
}

$skillDir = "$HOME\.gemini\config\skills\anti-slop-design"
$designTemplate = Join-Path $skillDir "templates\DESIGN.template.md"
$productTemplate = Join-Path $skillDir "templates\PRODUCT.template.md"

$targetDesign = Join-Path $targetPath "DESIGN.md"
$targetProduct = Join-Path $targetPath "PRODUCT.md"

if (Test-Path $targetDesign) {
    Write-Host "[INFO] DESIGN.md already exists in target directory. Skipping overwrite." -ForegroundColor Yellow
} else {
    Copy-Item -Path $designTemplate -Destination $targetDesign
    Write-Host "[OK] Created DESIGN.md at: $targetDesign" -ForegroundColor Green
}

if (Test-Path $targetProduct) {
    Write-Host "[INFO] PRODUCT.md already exists in target directory. Skipping overwrite." -ForegroundColor Yellow
} else {
    Copy-Item -Path $productTemplate -Destination $targetProduct
    Write-Host "[OK] Created PRODUCT.md at: $targetProduct" -ForegroundColor Green
}

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "  Anti-Slop Design System Initialized Successfully" -ForegroundColor White
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "Next step: Review DESIGN.md and lock in your project's display font and OKLCH palette."
