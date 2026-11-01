# Superfuture Design Review: 10-Dimension Senior Craft Rubric
*Integrated with Anti-Slop Design Governance for AI Coding Agents*
*Reference: https://www.figma.com/community/skill/65434/superfuture-design-review*

---

## Executive Philosophy
A senior-level design critique must be opinionated, quantitative, and actionable—not a vague checklist dump. When auditing an interface, evaluate every element against concrete thresholds (contrast ratios, line heights, character measure, tap targets, token reuse) rather than subjective impressions.

Every finding must provide:
1. **What**: The exact element, layout structure, or code (`file:line` when auditing source).
2. **Why**: The psychological, cognitive, ergonomic, or accessibility reason it degrades the user experience.
3. **Fix**: The concrete, exact fix (Tailwind classes, CSS rules, or markup snippet).

---

## The 10 Craft Dimensions & Quantitative Thresholds

### 1. Visual Hierarchy & Layout
- **Single Dominant Focal Point**: Every viewport must have one unmistakable visual anchor and primary action. The user's eye must know where to look within 50ms.
- **Scan Path Alignment**: Follow natural reading momentum (Z-pattern for marketing/persuade, F-pattern for data/operate).
- **Gestalt Proximity & Grouping**: Items with semantic relationships must share close proximity; unrelated sections must be decisively separated by negative space or hairlines.
- **Strict Grid & Edge Alignment**: All child elements must snap to explicit column grids or shared vertical/horizontal datum lines. Zero near-miss or 1-2px ragged misalignments.
- **Structural Negative Space**: Whitespace is an active structural architectural material, not leftover void. Focal elements must breathe.

### 2. Typography
- **Constrained Type Scale**: Maximum 5–7 distinct font sizes across the entire experience. Step ratio must be $\ge 1.2$ (e.g., Minor Third 1.200, Major Third 1.250, or Perfect Fourth 1.333).
- **Calibrated Line-Heights (`leading`)**:
  - Display / Hero (large type): Tightly bound `1.05` to `1.2`.
  - Body / Prose: Comfortably breathing `1.4` to `1.65` (`leading-relaxed`).
  - Labels / Captions: `1.2` to `1.35`.
- **Character Measure (`ch`)**: Body prose clamped strictly between **45ch and 75ch** (ideal: 60ch–65ch). Unclamped full-width text spanning 1200px+ is an automatic defect.
- **Optical Tracking & Kerning**:
  - Display / Hero ($\ge 28\text{px}$): Tightened letter-spacing (`tracking-tight` / `-0.02em` to `-0.03em`).
  - Small Caps / Micro-labels ($\le 12\text{px}$): Relaxed tracking (`tracking-wider` / `+0.04em` to `+0.08em`).
- **Font Face Discipline**: Strict two-font system (Display Voice + Legible Body Face). Zero unprompted "Inter-only autopilot".
- **Typesetting Cleanliness**: Zero headline orphans/widows (`text-wrap: balance` on headings, `text-wrap: pretty` on prose), zero text rivers, and tabular figures for numbers (`font-variant-numeric: tabular-nums`).

### 3. Spacing & Rhythm
- **Mathematical Spacing Scale**: Base 4px or 8px grid (`4px, 8px, 12px, 16px, 24px, 32px, 48px, 64px, 96px`).
- **Zero Arbitrary Values**: Flag and eliminate random values (e.g., `margin-top: 13px`, `padding: 27px`).
- **Vertical Cadence & Symmetry**: Consistent section-to-section spacing. Symmetric internal padding on cards, buttons, and containers.
- **Contextual Density**:
  - `Operate` mode (dashboards, data grids): Compact density (8px–12px gaps, high information density).
  - `Persuade` mode (landing pages): Expansive density (48px–96px section padding).

### 4. Color & Contrast
- **WCAG 2.1 AA / AAA Standards**:
  - Body text ($\le 18\text{px}$ regular): Minimum **4.5:1** contrast ratio against its background.
  - Large text ($\ge 24\text{px}$ or $\ge 18\text{px}$ bold): Minimum **3:1** contrast ratio.
  - Interactive components & UI boundaries: Minimum **3:1** contrast ratio.
- **Independence from Color**: Never convey status, warnings, or errors using color alone. Always pair color with an icon, semantic text label, or shape affordance.
- **Perceptual Uniformity (OKLCH)**: Define palettes using `oklch()` for predictable perceived lightness across hues.
- **Anti-Slop Color Bans**:
  - Absolute ban on `#6366f1`, `#6c5ce7`, unprompted Tailwind indigo-600, or cyan neon box-shadow halos (`box-shadow: 0 0 20px ...`).
  - Absolute ban on unprompted `#faf8f5` (AI beige + serif + sage) overcorrections.
  - Neutral surfaces must be tinted toward brand temperature (cool slate, warm sand, or mineral charcoal), never untinted `#000000` or `#ffffff`.

