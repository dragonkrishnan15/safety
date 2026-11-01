param(
    [string]$Target = ".",
    [ValidateSet("all", "medium", "high")]
    [string]$Severity = "all",
    [switch]$Fix,
    [switch]$Json
)

$Rules = @(
    @{
        Id = "SLOP-001"
        Name = "AI Purple / Indigo Saturation"
        Severity = "high"
        Pattern = '(#6366f1|#6c5ce7|#8b5cf6|indigo-(400|500|600)|violet-(400|500|600)|--purple-neon|--purple-glow)'
        Message = "Detected AI Purple mode-collapse default (#6366f1/#6c5ce7/indigo/violet). Re-anchor to a project-specific brand palette or deliberate OKLCH hue."
        Fix = "Define semantic OKLCH brand tokens outside the 255-280 hue attractor basin."
    },
    @{
        Id = "SLOP-002"
        Name = "Gradient-Clipped Text Heading"
        Severity = "high"
        Pattern = '(-webkit-background-clip:\s*text|bg-clip-text\s+text-transparent|background-clip:\s*text)'
        Message = "Detected gradient-clipped text on headline. This is an overused AI tell that degrades text sharpness and readability."
        Fix = "Use solid, high-contrast headline color with a distinct typographic display scale."
        AutoFixable = $true
    },
    @{
        Id = "SLOP-003"
        Name = "Saturated Neon Glows & Box-Shadows"
        Severity = "high"
        Pattern = '(shadow-\[0_0_.*\]|--cyan-glow|--pink-glow|box-shadow:\s*0\s*0\s*(15|20|25|30)px|drop-shadow\(0\s*0\s*10px)'
        Message = "Detected unprompted saturated neon box-shadow or text glow (2024 dark-mode SaaS tell)."
        Fix = "Use subtle neutral elevation shadows rather than neon halos."
        AutoFixable = $true
    },
    @{
        Id = "SLOP-004"
        Name = "Purple-to-Blue / Cyan Linear Gradient"
        Severity = "high"
        Pattern = '(from-purple-.*to-blue|from-purple-.*to-cyan|linear-gradient\(.*#8b5cf6.*#00f|linear-gradient\(.*#6366f1.*#3b82f6\))'
        Message = "Detected multi-stop purple-to-blue/cyan linear gradient hero background."
        Fix = "Replace with purposeful single-tone mineral background or authentic photography."
    },
    @{
        Id = "SLOP-005"
        Name = "Side-Tab Accent Stripe on Rounded Card"
        Severity = "high"
        Pattern = '(border-l-4.*rounded-(lg|xl|2xl)|border-left:\s*4px.*border-radius:\s*(8|12|16)px)'
        Message = "Detected thick left border stripe clashing with rounded corner radius (border-l-4 on rounded-lg)."
        Fix = "Use a 0px border-radius rectangular container, or use an inline tag badge to show status."
    },
    @{
        Id = "SLOP-006"
        Name = "Emoji or Decorative Symbol as UI Icon"
        Severity = "high"
        Pattern = '(\uD83D\uDE80|\u2728|\uD83D\uDD25|\u2726|\u2197|class=.*icon.*>[\u2000-\u3000])'
        Message = "Detected emoji or raw symbol used as interface icon in UI markup."
        Fix = "Replace with stroke-matched vector SVG icons (e.g. Lucide, Phosphor)."
    },
    @{
        Id = "SLOP-007"
        Name = "Body Font Size Below 16px Floor"
        Severity = "medium"
        Pattern = 'font-size:\s*(12px|13px|14px|0\.75rem|0\.875rem);'
        Message = "Detected body copy font size below the 16px (1rem) web readability floor."
        Fix = "Set primary body copy to minimum 16px (1rem) with 1.5-1.7 line-height."
        AutoFixable = $true
    },
    @{
        Id = "SLOP-008"
        Name = "Pulsing Status Dots on Static Surface"
        Severity = "medium"
        Pattern = '(animate-ping|animation:\s*pulse-border)'
        Message = "Detected pulsing animated status dot on static marketing or dashboard element."
        Fix = "Reserve pulse animation strictly for live WebSockets or active streaming indicators."
    },
    @{
        Id = "SLOP-009"
        Name = "Em Dash Overuse in Copy"
        Severity = "medium"
        Pattern = '(&mdash;|\u2014|\s--\s)'
        Message = "Detected em dash in UI copy. LLMs scatter em dashes at 5x human frequency."
        Fix = "Use clean human punctuation (periods, commas, colons) or line breaks."
        AutoFixable = $true
    },
    @{
        Id = "SLOP-010"
        Name = "Negative-Positive Antithesis Slogan"
        Severity = "medium"
        Pattern = '(It''s not just a|It''s not just an|This isn''t just|This isn''t a|Not your average)'
        Message = "Detected cliché negative-positive antithesis slogan (It's not just X, it's Y)."
        Fix = "State the concrete product capability directly and concisely."
    },
    @{
        Id = "SLOP-011"
        Name = "Overused AI Copywriting Verbs"
        Severity = "medium"
        Pattern = '\b(delve|leverage|elevate|supercharge|seamlessly|streamline|harness the power)\b'
        Message = "Detected overused AI copywriting verb."
        Fix = "Replace with plain, factual engineering verbs (build, run, test, measure, deploy)."
    },
    @{
        Id = "SLOP-012"
        Name = "Outline Removed Without Visible Focus"
        Severity = "high"
        Pattern = '(outline:\s*none;?!important|outline:\s*0;)'
        Message = "Detected outline: none on interactive element, destroying keyboard accessibility."
        Fix = "Add :focus-visible { outline: 2px solid var(--color-primary); outline-offset: 2px; }."
        AutoFixable = $true
    },
    @{
        Id = "SLOP-013"
        Name = "AI Beige / Cream-Sage Overcorrection"
        Severity = "medium"
        Pattern = '(#faf8f5|bg-stone-50)'
        Message = "Detected the 2026 'AI Beige / Tasteful Default' overcorrection cream surface."
        Fix = "Anchor palette to authentic brand identity rather than the stone-50 trend."
    },
    @{
        Id = "SLOP-014"
        Name = "Unconfigured Inter Autopilot"
        Severity = "medium"
        Pattern = 'font-family:\s*[''"]?Inter[''"]?,\s*sans-serif;'
        Message = "Detected default unconfigured Inter font applied across entire stylesheet."
        Fix = "Adopt a two-font system: a characterful display typeface for headings and a crisp body face."
    },
    @{
        Id = "SLOP-015"
        Name = "Pure Untinted Black / Flat White Surface"
        Severity = "medium"
        Pattern = '(background(-color)?:\s*#000000;|background(-color)?:\s*#000;)'
        Message = "Detected pure untinted black (#000000) flat surface. Pure black causes severe visual contrast fatigue."
        Fix = "Tint dark surfaces slightly with the brand temperature (e.g. oklch(0.16 0.012 240))."
    },
    @{
        Id = "SLOP-016"
        Name = "CSS Layout Property Transition (Performance Lag)"
        Severity = "medium"
        Pattern = 'transition:.*(width|height|margin|top|left|padding)\s+[0-9]'
        Message = "Detected transition on CSS layout property. Forces browser layout reflow on every frame."
        Fix = "Animate only GPU-composited properties: transform and opacity."
    },
    @{
        Id = "SLOP-017"
        Name = "Decision Overload / Multi-Primary Button Stacking"
        Severity = "medium"
        Pattern = '(btn-primary.*btn-primary.*btn-primary)'
        Message = "Detected multiple primary action buttons stacked together. Violates visual hierarchy."
        Fix = "Establish 1 clear primary action per view; secondary tools belong in subtle secondary buttons."
    },
    @{
        Id = "SLOP-018"
        Name = "Redundant UX Writing (Label / Placeholder Echo)"
        Severity = "medium"
        Pattern = 'label.*>Password<.*placeholder=.*[Pp]assword'
        Message = "Detected echo copywriting where field label and placeholder repeat the exact same text."
        Fix = "Use placeholders to demonstrate format (e.g. 'Min 8 chars, 1 number') rather than repeating label."
    }
)

