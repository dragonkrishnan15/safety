# DESIGN.md - Project Design System & Visual Tokens
# This file is the single source of truth for all frontend interfaces in this project.
# AI agents MUST read this file before generating or modifying any UI.

## 1. Core Visual Anchor & Structural Genre
- **Anchor Genre**: [e.g., utilitarian-dense | editorial-authoritative | warm-consumer | industrial-brutalist]
- **Surface Mode Default**: [Persuade | Operate | Read | Experience]
- **Visual Thesis**: [One sentence defining what only this product has, e.g., "A high-density aerospace telemetry dashboard modeled on real cockpit HUDs."]

---

## 2. Typographic Scale & Font Pairings
- **Display Face (Headings)**: [e.g., Space Grotesk / Geist / Playfair Display / Outfit]
- **Body Face (UI & Prose)**: [e.g., Plus Jakarta Sans / Inter / Source Sans 3] (Floor: 16px / 1rem)
- **Monospace Face (Data & Code)**: [e.g., JetBrains Mono / IBM Plex Mono]
- **Line Length Measure**: Body copy clamped between `45ch` and `75ch`.

```css
:root {
  --font-display: 'Space Grotesk', -apple-system, sans-serif;
  --font-body: 'Plus Jakarta Sans', -apple-system, sans-serif;
  --font-mono: 'JetBrains Mono', monospace;
  --text-body-size: 1rem;       /* 16px strict floor */
  --text-body-line: 1.65;
}
```

---

## 3. Perceptual Color System (OKLCH)
- **Primary Brand Accent**: [e.g., oklch(0.62 0.16 38) - Warm Terracotta]
- **Light Surface**: [e.g., oklch(0.98 0.005 240) - Tinted mineral slate]
- **Dark Surface**: [e.g., oklch(0.16 0.012 240) - Tinted obsidian (never #000000)]
- **Contrast Parity**: Minimum 4.5:1 WCAG AA across all body copy.

```css
:root {
  --color-primary: oklch(0.62 0.16 38);
  --color-surface-base: oklch(0.98 0.005 240);
  --color-surface-raised: oklch(1.0 0 0);
  --color-text-main: oklch(0.18 0.01 240);
  --color-text-muted: oklch(0.48 0.01 240);
  --color-border: oklch(0.88 0.01 240);
}

@media (prefers-color-scheme: dark) {
  :root {
    --color-surface-base: oklch(0.16 0.012 240);
    --color-surface-raised: oklch(0.20 0.015 240);
    --color-text-main: oklch(0.96 0.005 240);
    --color-text-muted: oklch(0.72 0.010 240);
    --color-border: oklch(0.28 0.015 240);
  }
}
```

---

## 4. Spacing, Radii & Elevation
- **Base Spacing Unit**: 4px (space-1 = 4px, space-2 = 8px, space-4 = 16px, space-6 = 24px)
- **Corner Radii Scale**:
  - Small elements (buttons, inputs): `4px` or `6px`
  - Cards & panels: `8px` or `12px` (No uniform 9999px pill shapes unless functional status tags)
- **Elevation**: Hairline borders (`1px solid var(--color-border)`) combined with subtle ambient shadows. NO saturated neon glows.

---

## 5. Component Kit Primitives
- Primary Button: `.btn-primary` (solid primary accent, high-contrast text, 2px focus ring)
- Secondary Button: `.btn-secondary` (surface-raised with subtle hairline border)
- Data Table: `.table-dense` (sticky header, 36px row height, numeric monospace alignment)
- Card: `.panel-surface` (single container border, 0 nested cards)

---

## 6. Prohibited Anti-Patterns in this Repository
- ❌ NO `#6366f1` / `#6c5ce7` "AI purple" gradients.
- ❌ NO `-webkit-background-clip: text` on headings.
- ❌ NO Unicode emojis in UI controls.
- ❌ NO `outline: none` without visible `:focus-visible`.
- ❌ NO font-size under 16px on body prose.
