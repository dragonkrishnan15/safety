#!/usr/bin/env bash
# ==============================================================================
# Anti-Slop Interface Craft & Deterministic Linting Scanner (Full POSIX Engine)
# Cross-platform support for macOS, Linux, and CI/CD environments.
# ==============================================================================

set -euo pipefail

TARGET="${1:-.}"
SEVERITY="${2:-all}"
FIX="${3:-}"

echo "============================================================"
echo "   ANTI-SLOP INTERFACE CRAFT & AUTO-FIX ENGINE (POSIX)"
echo "============================================================"
echo "Target: ${TARGET}"

HIGH_COUNT=0
MED_COUNT=0

# Scan Extensions
FILE_PATTERN=".*\.\(html\|htm\|css\|jsx\|tsx\|vue\|svelte\|astro\)$"

# Find files
FILES=$(find "$TARGET" -type f -regex "$FILE_PATTERN" 2>/dev/null || true)

if [ -z "$FILES" ]; then
    echo "No frontend files found in ${TARGET}"
    exit 0
fi

# High-Severity Checks
echo "Auditing High-Severity Design Tells..."

# SLOP-001: AI Purple / Indigo Saturation
if echo "$FILES" | xargs grep -rnEI "(#6366f1|#6c5ce7|#8b5cf6|indigo-(400|500|600)|violet-(400|500|600)|--purple-neon|--purple-glow)" 2>/dev/null; then
    echo "[HIGH] SLOP-001: AI Purple saturation detected."
    HIGH_COUNT=$((HIGH_COUNT + 1))
fi

# SLOP-002: Gradient text clipping
if echo "$FILES" | xargs grep -rnEI "(-webkit-background-clip:\s*text|bg-clip-text\s+text-transparent|background-clip:\s*text)" 2>/dev/null; then
    echo "[HIGH] SLOP-002: Gradient-clipped headline text detected."
    HIGH_COUNT=$((HIGH_COUNT + 1))
    if [ "$FIX" = "--fix" ]; then
        echo "Auto-fixing SLOP-002..."
        echo "$FILES" | xargs sed -i.bak -E 's/-webkit-background-clip:\s*text;?/\/* unslop-clean *\//g' 2>/dev/null || true
        echo "$FILES" | xargs sed -i.bak -E 's/-webkit-text-fill-color:\s*transparent;?/color: currentColor;/g' 2>/dev/null || true
    fi
fi

# SLOP-003: Saturated neon box-shadows
if echo "$FILES" | xargs grep -rnEI "(shadow-\[0_0_.*\]|--cyan-glow|--pink-glow|box-shadow:\s*0\s*0\s*(15|20|25|30)px|drop-shadow\(0\s*0\s*10px\))" 2>/dev/null; then
    echo "[HIGH] SLOP-003: Saturated neon glows / box-shadows detected."
    HIGH_COUNT=$((HIGH_COUNT + 1))
    if [ "$FIX" = "--fix" ]; then
        echo "Auto-fixing SLOP-003..."
        echo "$FILES" | xargs sed -i.bak -E 's/var\(--(cyan|pink|purple)-glow\)/rgba(0, 0, 0, 0.35)/g' 2>/dev/null || true
    fi
fi

# SLOP-005: Side-Tab Accent Stripe on Rounded Cards
if echo "$FILES" | xargs grep -rnEI "(border-l-4.*rounded-(lg|xl|2xl)|border-left:\s*4px.*border-radius:\s*(8|12|16)px)" 2>/dev/null; then
    echo "[HIGH] SLOP-005: Side-tab accent stripe on rounded card detected."
    HIGH_COUNT=$((HIGH_COUNT + 1))
fi

# SLOP-006: Emoji as UI Icon
if echo "$FILES" | xargs grep -rnEI "([🚀✨🔥✦⌁↗])" 2>/dev/null; then
    echo "[HIGH] SLOP-006: Unicode emoji used as interface icon."
    HIGH_COUNT=$((HIGH_COUNT + 1))
fi

# SLOP-012: Outline Removed Without Visible Focus
if echo "$FILES" | xargs grep -rnEI "(outline:\s*none;?!important|outline:\s*0;)" 2>/dev/null; then
    echo "[HIGH] SLOP-012: outline: none detected without accessible focus."
    HIGH_COUNT=$((HIGH_COUNT + 1))
    if [ "$FIX" = "--fix" ]; then
        echo "Auto-fixing SLOP-012..."
        echo "$FILES" | xargs sed -i.bak -E 's/outline:\s*(none|0);?/outline: 2px solid currentColor; outline-offset: 2px; \/* unslop-a11y *\//g' 2>/dev/null || true
    fi
fi

# Medium Severity Checks
if [ "$SEVERITY" != "high" ]; then
    echo "Auditing Medium-Severity Tells..."
    # SLOP-007: Body font size < 16px
    if echo "$FILES" | xargs grep -rnEI "font-size:\s*(12px|13px|14px|0\.75rem|0\.875rem);" 2>/dev/null; then
        echo "[MED] SLOP-007: Font size below 16px readability floor."
        MED_COUNT=$((MED_COUNT + 1))
        if [ "$FIX" = "--fix" ]; then
            echo "Auto-fixing SLOP-007..."
            echo "$FILES" | xargs sed -i.bak -E 's/font-size:\s*(12px|13px|14px);/font-size: 16px; \/* unslop: 16px floor *\//g' 2>/dev/null || true
        fi
    fi

    # SLOP-008: Pulsing animation on static surface
    if echo "$FILES" | xargs grep -rnEI "(animate-ping|animation:\s*pulse-border)" 2>/dev/null; then
        echo "[MED] SLOP-008: Pulsing status dots on static surface."
        MED_COUNT=$((MED_COUNT + 1))
    fi

    # SLOP-011: Overused AI verbs
    if echo "$FILES" | xargs grep -rnEI "\b(delve|leverage|elevate|supercharge|seamlessly|streamline)\b" 2>/dev/null; then
        echo "[MED] SLOP-011: Overused AI copywriting verbs detected."
        MED_COUNT=$((MED_COUNT + 1))
    fi
fi

echo "------------------------------------------------------------"
echo "High Severity Count: ${HIGH_COUNT}"
echo "Medium Severity Count: ${MED_COUNT}"
echo "============================================================"

if [ "$HIGH_COUNT" -gt 0 ] && [ "$FIX" != "--fix" ]; then
    echo "[FAIL] Build blocked: Resolve high-severity AI slop patterns or pass --fix."
    exit "$HIGH_COUNT"
else
    echo "[PASS] Craft audit passed."
    exit 0
fi
