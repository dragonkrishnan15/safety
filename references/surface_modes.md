# The Four Visitor Modes

AI agents consistently fail when they treat every screen with the same "marketing SaaS template" aesthetic. Assigning a surface mode governs layout density, visual volume, and component choices.

---

## 1. Mode: PERSUADE
- **Target Surfaces**: Landing pages, product showcases, pricing pages, marketing campaigns.
- **Primary Goal**: Captivate attention, establish brand differentiation, earn trust, drive conversion.
- **Craft Mandates**:
  - **Visuals**: Authentic photography, genuine screenshots, or custom architectural diagrams. NO synthetic 3D plastic blobs or generic stock photos.
  - **Hero**: Clear statement of category leadership with 1 primary call to action.
  - **Structure**: Varied vertical rhythm (not just hero + 3-card grid + 4-column stats + pricing).
  - **Copy**: Concrete product capabilities, verifiable numbers, zero antithesis slogans (*"It's not just X..."*).

---

## 2. Mode: OPERATE
- **Target Surfaces**: Dashboards, database viewers, data tables, IDEs, settings dialogs, workflow builders.
- **Primary Goal**: Rapid task execution, data scanability, operational clarity, minimal cognitive fatigue.
- **Craft Mandates**:
  - **Density**: Higher information density, compact controls (32px–36px button heights).
  - **Colors**: Highly restrained; colors are strictly semantic (Success, Error, Warning, Active, Selected).
  - **Layout**: Data grids with fixed headers, sticky toolbars, clear column alignment, and sorting affordances.
  - **Hierarchy**: No decorative gradients or marketing hero cards inside data areas.
  - **Affordances**: Native form controls, explicit keyboard shortcuts, high-contrast focus rings.

---

## 3. Mode: READ
- **Target Surfaces**: Documentation indices, technical articles, API references, changelogs.
- **Primary Goal**: Sustained reading comprehension, effortless scanning, quick retrieval of answers.
- **Craft Mandates**:
  - **Body Floor**: Minimum 16px (1rem), ideally 17px–18px for long-form prose.
  - **Line Height**: Generous line-height (1.65–1.8).
  - **Line Measure**: Strict reading measure constraint: `max-width: 68ch` to `75ch`. Never allow paragraphs to span 1200px viewports.
  - **Code Blocks**: Dedicated monospace font (e.g. JetBrains Mono, Fira Code), copy button, syntax highlighting, subtle contrast borders.
  - **Navigation**: Sticky table of contents and clear breadcrumbs.

---

## 4. Mode: EXPERIENCE
- **Target Surfaces**: Portfolios, creative agency exhibits, sound/media labs, interactive visualizations.
- **Primary Goal**: Showcase creative or technical capability as the centerpiece.
- **Craft Mandates**:
  - **Interface Chrome**: UI controls recede into subtle, non-intrusive HUDs so the canvas/artifact leads from pixel zero.
  - **Interaction**: Intentional, responsive gestures, subtle sound design or smooth canvas transitions.
  - **Aesthetics**: Bold, idiosyncratic, memorable styling anchored in the creative work.
