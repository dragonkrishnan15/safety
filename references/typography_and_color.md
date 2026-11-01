# Typography and Color Systems

## 1. The Two-Font Pairing System

AI slop relies almost exclusively on unconfigured Inter or system sans-serif for everything. Human design engineering pairs a purposeful display face with an optimized reading face.

### Recommended Pairings by Genre

| Genre | Display Font (Headings) | Body Font (Copy & UI) | Code Font | Character / Intent |
| :--- | :--- | :--- | :--- | :--- |
| **Modern Tech & Product** | *Geist* / *Space Grotesk* | *Inter* / *Plus Jakarta Sans* | *Geist Mono* | Crisp, architectural, precise |
| **Editorial & Knowledge** | *Playfair Display* / *Newsreader* | *Source Sans 3* / *Merriweather* | *JetBrains Mono* | Authoritative, literary, distinguished |
| **Developer Tools & Infra** | *JetBrains Mono* / *IBM Plex Sans* | *IBM Plex Sans* / *Inter* | *IBM Plex Mono* | Technical, dense, trustworthy |
| **Consumer Warmth** | *Bricolage Grotesque* / *Outfit* | *DM Sans* / *Nunito Sans* | *Fira Code* | Approachable, human, modern |
| **Industrial / Brutalist** | *Syne* / *Clash Display* | *Space Mono* / *Work Sans* | *Space Mono* | High-contrast, mechanical, raw |

---

## 2. Perceptual Color with OKLCH

Legacy hex and HSL color spaces cause unintended saturation spikes and perceptual brightness distortion across hues (e.g. pure yellow is visually blinding compared to pure blue at the same lightness).

Using **OKLCH** ensures:
1. Uniform perceptual lightness across light and dark modes.
2. Predictable, mathematically accessible contrast ratios.
3. Clean tinting without muddy grays.

### Example OKLCH Base Tokens

```css
:root {
  /* Brand Primary: Deep Ocean Teal */
  --color-primary-light: oklch(0.55 0.14 210);
  --color-primary-dark: oklch(0.72 0.12 210);

  /* Surface Neutrals (Warm Mineral Slate) */
  --surface-base: oklch(0.98 0.005 240);
  --surface-raised: oklch(1.0 0 0);
  --surface-sunken: oklch(0.94 0.008 240);
  --surface-border: oklch(0.88 0.01 240);

  /* Text Hierarchy */
  --text-high: oklch(0.20 0.01 240);
  --text-medium: oklch(0.45 0.01 240);
  --text-low: oklch(0.60 0.01 240);

  /* Semantic Feedback */
  --color-success: oklch(0.62 0.17 145);
  --color-warning: oklch(0.75 0.16 75);
  --color-danger: oklch(0.58 0.22 25);
}

@media (prefers-color-scheme: dark) {
  :root {
    /* Dark Mineral Surfaces (Tinted, never #000000) */
    --surface-base: oklch(0.16 0.012 240);
    --surface-raised: oklch(0.20 0.015 240);
    --surface-sunken: oklch(0.12 0.010 240);
    --surface-border: oklch(0.28 0.015 240);

    /* Text Hierarchy */
    --text-high: oklch(0.96 0.005 240);
    --text-medium: oklch(0.75 0.010 240);
    --text-low: oklch(0.55 0.012 240);
  }
}
```

---

## 3. Anti-Beige & Anti-Purple Rules

1. **Anti-Purple Rule**: Reject `#6366f1` / `#6c5ce7` unless the user's explicit brand identity requires it. Explore terracotta, deep emerald, cobalt, ochre, or midnight slate.
2. **Anti-Beige Rule**: Do not combine `#faf8f5` (stone-50) + italic serif headings + forest green accents by default. This 2026 overcorrection is immediately recognized as synthetic.
3. **Contrast Parity**: Muted text on dark mode must maintain at least 4.5:1 contrast against its surface container. Never use opacity under `0.7` for readable text.
