# Persistent Design Governance: The PRODUCT.md and DESIGN.md Architecture

## Why Prompt-Only Guardrails Eventually Drift
Without persistent context, coding agents suffer from **attractor decay**:
- **Prompt 1**: The agent follows your anti-slop rules because the prompt is fresh.
- **Prompt 4**: The conversation history fills with code diffs, compressing the initial prompt instructions.
- **Prompt 8**: The agent falls back to probabilistic mode collapse, generating default Tailwind slate, Inter font, and `#6366f1` purple buttons.

## The Dual-File Solution
Decouple product identity from visual design tokens by maintaining two durable markdown files in the project root:

1. **`PRODUCT.md`**: Defines **what** the product is (audience, domain truths, voice register, verified capability metrics). Never pollutes product truth with CSS variables.
2. **`DESIGN.md`**: Defines **how** the product looks (declared display/body font pairing, OKLCH color tokens, spacing scale, component kit primitives, and surface mode).

## The Kit Consumption Rule
Whenever an agent builds or refactors a screen:
1. It MUST read `DESIGN.md` first.
2. It MUST consume declared global classes (e.g. `.btn-primary`, `.panel-surface`, `.text-body`) rather than inventing ad-hoc inline styles.
3. If a proposed design choice conflicts with `DESIGN.md` (e.g. adding a new corner radius or font), the agent must halt and request confirmation rather than quietly introducing visual drift.
