# Gestalt UI Physics: Mathematical Visual Hierarchy for Digital Interfaces
*Translating Cognitive Psychology into CSS Spatial Mechanics*

AI slop interfaces fail because generative models do not "see" the screen; they predict tokens. Consequently, they distribute margins, padding, and borders with uniform mathematical symmetry (e.g., 16px everywhere), violating the foundational laws of human visual perception.

Human vision reads interfaces through **Gestalt visual grouping**—identifying structure, rhythm, and relationships before reading textual content.

---

## 1. The Law of Proximity (The 8pt Spatial Hierarchy)

Elements positioned close together are perceived as belonging to the same functional group. Elements positioned further apart are perceived as distinct entities.

### The Spatial Formula
```
[Parent Boundary Margin] (32px–48px)
   └── [Section Separation] (24px)
          └── [Component Container] (16px)
                 └── [Related Element Pair] (8px)
                        └── [Tight Inline Label / Icon] (4px)
```

**BANNED IN SLOP**: Setting `gap: 16px` between everything.  
**CRAFT STANDARD**: Micro-groupings must have tighter gaps (4px–8px) than macro-groupings (24px–48px).

```css
/* Bad (AI Slop: Monotonous 16px gap everywhere) */
.form-group { display: flex; flex-direction: column; gap: 16px; }

/* Craft Standard (Gestalt Proximity) */
.form-field { display: flex; flex-direction: column; gap: 6px; } /* Label tightly bound to input */
.form-section { display: flex; flex-direction: column; gap: 24px; } /* Distinct section break */
.form-helper { margin-top: 4px; font-size: 0.8125rem; color: var(--text-muted); }
```

---

## 2. The Law of Similarity (Affordance Consistency)

Elements that look similar are perceived to perform similar functions.

### The Affordance Matrix
- If an element has a high-contrast background fill, it is a **Primary Action Button**. There should only be **ONE** per view.
- If an element has a subtle hairline border with transparent background, it is a **Secondary Action**.
- If an element has a pill shape (`border-radius: 9999px`), it represents a **Non-Clickable Status Descriptor or Tag**, NEVER a primary submit button.
- If an element is underlined or tinted with the link hue, it is an **Anchor Navigation Link**, never an inline toggle button.

---

## 3. The Law of Focal Point (The 60-30-10 Visual Mass Rule)

A user's eye requires a clear entry point into every viewport. When 12 cards all have identical padding, identical shadows, and identical font weights, the eye suffers from **visual paralysis**.

### The 60-30-10 Visual Mass Distribution:
- **60% Dominant Base**: The calm, breathable background canvas and clean body typography.
- **30% Structural Secondary**: The navigation spine, sidebar, section headers, and hairline dividers.
- **10% High-Contrast Accent**: The primary action button, active state indicator, or critical metric counter.

---

## 4. The Law of Common Region (Surface Tinting Over Nested Boxes)

When grouping related sub-components, AI agents reflexively wrap each one in a nested `.card` with borders and shadows ("Cardocalypse").

### The Human-Authored Antidote: Surface Tint Steps
Instead of drawing border lines, group content by shifting the background lightness or chroma:

```css
:root {
  --surface-ground: oklch(0.14 0.01 240);   /* Page canvas */
  --surface-raised: oklch(0.18 0.012 240);  /* Main work panel */
  --surface-sunken: oklch(0.12 0.008 240);  /* Inset data block / code panel */
  --surface-hover:  oklch(0.22 0.015 240);  /* Interactive hover target */
}

/* Grouping via common region tint, ZERO box borders */
.data-panel {
  background: var(--surface-raised);
  padding: 24px;
}
.data-inset-summary {
  background: var(--surface-sunken);
  padding: 12px 16px;
  border-radius: 6px;
}
```

---

## 5. The Law of Continuity (The Unbroken Reading Spine)

The human eye naturally tracks along continuous vertical and horizontal lines.

- **Align to a single vertical datum line**: Form labels, input fields, and action buttons should share a crisp left alignment.
- **Avoid staggered or zig-zag layouts**: Unless explicitly designing an editorial narrative, keep operational data aligned to a strict 12-column or 16-column grid.
- **Tabular Data Alignment**:
  - Text: Left-aligned
  - Numbers / Currency / Metrics: **Right-aligned with tabular figures** (`font-variant-numeric: tabular-nums;`)
  - Status / Icons: Centered