$Extensions = @("*.html", "*.htm", "*.css", "*.jsx", "*.tsx", "*.vue", "*.svelte", "*.astro")

if (-not (Test-Path $Target)) {
    Write-Error "Target path '$Target' does not exist."
    exit 1
}

$FilesToScan = @()
if ((Get-Item $Target) -is [System.IO.DirectoryInfo]) {
    $FilesToScan = Get-ChildItem -Path $Target -Include $Extensions -Recurse -File -ErrorAction SilentlyContinue
} else {
    $FilesToScan = @(Get-Item $Target)
}

$Findings = @()
$TotalFiles = $FilesToScan.Count
$FixedFiles = 0

foreach ($file in $FilesToScan) {
    $content = Get-Content -Path $file.FullName -Raw -ErrorAction SilentlyContinue
    if (-not $content) { continue }
    $lines = $content -split "`r?`n"

    $fileModified = $false
    $newLines = @()

    for ($i = 0; $i -lt $lines.Count; $i++) {
        $lineNum = $i + 1
        $lineText = $lines[$i]
        $remediatedLine = $lineText

        foreach ($rule in $Rules) {
            if ($Severity -eq "high" -and $rule.Severity -ne "high") { continue }
            if ($Severity -eq "medium" -and $rule.Severity -eq "low") { continue }

            if ($lineText -match $rule.Pattern) {
                $Findings += [PSCustomObject]@{
                    File = $file.FullName
                    FileName = $file.Name
                    Line = $lineNum
                    RuleId = $rule.Id
                    Name = $rule.Name
                    Severity = $rule.Severity
                    Match = $Matches[0]
                    Snippet = $lineText.Trim()
                    Message = $rule.Message
                    Fix = $rule.Fix
                    AutoFixable = [bool]$rule.AutoFixable
                }

                if ($Fix -and $rule.AutoFixable) {
                    if ($rule.Id -eq "SLOP-002") {
                        $remediatedLine = $remediatedLine -replace '-webkit-background-clip:\s*text;?', '/* unslop-clean */'
                        $remediatedLine = $remediatedLine -replace '-webkit-text-fill-color:\s*transparent;?', 'color: currentColor;'
                        $remediatedLine = $remediatedLine -replace 'bg-clip-text\s+text-transparent', 'text-current'
                        $fileModified = $true
                    }
                    elseif ($rule.Id -eq "SLOP-003") {
                        $remediatedLine = $remediatedLine -replace 'var\(--cyan-glow\)', 'rgba(0, 0, 0, 0.35)'
                        $remediatedLine = $remediatedLine -replace 'var\(--pink-glow\)', 'rgba(0, 0, 0, 0.35)'
                        $remediatedLine = $remediatedLine -replace 'var\(--purple-glow\)', 'rgba(0, 0, 0, 0.35)'
                        $fileModified = $true
                    }
                    elseif ($rule.Id -eq "SLOP-007") {
                        $remediatedLine = $remediatedLine -replace 'font-size:\s*(12px|13px|14px);', 'font-size: 16px; /* unslop: 16px floor */'
                        $remediatedLine = $remediatedLine -replace 'font-size:\s*(0\.75rem|0\.875rem);', 'font-size: 1rem; /* unslop: 1rem floor */'
                        $fileModified = $true
                    }
                    elseif ($rule.Id -eq "SLOP-009") {
                        $remediatedLine = $remediatedLine -replace '(&mdash;|\u2014)', ', '
                        $remediatedLine = $remediatedLine -replace '\s+--\s+', ' - '
                        $fileModified = $true
                    }
                    elseif ($rule.Id -eq "SLOP-012") {
                        $remediatedLine = $remediatedLine -replace 'outline:\s*(none|0);?', 'outline: 2px solid currentColor; outline-offset: 2px; /* unslop: a11y focus */'
                        $fileModified = $true
                    }
                }
            }
        }
        $newLines += $remediatedLine
    }

    if ($Fix -and $fileModified) {
        Copy-Item -Path $file.FullName -Destination "$($file.FullName).bak" -Force
        Set-Content -Path $file.FullName -Value ($newLines -join "`r`n") -Encoding utf8
        $FixedFiles++
    }
}