### 5. Purposeful Motion Physics
- **Fast, Intentional Transitions**: Micro-interactions must complete in **150ms–250ms**. Larger entrances / transitions in **300ms–500ms**.
- **Natural Easing Curves**: Use physics-calibrated cubic-bezier or spring curves (e.g., `cubic-bezier(0.16, 1, 0.3, 1)`). Banned: linear animation (except continuous loading spinners) and rubber-band bouncy easing.
- **GPU-Accelerated Properties Only**: Animate exclusively `transform` and `opacity`. Strictly forbid transitions on layout reflow properties (`width`, `height`, `top`, `left`, `margin`, `padding`).
- **Accessibility (`prefers-reduced-motion`)**: Always provide instant or reduced transition fallbacks for users with vestibular sensitivities.

### 6. Component States (5-State Operational Completeness)
Every interactive element and data container must account for all 5 states:
1. **Default / Active**: Populated with realistic domain data and strict typographic rhythm.
2. **Hover**: Subtle, predictable visual feedback (surface tint shift, border refinement).
3. **Focus / Keyboard**: High-contrast, visible `:focus-visible` ring (`ring-2 ring-offset-2`). NEVER use `outline: none` without a clear ring.
4. **Disabled**: Reduced opacity (`opacity: 0.5`), `cursor: not-allowed`, and `aria-disabled="true"` with explanatory tooltip.
5. **Loading / Shimmer Skeleton**: Geometry-matched shimmer layout matching the exact height, width, and shape of incoming content (prevents Cumulative Layout Shift / CLS).
6. **Empty State**: Cohesive stroke-matched vector icon + human explanation + 1 primary action button.
- **Touch Ergonomics**: Minimum **44×44px** (iOS) / **48×48dp** (Android) interactive tap bounding box.

### 7. Accessibility (a11y)
- **Semantic HTML Landmarks**: `<header>`, `<nav>`, `<main>`, `<section>`, `<aside>`, `<footer>`. Proper heading nesting (`h1` $\rightarrow$ `h2` $\rightarrow$ `h3`). Buttons use `<button>`, links use `<a>`.
- **Labels & Descriptions**: Form inputs have associated `<label for="...">`. Interactive icons have `aria-label` or visually hidden screen reader text.
- **Keyboard Tab Order**: Predictable DOM focus sequence. Modals trap focus and close on `Escape`.
- **Zoom & Reflow Resilience**: Layout remains functional without overlapping or horizontal clipping at **200% browser zoom**.

### 8. Responsiveness & Fluid Geometry
- **Responsive Breakpoint Matrix**: Test against Mobile (`375px`), Tablet (`768px`), and Desktop (`1440px`).
- **Zero Horizontal Overflow Leakage**: `document.documentElement.scrollWidth <= window.innerWidth` at all times.
- **Fluid Typography & Spacing**: Use `clamp()` or intentional responsive utility steps (`text-2xl sm:text-3xl lg:text-5xl`).

### 9. Content & Copy Discipline
- **Zero AI Verbs**: Eliminate *"delve"*, *"leverage"*, *"elevate"*, *"streamline"*, *"supercharge"*, *"reimagine"*.
- **Zero Antithesis Slogans**: Forbid *"It's not just X, it's Y"* or *"This isn't software. It's an experience."*
- **Concrete Product Reality**: Replace vague claims (*"Scale without limits"*) with specific truths (*"Replicate databases across 3 regions in under 200ms"*).
- **Descriptive Action Buttons**: CTAs declare the concrete outcome (*"Deploy to Staging"*, not *"Submit"* or *"Get Started"*).

### 10. Consistency & Design System Tokens
- **Token Harmonization**: Uniform border-radius scale (`rounded-md` or `rounded-lg`, never mixing random radii).
- **Single Iconography Library**: All vector icons sourced from one library (Lucide, Heroicons, Phosphor) with identical stroke weights (`stroke-width: 1.75` or `2`). Zero emojis as interface icons.
- **1px Hairline Surfaces**: Replace nested rounded boxes ("Cardocalypse") with crisp 1px borders, subtle surface shifts, and generous whitespace.

---

## Output Tiers & Reporting Template

```markdown
# Design Audit: [Target Screen/Component]
**Visitor Mode**: [Persuade | Operate | Read | Experience]  
**Aesthetic Anchor**: [Genre / Reference]  
**Craft Score**: [X / 100]

---

## 🚨 Blocking Findings
*Issues that break accessibility (WCAG AA failure), destroy responsive layout, or leave critical user flows unhandled.*
- **[Element / Code Location]**: [Issue description]
  - **Impact**: [Why this blocks the user / fails compliance]
  - **Concrete Fix**: [Exact CSS/Tailwind class, HTML fix, or code patch]

---

## ⚠️ Important Findings
*Issues that noticeably hurt visual hierarchy, typography, scanability, or density.*
- **[Element / Code Location]**: [Issue description]
  - **Impact**: [Cognitive friction or ergonomic defect]
  - **Concrete Fix**: [Exact values, e.g. change `p-7` to `p-6 (24px)`, clamp line length to `max-w-prose`]

---

## ✨ Polish Findings
*Subtle craft refinements that elevate the experience from good to executive-level.*
- **[Element / Code Location]**: [Issue description]
  - **Concrete Fix**: [Exact optical kerning, transition curve, or token unification]

---

## 💎 Strengths
*2–4 things executed with exceptional craftsmanship that must be preserved.*
1. [Strength 1]
2. [Strength 2]

---

## 🚀 Highest-Leverage Single Change
> **[Single modification with the greatest ROI across the entire interface]**
```

