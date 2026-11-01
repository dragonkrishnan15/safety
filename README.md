# Anti-Slop Design & Senior Interface Engineering Engine (v3.2.0)

<p align="center">
  <img src="https://img.shields.io/badge/Status-Production--Ready-success?style=flat-square" alt="Status" />
  <img src="https://img.shields.io/badge/MCP-Protocol%202.0-blueviolet?style=flat-square" alt="MCP" />
  <img src="https://img.shields.io/badge/License-MIT-blue?style=flat-square" alt="License" />
  <img src="https://img.shields.io/badge/Platform-Windows%20%7C%20macOS%20%7C%20Linux-orange?style=flat-square" alt="Platform" />
  <img src="https://img.shields.io/badge/Dependencies-Zero-brightgreen?style=flat-square" alt="Dependencies" />
</p>

> **The Universal Anti-Homogeneity, Visual Craft, Cognitive Scaffolding & Autonomous MCP Engine for AI Coding Agents.**  
> *Instantly equips Antigravity, Claude Desktop / Claude Code, Cursor, Windsurf, Devin, and Codex with senior design taste, R-01..R-40 invariant rules, and zero-hallucination WCAG math.*

---

## What is "AI Slop" in Digital Interface Design?

As defined in empirical research (*The Architecture of AI Slop in Digital Interface Design*, 2026), AI slop is not broken UI; it is **design without an author**: the statistical average of ten thousand SaaS templates rendered with technical competence and superficial polish, yet devoid of human intentionality or contextual alignment.

### Canonical Mode Collapse vs. Human Craft Standard

| Interface Layer | The AI Slop Default (Mode Collapse) | The Human Craft Standard (Anti-Slop Engine) |
| :--- | :--- | :--- |
| **Color Palette** | Neon cyan halos over saturated AI indigo (`#63...f1` / `#6c...e7`). | **Semantic OKLCH Tokens**: Perceptual lightness balance, dark mineral surfaces. |
| **Overcorrection** | 2026 "AI Beige": Warm cream surfaces (`stone-50` tone) + serif h1 + sage accent. | **Anchored Identity**: Custom palettes sampled from real brand identity and context. |
| **Typography** | Unconfigured Inter default applied uniformly across all elements. | **Two-Font Hierarchy**: Distinct display face paired with high-legibility body (**16px floor**). |
| **Heading Style** | Flashy gradient text clipping (`clip-path` gradient masking or transparent text fills). | **Solid High-Contrast Typography**: Scaled weight hierarchy with crisp text rendering. |
| **Spatial Layout** | **Cardocalypse**: Nested cards inside cards with compounding 16px/24px padding. | **Gestalt Visual Grouping**: Asymmetric rhythm, subtle lightness shifts, 1px hairlines. |
| **Corner Details** | Left border accent stripes (`border-l-4`) colliding with rounded card corners. | **Rectilinear Flush Containers** or inline status badge chips with zero radius collisions. |
| **Iconography** | Unicode emojis (🚀, ✨, 🔥, ✦) masquerading as interface button icons. | **Stroke-Matched Vector SVGs**: Consistent 1.5px/2px stroke weights (Lucide, Heroicons). |
| **State Completeness** | "Happy-path only" static mockups with missing edge cases. | **Full 5-State Matrix**: Every view accounts for Empty, Loading, Error, Disabled, and Focus. |

---

## Cognitive Architecture & Agent Pipeline

```
┌────────────────────────────────────────────────────────────────────────┐
│                        THE COGNITIVE DUAL-ENGINE                       │
├───────────────────────────────────┬────────────────────────────────────┤
│   ENGINEERING GEAR: claude-thinking│     CRAFT GEAR: anti-slop-design   │
├───────────────────────────────────┼────────────────────────────────────┤
│ • Triage Gate: [ACCESS][SIZE]     │ • Craft Gate: [CRAFT][ANCHOR]      │
│ • Pre-Mortem Failure Stress-Test  │ • 4 Surface Modes: Persuade,       │
│ • Atomic Checkpoint & Rollback    │   Operate, Read, Experience        │
│ • Bug Regression Proof Engine     │ • Liveliness Dials: Energy, Rhythm │
│ • Automated Scorecard Auditor     │ • Zero-Hallucination WCAG 2.1 Math │
└───────────────────────────────────┴────────────────────────────────────┘
                                     │
                                     ▼
┌────────────────────────────────────────────────────────────────────────┐
│                       MCP TOOL SUITE (STDIO 2.0)                       │
├────────────────┬───────────────────┬───────────────────┬───────────────┤
│  audit_design  │  check_contrast   │evaluate_liveliness│ anti_slop_fix │
└────────────────┴───────────────────┴───────────────────┴───────────────┘
```

