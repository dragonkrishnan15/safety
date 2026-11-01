# Canonical AI Slop Visual & Structural Taxonomy

This reference details the 18 empirically proven AI design slop tells identified from the 3.2-million-post corpus and open-source detection frameworks (`impeccable`, `taste-skill`, `unslop-ui`).

---

## High-Severity Tells (Deterministic CI Gating Breakers)

### Tell 1: AI Purple / Indigo Saturation
- **Signature**: Heavy reliance on `#6366f1`, `#6c5ce7`, Tailwind `indigo-*`, `violet-*`, or CSS `--primary` in hue 255°–280°.
- **Why it occurs**: Training sets (2020–2025) are saturated with developer SaaS templates. Models default to purple as the "safe" primary.
- **Remediation**: Re-anchor primary color to the client's concrete brand asset or a deliberate OKLCH hue outside the mode-collapsed purple basin (e.g. warm terracotta `oklch(0.62 0.16 38)`, deep Prussian blue `oklch(0.38 0.12 245)`, or crisp technical amber `oklch(0.75 0.18 72)`).

### Tell 2: Purple-to-Blue / Cyan Linear Gradient Hero
- **Signature**: `background: linear-gradient(to right, #6366f1, #3b82f6)` or `from-purple-500 to-cyan-400`.
- **Why it occurs**: AI models attempt to create visual interest without imagery by pasting looping multi-stop linear gradients.
- **Remediation**: Use single-color intentional fills with subtle lightness elevation, crisp hairline borders, or authentic photography.

### Tell 3: AI Beige / "Tasteful Default" Overcorrection
- **Signature**: Co-occurrence of cream background (`#faf8f5`, `bg-stone-50`), oversized italic serif headline (`Instrument Serif` / `Fraunces`), and sage or forest green primary accent.
- **Why it occurs**: The 2025–2026 secondary attractor basin when models were instructed to avoid dark-mode neon purple.
- **Remediation**: Break the three-element triad. Pair clean modern grotesques or technical fonts with crisp contrast and purposeful palettes.

### Tell 4: Gradient-Clipped Headline Text
- **Signature**: `background-clip: text; -webkit-text-fill-color: transparent;` or `bg-clip-text text-transparent` on `<h1>` or `<h2>`.
- **Why it occurs**: Low-effort attempt to simulate "futuristic" styling, degrading text readability and rendering sharpness.
- **Remediation**: Solid high-contrast text color with crisp typographic scale and weight hierarchy.

### Tell 5: Side-Tab Accent Stripe on Rounded Cards
- **Signature**: `border-l-4` (or `border-left: 4px solid ...`) applied directly to a card with `rounded-lg` or `rounded-xl` corners.
- **Why it occurs**: Template mashup where a colored status indicator is slapped onto a curved card, creating an unsightly geometric clash at the rounded corner.
- **Remediation**: Use flush rectangular cards with 0px radius, or use an inline badge/tag inside the card padding to represent state.

### Tell 6: Emoji as UI Icons
- **Signature**: Unicode emojis (🚀, ✨, 🔥, ✦, ⌁, ↗) placed inside buttons, menu items, or feature headings.
- **Why it occurs**: Models lack asset files and substitute emojis for icons.
- **Remediation**: Stroke-matched vector SVG icons (e.g., Lucide, Phosphor, Heroicons) with consistent 1.5px or 2px stroke weights.

### Tell 7: Unconfigured Inter Autopilot
- **Signature**: `font-family: Inter, sans-serif;` applied to both display headers and body text without intentional scaling.
- **Why it occurs**: Inter is the default out-of-the-box font in Tailwind, Next.js, and shadcn/ui.
- **Remediation**: Implement a two-font system: a characterful display typeface paired with a readable body typeface.

### Tell 8: Body Font Below 16px Readability Floor
- **Signature**: `font-size: 14px`, `font-size: 0.875rem`, or Tailwind `text-sm` applied to primary prose or article body.
- **Why it occurs**: Models mimic mobile mockups or dense admin layouts on general reading surfaces.
- **Remediation**: Maintain minimum `16px` (`1rem`) body font size with `1.5` to `1.7` line-height for all body copy.

---

## Medium-Severity Tells (Structural & Polish Defects)

### Tell 9: Cardocalypse (Compounding Container Nesting)
- **Signature**: Multiple levels of cards (`.card` inside `.card` inside `.card`) with duplicate shadows, borders, and 16px/24px padding.
- **Remediation**: Flatten hierarchy. Group items with subtle hairline dividers, whitespace, or background tint steps.

### Tell 10: Repetitive Eyebrow / Kicker Chips
- **Signature**: Small uppercase wide-tracked (`tracking-widest`) pill badge placed mechanically above every section heading.
- **Remediation**: Use clear `<h2>` headings directly. Reserve badges strictly for dynamic status or version announcements.

### Tell 11: Oversized Icon Tile Containers
- **Signature**: Large rounded square container (e.g. 64x64px with glow and border) holding a centered icon, dominating the feature title.
- **Remediation**: Let the typography lead; keep icons compact (20px–24px) and visually subordinate to the headline.

### Tell 12: Pulsing Status Dots on Static Pages
- **Signature**: `animate-ping` or pulsing neon green/cyan circles beside static text on marketing pages.
- **Remediation**: Remove animation unless representing a live WebSockets connection, server heartbeat, or active recording.

### Tell 13: Em Dash (—) Proliferation
- **Signature**: Multiple em dashes in headers and body text (*"Fast — Secure — Built for scale"*).
- **Remediation**: Replace with standard punctuation (periods, commas, or clean line breaks).

### Tell 14: Negative-Positive Antithesis Slogans
- **Signature**: *"It's not just a database. It's an engine for growth."*
- **Remediation**: State concrete functionality directly (*"Distributed PostgreSQL with sub-10ms global replication"*).

### Tell 15: Missing Operational States
- **Signature**: No empty state, no skeleton/loading state, no error state, no disabled styles, no keyboard focus ring.
- **Remediation**: Implement the full 5-state matrix on all interactive components.

### Tell 16: CSS Layout Transitions (Performance Lag)
- **Signature**: `transition: all 0.3s` or transitions on `width`, `height`, `margin`, `top`.
- **Remediation**: Animate only GPU-composited properties: `transform` and `opacity`.

### Tell 17: Pure Untinted Black / Flat Slate Surfaces
- **Signature**: `#000000` or raw untinted `#0f172a` with zero chromatic temperature.
- **Remediation**: Tint dark surfaces slightly toward the brand accent (e.g. deep navy `oklch(0.18 0.02 250)` or rich charcoal `oklch(0.18 0.01 60)`).

### Tell 18: Hallucinated / Fabricated Social Proof
- **Signature**: *"Over 10,000+ engineers trust us"*, rounded fictitious uptime *"99.999%"*, or fake initials *"Alex R., Tech Lead"*.
- **Remediation**: Use authentic feature walkthroughs, technical architecture diagrams, or actual verified metrics.
