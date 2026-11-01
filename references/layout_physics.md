# Layout Physics: Eliminating the Bento Box & Cardocalypse Clichés

## The Diagnostic: Why AI Relies on "Cardocalypse"
Generative models default to wrapping every chunk of content inside a bordered, rounded box (`.card`) with uniform 24px padding and a shadow because it avoids solving the hard problems of **spatial hierarchy**, **typographic rhythm**, and **whitespace balancing**.

When an interface has 12 separate cards on a screen, the eye perceives a wall of identical noise. Nothing leads. Nothing recedes.

---

## 1. The Container Hierarchy Rule
Use boxes only when content represents an **independently moveable or selectable entity** (e.g. an email thread item, a draggable board card, or a discrete purchase tier).

For static content, replace boxes with:
1. **Typographic Alignment**: A strong display heading + single paragraph with generous margins.
2. **Hairline Dividers**: A clean `1px solid var(--border-subtle)` line above or below a section.
3. **Background Shift**: Alternating between subtle surface layers (e.g. `var(--surface-base)` and `var(--surface-sunken)`).

---

## 2. Breaking the 3-Column Feature Grid Cliché
Unguided AI models inevitably generate:
`[Centered Heading] -> [Subheader] -> [3 Equal Cards in a Row]`

### Human-Authored Alternatives:
- **The Split Hero**: A 60/40 asymmetric layout where the left column houses a focused, authoritative headline and the right column houses a dense interactive live preview or interactive component.
- **The Alternating Linear Walkthrough**: Alternating left-text/right-visual sections connected by a continuous vertical spine.
- **The Dense Data Ledger**: For operational tools, a clean tabular view with sorting headers, high-density rows, and right-aligned numeric data, completely eliminating cards.

---

## 3. The Bento Grid Antidote
If a Bento Grid is used, it must follow **Visual Mass Proportions**:
- **Anchor Cell (40–50% area)**: The single primary feature or interactive artifact leads visually.
- **Supporting Cells (20–30% area)**: Secondary metrics or metadata.
- **Tertiary Cells (10–15% area)**: Compact status chips or direct link affordances.
Never make 4 identical rectangular cards with different color dots and call it a bento grid.