---

## Universal Multi-Agent Installation

### Option 1: Direct from GitHub (Instant, Zero Setup)

You can run and install directly from your GitHub repository:

```bash
# 1-Line Universal Installer directly from GitHub
npx github:<your-username>/anti-slop-design install
```

#### In-Chat Prompt for ANY AI Agent (Antigravity, Claude, Cursor, Windsurf)
Simply prompt your AI agent during chat:
> *"Install and activate the Anti-Slop Interface Craft skill and MCP server from https://github.com/<your-username>/anti-slop-design"*

Or instruct your agent to run:
```bash
git clone https://github.com/<your-username>/anti-slop-design.git ~/.gemini/config/skills/anti-slop-design && node ~/.gemini/config/skills/anti-slop-design/bin/install.js
```

### Option 2: Via NPM Registry

```bash
npx anti-slop install
```

The universal installer automatically configures:
1. **Google Antigravity & Gemini CLI**: Registers the skill in `~/.gemini/config/skills/anti-slop-design/`, sets up the MCP server in `mcp_config.json`, and installs tool schema manifests.
2. **Claude Desktop**: Auto-detects and configures the stdio MCP server in `claude_desktop_config.json`.
3. **Cursor IDE**: Drops the configured `.cursorrules` into the target workspace.
4. **Claude Code / Windsurf / Codex**: Creates universal `AGENTS.md` and `CLAUDE.md` steering guides.

---

## Model Context Protocol (MCP) Integration

The built-in MCP server (`bin/anti-slop-mcp.js`) runs natively over `stdio` with **zero external dependencies** on Windows, macOS, and Linux.

### Claude Desktop (`claude_desktop_config.json`)

#### Running directly via GitHub:
```json
{
  "mcpServers": {
    "anti-slop-design": {
      "command": "npx",
      "args": ["-y", "github:<your-username>/anti-slop-design", "mcp"]
    }
  }
}
```

#### Or using local installed path:
```json
{
  "mcpServers": {
    "anti-slop-design": {
      "command": "node",
      "args": ["<PATH_TO_HOME>/.gemini/config/skills/anti-slop-design/bin/anti-slop-mcp.js"]
    }
  }
}
```

### Cursor IDE Settings
In Cursor Settings -> Features -> MCP -> Add New MCP Server:
- **Name**: `anti-slop-design`
- **Type**: `command`
- **Command**: `npx -y github:<your-username>/anti-slop-design mcp`

### Antigravity (`~/.gemini/config/mcp_config.json`)
```json
{
  "mcpServers": {
    "anti-slop-design": {
      "command": "node",
      "args": ["path/to/anti-slop-design/bin/anti-slop-mcp.js"]
    }
  }
}
```

---

## Available MCP Tools

Once installed, your AI agent can natively invoke these 5 deterministic craft tools:

| MCP Tool | Capability | Input Signature |
| :--- | :--- | :--- |
| `audit_design` | 10-dimension Superfuture senior design review with ranked triage and auto-discovery. | `{ target?: string, mode?: string, dials?: object }` |
| `check_contrast` | Exact WCAG 2.1 relative luminance calculator (<2ms). Returns contrast ratio & AA/AAA status. | `{ foreground: string, background: string }` |
| `evaluate_liveliness` | Lever prescription engine for **ENERGY**, **RHYTHM**, and **MOTION** dials. Prevents sterile overcorrection. | `{ energy: number, rhythm: number, motion: number, surface?: string }` |
| `anti_slop_scan` | Deterministic AST & regex scanner flagging 18 canonical AI slop tells with line numbers. | `{ target: string }` |
| `anti_slop_fix` | Autonomous mechanical tell remediation with automatic `.bak` rollback safety. | `{ target: string }` |

---

## Invariant Rule Registry (R-01 to R-40)

The engine enforces 40 non-negotiable architectural invariants:

- **Hard Gates (R-01 to R-15)**: Instant rejection for gradient text on dark backgrounds, unconfigured Inter defaults, compound nested cards, non-standard icon strokes, missing keyboard focus rings, and contrast violations.
- **Purpose Gates (R-16 to R-30)**: Surface-mode calibration (Persuade, Operate, Read, Experience). Dashboards enforce high information density; marketing pages enforce deliberate pacing.
- **Quality Locks (R-31 to R-40)**: Responsive resilience, 5-state operational completeness, fluid type scales (`clamp()`), and zero-hallucination color token isolation.

---

## Liveliness Dials (Anti-Sterility System)

Eliminates the failure mode where AI overcorrects slop into sterile grey boxes. Declaring dials from 1 to 5 calibrates intentional craft:

