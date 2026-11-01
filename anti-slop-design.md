# anti-slop-design: always-on frontend & UI craft rule

For EVERY request involving frontend web development, user interfaces, components, styling, landing pages, dashboards, or design (HTML, CSS, React, Vue, Svelte, Tailwind, Next.js, Astro), you MUST load and enforce the `anti-slop-design` skill before generating or editing code.

Skill location:
- `%USERPROFILE%\.gemini\config\skills\anti-slop-design\SKILL.md`
- `D:\anti-slop-design\SKILL.md`

---

## 1. Automatic Frontend Detection & Trigger Gate
Whenever a prompt touches UI, layout, styling, or frontend files (`.html`, `.css`, `.jsx`, `.tsx`, `.vue`, `.svelte`, `.astro`), emit this craft header before writing code:

`[CRAFT][ANCHOR <genre/reference>][COLOR <oklch-tokens>][TYPE <display+body>][SURFACE <Persuade|Operate|Read|Experience>][DIALS ENERGY 1-3 | RHYTHM 1-3 | MOTION 1-3]`

- **Liveliness Dials (R-37 Anti-Sterility)**: ENERGY (1: Calm, 2: Balanced, 3: Expressive) | RHYTHM (1: Uniform, 2: Structured, 3: Dynamic) | MOTION (1: Micro-hover, 2: Transitions, 3: Choreography). Fallback for unbranded drafts: `ENERGY 1 / RHYTHM 1 / MOTION 1`.

---

## 2. Hard Anti-Slop Constraints (Zero Tolerance)

1. **NO "AI Purple" / Neon Mode Collapse**:
   - Strictly forbidden: `#6366f1`, `#6c5ce7`, unprompted Tailwind `indigo-*`/`violet-*`, cyan/magenta box-shadow glows (`shadow-[0_0_*]`), and purple-to-blue linear gradient heroes.
   - Anchor colors to the project's authentic identity using **OKLCH** tokens with verified dark/light contrast parity (WCAG 2.1 AA 4.5:1 floor).

2. **NO "AI Beige" Overcorrection**:
   - Do not default to the 2026 stone-50 cream background (`#faf8f5`) + italic serif display + sage green triad unless explicitly required by brand identity.

3. **NO Unconfigured Inter Autopilot**:
   - Never use Inter across both headers and body.
   - Pair an intentional display typeface (*Geist*, *Space Grotesk*, *Outfit*, *Playfair Display*, *Cinzel*, *Bricolage Grotesque*, *JetBrains Mono*) with an optimized reading face.
   - Never clip gradients on headlines (`bg-clip-text text-transparent`).
   - Body font-size MUST be at least **16px (1rem)**.
   - Body line measure MUST NOT exceed **75ch**.

4. **NO Cardocalypse**:
   - Never wrap every piece of content in duplicate nested rounded cards with redundant padding.
   - Group related content through typographic scale, whitespace rhythm, and subtle hairlines.
   - Strictly forbidden: side-tab accent stripes (`border-l-4`) colliding with rounded card corners (`rounded-lg`).

5. **NO Emojis as UI Icons**:
   - Never use 🚀, ✨, 🔥, ✦, ⌁, ↗ in buttons, navbars, or feature lists. Use stroke-matched vector SVGs (Lucide, Heroicons).
   - No pulsing status dots (`animate-ping`) on static marketing surfaces.

6. **Mandatory 5-State Completeness**:
   - You must never generate a "happy-path only" screen. Every view must implement:
     1. Empty State (illustrated onboarding + primary CTA)
     2. Loading / Shimmer Skeleton (matching content geometry)
     3. Error State (human-readable diagnostic + inline retry button)
     4. Disabled State (`opacity: 0.5`, `cursor: not-allowed`, `aria-disabled="true"`)
     5. Keyboard Focus (`:focus-visible` high-contrast outline ring; NEVER `outline: none` alone)

---

## 3. Mandatory Pre-Commit Craft Verification

Before presenting completed frontend code or claiming completion:
1. Run the deterministic craft detector:
   ```powershell
   powershell -ExecutionPolicy Bypass -File "%USERPROFILE%\.gemini\config\skills\anti-slop-design\scripts\slop_detector.ps1" -Target "<target-path>"
   ```
2. The build fails if ANY high-severity tell is detected. Fix all violations in one batch before completing the turn.

---

## 4. Senior Design Audit Command ("audit design")

Whenever the user enters `audit design`, `audit the design`, or requests a senior UI critique:
1. Activate the **Superfuture 10-Dimension Craft Rubric**:
   - Hierarchy & Layout | Typography | Spacing & Rhythm | Color & Contrast | Motion | Component States (5-State) | Accessibility | Responsiveness | Content & Copy | Consistency & Brand Tokens.
2. Structure the review into ranked severity tiers:
   - 🚨 **Blocking** (WCAG AA failure, responsive breaks, unhandled states)
   - ⚠️ **Important** (Hierarchy damage, typographic flaws, density issues)
   - ✨ **Polish** (Refinements in optical kerning, transition easing)
3. Highlight **Strengths (2–4 Highlights)** and the **Highest-Leverage Single Change**.
4. Deliver concrete, line-level code fixes (Tailwind classes, CSS rules, or markup), never vague aesthetic commentary.