$HighCount = ($Findings | Where-Object { $_.Severity -eq "high" }).Count
$MedCount = ($Findings | Where-Object { $_.Severity -eq "medium" }).Count

# Compute Craft / Vibe Score (100 = flawless human craft, <70 = heavy AI slop)
$Deductions = ($HighCount * 10) + ($MedCount * 4)
$VibeScore = [Math]::Max(0, 100 - $Deductions)

if ($Json) {
    $Report = [PSCustomObject]@{
        Target = $Target
        ScannedFiles = $TotalFiles
        VibeScore = $VibeScore
        HighSeverityCount = $HighCount
        MediumSeverityCount = $MedCount
        FixedFilesCount = $FixedFiles
        Findings = $Findings
    }
    $Report | ConvertTo-Json -Depth 5
    exit $HighCount
}

# Console Output
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "   ANTI-SLOP INTERFACE CRAFT & AUTO-FIX ENGINE" -ForegroundColor White
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "Scanned Target : $Target ($TotalFiles files checked)"
Write-Host "Craft Score    : $VibeScore / 100" -ForegroundColor ($(if ($VibeScore -ge 85) { "Green" } elseif ($VibeScore -ge 65) { "Yellow" } else { "Red" }))
Write-Host "High Severity  : $HighCount" -ForegroundColor ($(if ($HighCount -eq 0) { "Green" } else { "Red" }))
Write-Host "Med  Severity  : $MedCount" -ForegroundColor ($(if ($MedCount -eq 0) { "Green" } else { "Yellow" }))
if ($Fix) {
    Write-Host "Remediated     : $FixedFiles files updated in-place (backups created as .bak)" -ForegroundColor Green
}
Write-Host "------------------------------------------------------------"

