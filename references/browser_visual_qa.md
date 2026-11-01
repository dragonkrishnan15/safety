# Multi-Viewport Browser Visual Verification Protocol

Whenever building or refactoring a web interface, the agent must perform a closed-loop browser inspection before declaring success.

---

## 1. The Three-Viewport Matrix

Test the rendered page across 3 standard responsive widths:
1. **Mobile**: `375px × 667px` (iPhone SE / standard compact)
2. **Tablet**: `768px × 1024px` (iPad Portrait / medium tablet)
3. **Desktop**: `1440px × 900px` (Modern widescreen display)

---

## 2. Automated Diagnostic Invariants

Run the following checks via browser console evaluation or DOM queries:

### Invariant A: Zero Horizontal Overflow Leakage
```javascript
// Returns true if any element causes an unsightly horizontal scrollbar
document.documentElement.scrollWidth > window.innerWidth;
```
If `true`, locate the offending element immediately:
```javascript
Array.from(document.querySelectorAll('*')).filter(el => el.getBoundingClientRect().right > window.innerWidth);
```

### Invariant B: Broken Asset Check
```javascript
// Flags any image with a 404 or broken source
Array.from(document.querySelectorAll('img')).filter(img => !img.complete || img.naturalWidth === 0);
```

### Invariant C: Focus Affordance Parity
- Press `Tab` through all interactive controls (`<button>`, `<a>`, `<input>`).
- Confirm a visible, high-contrast `:focus-visible` ring appears on every control.
- Ensure focus order follows logical reading order without jumping.

### Invariant D: Zero Console Errors
- Confirm 0 uncaught JavaScript runtime exceptions or unhandled promise rejections.

---

## 3. The Bounded 2-Pass Review Limit
To prevent runaway token loops:
1. **Pass 1 (Audit)**: Identify the top 3 visual defects across the 3 viewports.
2. **Pass 2 (Fix & Verify)**: Apply fixes in one atomic patch and re-verify.
3. **Cease Iteration**: Halt polishing after Pass 2.
