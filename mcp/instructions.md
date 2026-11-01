# anti-slop-design MCP Instructions

Use this MCP server when the user asks to:
- "audit design" or "review design" or run a senior design critique (use `audit_design`)
- mathematically verify color contrast without hallucinating (use `check_contrast`)
- calibrate energy, rhythm, and motion to prevent sterile overcorrection (use `evaluate_liveliness`)
- scan code for AI slop tells and token violations (use `anti_slop_scan`)
- automatically fix detected AI slop tells (use `anti_slop_fix`)

### Core Tools:
- `audit_design`: Evaluates UI components against the 10-dimension Superfuture Craft Rubric, R-01 to R-40 Invariants, and Liveliness Dials. Returns ranked findings (`🚨 Blocking` -> `⚠️ Important` -> `✨ Polish`) with rule codes (R-XX), strengths, highest-leverage single change, and concrete code fixes.
- `check_contrast`: Mathematically calculates exact WCAG 2.1 relative luminance contrast ratios for text and UI.
- `evaluate_liveliness`: Prescribes visual levers for ENERGY (1-3), RHYTHM (1-3), and MOTION (1-3).
- `anti_slop_scan`: Deterministic AST/regex linting.
- `anti_slop_fix`: Automated remediation of mechanical tells.