if ($Findings.Count -eq 0) {
    Write-Host "[OK] Clean! Zero AI slop tells or mode-collapse patterns detected." -ForegroundColor Green
    Write-Host "============================================================" -ForegroundColor Cyan
    exit 0
}

Write-Host "FINDINGS DETAIL:" -ForegroundColor White
foreach ($f in $Findings) {
    $color = if ($f.Severity -eq "high") { "Red" } else { "Yellow" }
    $fixStatus = if ($f.AutoFixable) { "[AUTO-FIXABLE]" } else { "" }
    Write-Host "[$($f.Severity.ToUpper())] $($f.RuleId) - $($f.Name) $fixStatus" -ForegroundColor $color
    Write-Host "  Location : $($f.FileName):$($f.Line)" -ForegroundColor Gray
    Write-Host "  Matched  : $($f.Match)" -ForegroundColor Cyan
    Write-Host "  Line     : $($f.Snippet)" -ForegroundColor DarkGray
    Write-Host "  Problem  : $($f.Message)" -ForegroundColor White
    Write-Host "  Fix      : $($f.Fix)" -ForegroundColor Green
    Write-Host ""
}

Write-Host "============================================================" -ForegroundColor Cyan
if ($HighCount -gt 0 -and -not $Fix) {
    Write-Host "[FAIL] Gating check failed: $HighCount high-severity AI slop tells must be resolved." -ForegroundColor Red
    Write-Host "TIP: Run with -Fix flag to automatically remediate common mechanical tells!" -ForegroundColor Yellow
    exit $HighCount
} else {
    Write-Host "[PASS] Scan complete." -ForegroundColor Green
    exit 0
}
