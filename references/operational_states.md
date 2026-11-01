# Operational State Completeness Reference

Generative coding models routinely omit edge-case states because they optimize for static demo screenshots. Professional frontend engineering requires complete state coverage.

---

## 1. Empty State
- **When**: A list, dashboard, table, or cart has zero records.
- **Rules**:
  - Never leave a blank container or empty table header.
  - Provide a clear, friendly headline describing what will live here.
  - Include 1 primary action button that starts the creation or import flow.
  - Optionally offer a sample/template import option.

```html
<div class="empty-state" role="status">
  <div class="empty-icon" aria-hidden="true">
    <svg ...><!-- stroke-matched SVG --></svg>
  </div>
  <h3>No Active Experiments</h3>
  <p>Create your first neural simulation or import a pre-configured challenge dataset.</p>
  <div class="empty-actions">
    <button class="btn btn-primary">New Simulation</button>
    <button class="btn btn-secondary">Load XOR Sample</button>
  </div>
</div>
```

---

## 2. Loading / Skeleton State
- **When**: Asynchronous data is being fetched or computed.
- **Rules**:
  - Avoid intrusive full-screen blocking spinners.
  - Match skeleton shapes to the exact geometry of incoming cards/tables to prevent cumulative layout shift (CLS).
  - Use subtle shimmer animations (`transform: translateX()`), not heavy opacity pulses.

```css
.skeleton-box {
  background: linear-gradient(
    90deg,
    var(--surface-sunken) 25%,
    var(--surface-border) 50%,
    var(--surface-sunken) 75%
  );
  background-size: 200% 100%;
  animation: shimmer 1.6s infinite ease-in-out;
  border-radius: 4px;
}

@keyframes shimmer {
  0% { background-position: 200% 0; }
  100% { background-position: -200% 0; }
}
```

---

## 3. Error State
- **When**: Network request fails, input validation errors occur, or calculation overflows.
- **Rules**:
  - Never fail silently or crash the interface.
  - Provide human-readable diagnostic messages (no raw stack traces in UI).
  - Always provide an immediate recovery mechanism: a "Retry" or "Reset to Default" button.

---

## 4. Disabled State
- **When**: An action cannot currently be taken (e.g. form is incomplete or process is currently computing).
- **Rules**:
  - Visual distinction: reduce opacity (`0.45`–`0.55`), `cursor: not-allowed`.
  - Accessibility: set `aria-disabled="true"`.
  - Provide tooltip or helper text explaining *why* the action is disabled and what is required to enable it.

---

## 5. Keyboard Focus State
- **When**: A user navigates via keyboard (`Tab`, `Shift+Tab`).
- **Rules**:
  - **NEVER** use `outline: none` without a visible replacement!
  - Use `:focus-visible` with a high-contrast ring and offset:
    ```css
    :focus-visible {
      outline: 2px solid var(--color-primary);
      outline-offset: 2px;
    }
    ```
