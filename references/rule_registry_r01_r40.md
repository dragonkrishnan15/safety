# The 40 Invariant Anti-Slop Rules (R-01 to R-40)
*Universal Craft Governance, Hard Gates, Purpose Gates & Quality Locks*
*Integrated into the Anti-Slop Interface Craft Framework*

---

## Group 1: Hard Gates (Zero-Tolerance Invariants)
*These rules are absolute. Any violation constitutes an automatic failure (🚨 Blocking).*

- **R-02 [Copywriting & Microcopy]**: Never use em dash spam (—), generic marketing buzzwords (*"AI-powered"*, *"Next generation"*, *"Cutting edge"*), or vague superlative adjectives.
- **R-03 [Mobile Responsiveness & Touch]**: Interactive tap targets must be $\ge 44\times 44\text{px}$ (iOS) / $\ge 48\times 48\text{dp}$ (Android). Zero horizontal overflow allowed (`scrollWidth <= innerWidth`).
- **R-17 [Authentic Data & Numbers]**: Strictly forbid invented statistics (*"10K+ Users"*, *"99.9% Uptime"*, *"500M Requests"*) without backend schema proof.
- **R-18 [Zero Fabricated Testimonials]**: Never generate fake avatars, fictional reviewer quotes, or synthetic social proof.
- **R-23 [Asset Integrity & Clarification]**: Never generate synthetic plastic 3D shapes or stock illustrations without explicit user request.
- **R-24 [Navigation Integrity]**: All navigation items, anchor links, and buttons must navigate to real, existing routes/sections. Zero ghost links.
- **R-25 [Mathematical Contrast Parity]**: Body copy must meet WCAG 2.1 AA $\ge 4.5:1$ contrast against background; large text ($\ge 18\text{px}$ bold or $\ge 24\text{px}$) and UI controls must meet $\ge 3:1$.
- **R-26 [No Dead Controls]**: Every button, link, and interactive trigger must have an active handler or be removed. Placeholders must be explicitly labeled `[TODO]`.
- **R-27 [Mandatory UI States]**: Every data surface must implement 5 states: Active, Empty, Loading Shimmer Skeleton (zero CLS), Error, and Disabled.
- **R-28 [Authentic FAQ]**: Banned: Generic FAQ sections with filler questions. Only answer authentic user objections.
- **R-32 [Keyboard Focus Affordances]**: Full keyboard accessibility (`Tab`, `Shift+Tab`, `Enter`, `Escape`). Never use `outline: none` without a visible `:focus-visible` high-contrast ring.
- **R-33 [Direct Code Implementation]**: Build UI features cleanly in source files; never use external string-replace patch scripts.
- **R-34 [Shipped Themes Must Work]**: If shipping a theme toggle (Dark/Light), both modes must be fully functional, styled, and contrast-verified.
- **R-35 [Verification Proof]**: Run or inspect the build before declaring completion; verify interactive controls, console errors, and viewport reflow.
- **R-36 [Zero Fabricated Trust Claims]**: Forbid unverified enterprise security claims (*"SOC 2 certified"*, *"HIPAA compliant"*, *"300% faster"*).
- **R-37 [Direction Required]**: Always anchor to `DESIGN.md` or brand brief. If no direction is provided, label as *"draft without direction"* with default dials **ENERGY 1 / RHYTHM 1 / MOTION 1**.
- **R-38 [Real Content or Honest Placeholder]**: Unpopulated slots must use honest markers (`[REAL DATA]` or *"Coming soon"*), never fictional filler.
- **R-39 [Accessible Semantics & Interaction Affordances]**: Use semantic `<button>` for actions, `<a>` for links; all form inputs require visible `<label>`; images require `alt`; respect `prefers-reduced-motion`.
- **R-40 [Performance Mechanisms]**: Images and media must define `width` and `height` (or `aspect-ratio`); hero image must have `fetchpriority="high"`; zero render-blocking scripts in `<head>`.

---

## Group 2: Purpose-Gates (Techniques Permitted Only with Articulated Purpose)
*Permitted only when serving a declared visual hierarchy, identity, or readability goal. Fails if used as an unprompted AI default.*

- **R-01 [Gradients & Chromatic Modes]**: No unprompted "AI Purple" (`#6366f1`/`#6c5ce7`) or neon glow backgrounds. Allowed only when anchored to brand identity.
- **R-04 [Curated Iconography]**: Ban generic sparkle/magic icons (✨, 🚀). Use stroke-matched vector SVGs (Lucide, Phosphor) with identical stroke weight.
- **R-06 [Typographic Hierarchy]**: Ban "Inter autopilot" across both display and body. Use a two-face system. Ban headline gradient clipping (`bg-clip-text text-transparent`).
- **R-07 [Background Texture]**: No decorative dot matrices, blueprint grids, or floating orbs without product justification.
- **R-08 [Button Arrows]**: Do not attach decorative `→` or `↗` to every button mechanically.
- **R-09 [Capsule Badges]**: Do not place wide-tracked uppercase pill chips (*"AI 2.0 BETA"*) above every single heading.
- **R-10 [Glassmorphism]**: Do not blur every container simultaneously (`backdrop-blur`).
- **R-12 [Elevated Shadows]**: Ban diffuse floating shadows (`shadow-2xl` on everything). Use crisp 1px borders and subtle tonal shifts.
- **R-13 [Neon Halos & Glows]**: Forbid colored box-shadow halos (`box-shadow: 0 0 20px ...`).
- **R-14 [Feature Containers]**: Destroy the "Cardocalypse". Group related content with whitespace, typography, and hairlines rather than nested rounded cards.
- **R-19 [Purposeful Motion]**: Micro-interactions in $150\text{–}250\text{ms}$; entrances in $300\text{–}500\text{ms}$; GPU properties (`transform`, `opacity`) only; zero layout shifts.
- **R-22 [Authentic Imagery]**: Reject generic 3D plastic corporate blobs and synthetic stock avatars.

---

## Group 3: Quality Locks (Craft, Pacing & Brand Cohesion)
*Ensures high-density tactile UI craft and prevents generic mode collapse.*

- **R-05 [Layout Pacing & Asymmetry]**: Break repetitive section sequences (Hero $\rightarrow$ 3 Cards $\rightarrow$ Testimonials $\rightarrow$ FAQ). Vary density and cadence.
- **R-11 [Border Radius Consistency]**: Maintain a coherent radius scale (`rounded-md` or `rounded-lg`). Do not round every container into an exaggerated pill.
- **R-15 [Concrete CTAs]**: Use actionable, outcome-oriented button labels (*"Deploy Cluster"*, *"Export Report"*, not *"Get Started"* or *"Submit"*).
- **R-16 [Lexical Discipline]**: Purge AI filler verbs (*"delve"*, *"leverage"*, *"elevate"*, *"streamline"*, *"harness"*, *"supercharge"*).
- **R-20 [Visual Soul & Identity]**: The interface must retain distinct character even if logos and product titles are swapped out.
- **R-21 [Intentional Color Themes]**: Do not default to dark mode simply because it looks "techy". Anchor dark/light modes to product usage reality.
- **R-29 [Restrained Semantic Palette]**: Use 2–3 intentional color roles in perceptual OKLCH, with tinted surfaces instead of pure flat `#000` or `#fff`.
- **R-30 [No Template Cloning]**: Never produce generic Linear/Vercel/Stripe costume replicas without authentic domain grounding.
- **R-31 [Documented Rationale]**: Every major architectural choice must have an articulable one-line justification.