- **ENERGY (1–5)**: Controls chromatic presence, surface saturation, and accent contrast (from utilitarian monochrome to vivid editorial confidence).
- **RHYTHM (1–5)**: Controls spatial density, asymmetric container distribution, and typographic scale contrast.
- **MOTION (1–5)**: Controls micro-interactions, spring physics, hover scale responsiveness, and entrance staggered reveals.

---

## CLI Commands

Run directly via `npx`:

```bash
# 10-dimension Superfuture review & craft scorecard
npx anti-slop audit [path]

# Scan for mechanical AI slop tells
npx anti-slop scan [path]

# Auto-remediate tells in-place
npx anti-slop fix [path]

# Autonomous closed-loop healing (scan + fix + browser inspect)
npx anti-slop heal [path]

# Measure design system token discipline & entropy
npx anti-slop score [path]

# Initialize DESIGN.md and PRODUCT.md governance templates
npx anti-slop init

# Install Git pre-commit hook to block slop in CI/CD
npx anti-slop hook
```

---

## Commercial Distribution & Online Sales Guide

### 1. Publishing to NPM Registry
To enable `npx anti-slop install` globally:
```bash
npm login
npm publish --access public
```

### 2. Packaging for Gumroad / Lemon Squeezy
- **Buyer Assets**:
  1. Complete zip archive with pre-configured project repository.
  2. Quickstart guide with 1-line installation commands.
  3. Pre-built production design systems (`DESIGN.md`, `PRODUCT.md`, OKLCH tokens).
  4. Access to private GitHub repository for lifetime updates.
- **Recommended Price Points**:
  - **Solo Developer License**: \$29 – \$49 (single developer, unlimited personal & client projects).
  - **Team / Agency License**: \$99 – \$199 (full team access, CI/CD pre-commit hooks, multi-seat).

### 3. Listing on Agent Registries
- [skills.sh](https://skills.sh) / Agent Skills Registry
- Cursor Directory / Awesome Cursor Rules
- Claude Desktop MCP Registry ([glama.ai/mcp/servers](https://glama.ai/mcp/servers), [mcp.so](https://mcp.so))

---

## Repository Anatomy

```
anti-slop-design/
├── SKILL.md                          # Primary agent governance directive (v3.2.0)
├── README.md                         # Public documentation & installation guide
├── LICENSE                           # MIT License
├── package.json                      # NPM executable configuration
├── plugin.json                       # Antigravity plugin manifest
├── bin/
│   ├── anti-slop.js                  # Cross-platform CLI runner
│   ├── anti-slop-mcp.js              # Standalone stdio MCP server
│   └── install.js                    # 1-command multi-agent installer
├── mcp/
│   ├── audit_design.json             # Superfuture review tool schema
│   ├── check_contrast.json           # WCAG 2.1 contrast tool schema
│   ├── evaluate_liveliness.json      # Energy/Rhythm/Motion dial schema
│   ├── anti_slop_scan.json           # Deterministic AST scanner schema
│   ├── anti_slop_fix.json            # Autonomous remediator schema
│   └── instructions.md               # MCP runtime agent instructions
├── templates/
│   ├── DESIGN.template.md            # Persistent project visual tokens & font scale
│   └── PRODUCT.template.md           # Durable product truth & verified metrics
├── references/
│   ├── rule_registry_r01_r40.md      # R-01 to R-40 Invariant Rule Registry
│   ├── liveliness_dials.md           # Energy, Rhythm, Motion calibration guide
│   ├── superfuture_design_review.md  # 10-dimension audit rubric
│   ├── tells_taxonomy.md             # 18 canonical slop tells & remediation recipes
│   ├── surface_modes.md              # 4 Visitor Modes (Persuade, Operate, Read, Experience)
│   ├── typography_and_color.md       # Two-font pairings & OKLCH color token architecture
│   ├── layout_physics.md             # Bento flattener & asymmetric rhythm standards
│   └── operational_states.md         # 5-state completeness implementation checklists
├── scripts/
│   ├── slop_detector.ps1             # Deterministic AST/regex & Auto-Fix engine
│   ├── slop_detector.sh              # Deterministic Bash/POSIX linting engine
│   ├── autonomous_healer.ps1         # Closed-loop scan-repair-verify orchestrator
│   └── craft_scorecard.ps1           # Design system token discipline & entropy auditor
└── adapters/
    ├── .cursorrules                  # Drop-in rules for Cursor IDE
    ├── CLAUDE.md                     # Drop-in rules for Claude Code & Desktop
    ├── AGENTS.md                     # Drop-in rules for Antigravity, Codex, Devin
    └── SYSTEM_PROMPT.md              # Universal master prompt for any custom LLM
```

---

## License
MIT License. Free to use, modify, and distribute across all AI agent workflows.
