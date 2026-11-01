# Anti-Slop Design & Senior Interface Engineering Engine (v3.2.0)

<p align="center">
  <img src="https://img.shields.io/badge/Status-Production--Ready-success?style=for-the-badge" alt="Status" />
  <img src="https://img.shields.io/badge/MCP-Protocol%202.0-blueviolet?style=for-the-badge" alt="MCP" />
  <img src="https://img.shields.io/badge/License-MIT-blue?style=for-the-badge" alt="License" />
  <img src="https://img.shields.io/badge/Platform-Windows%20%7C%20macOS%20%7C%20Linux-orange?style=for-the-badge" alt="Platform" />
  <img src="https://img.shields.io/badge/Dependencies-Zero-brightgreen?style=for-the-badge" alt="Dependencies" />
</p>

> **The Universal Anti-Homogeneity, Visual Craft, Cognitive Scaffolding & Autonomous MCP Engine for AI Coding Agents.**  
> *Instantly equips Antigravity, Claude Desktop / Claude Code, Cursor, Windsurf, Devin, and Codex with senior design taste, R-01..R-40 invariant rules, and zero-hallucination WCAG math.*

---

## ⚡ What is "AI Slop" in Digital Interface Design?

As defined in empirical research (*The Architecture of AI Slop in Digital Interface Design*, 2026), AI slop is not broken UI; it is **design without an author**: the statistical average of ten thousand SaaS templates rendered with technical competence and superficial polish, yet devoid of human intentionality or contextual alignment.

### The Canonical "Hall of Slop" vs. Human Craft

| Interface Layer | 🚫 The AI Slop Default (Probabilistic Mode Collapse) | 💎 The Human Craft Standard (Anti-Slop Engine) |
| :--- | :--- | :--- |
| **Color Palette** | "AI Purple" saturation (`#6366f1`, `#6c5ce7`, indigo/violet) with glowing cyan neon halos. | **Semantic OKLCH Tokens**: Balanced perceptual lightness, tinted dark mineral surfaces (never pure `#000000`). |
| **The Overcorrection** | 2026 "AI Beige": Warm cream (`#faf8f5`) + Fraunces serif h1 + sage green accent. | **Anchored Identity**: Custom palettes sampled from real physical brands or structural genres. |
| **Typography** | Unconfigured Inter default applied uniformly across headers, labels, and body text. | **Two-Font Hierarchy**: Characterful display face paired with high-legibility body (strict **16px floor**). |
| **Heading Style** | Flashy gradient text clipping (`bg-clip-text text-transparent` or `-webkit-background-clip: text`). | **Solid High-Contrast Typography**: Scaled weight hierarchy with crisp rendering and zero contrast degradation. |
| **Spatial Layout** | **Cardocalypse**: Compounding nested cards inside cards with redundant 16px/24px padding. | **Gestalt Visual Grouping**: Asymmetric rhythm, subtle surface lightness shifts, and crisp 1px hairlines. |
| **Corner Details** | Side-tab colored stripes (`border-l-4`) colliding with rounded card corners (`rounded-lg`). | **Rectilinear Flush Containers** or inline status badge chips with zero radius conflicts. |
| **Iconography** | Unicode emojis (🚀, ✨, 🔥, ✦) masquerading as interface icons in buttons and headers. | **Stroke-Matched Vector SVGs**: Consistent 1.5px/2px stroke weights (Lucide, Heroicons, Phosphor). |
| **State Completeness** | "Happy-path only" static mockups; zero empty, loading, error, or disabled states. | **Full 5-State Matrix**: Every view accounts for Empty, Skeleton Shimmer, Error, Disabled, and `:focus-visible`. |

---

## 🚀 1-Command Universal Installation

### Option A: Direct from GitHub (Instant, Zero Setup)

You can run and install directly from the GitHub repository without needing an npm package:

```bash
# 1-Line Universal Installer directly from GitHub
npx github:<your-username>/anti-slop-design install
```

#### 🤖 In-Chat Prompt for ANY AI Agent (Antigravity, Claude, Cursor, Windsurf)
Simply prompt your AI agent:
> *"Install and activate the Anti-Slop Interface Craft skill and MCP server from https://github.com/<your-username>/anti-slop-design"*

Or tell your agent to run:
```bash
git clone https://github.com/<your-username>/anti-slop-design.git ~/.gemini/config/skills/anti-slop-design && node ~/.gemini/config/skills/anti-slop-design/bin/install.js
```

### Option B: Via NPM (Once Published)

```bash
npx anti-slop install
```

The universal installer automatically configures:
1. **Google Antigravity & Gemini CLI**: Registers the skill in `~/.gemini/config/skills/anti-slop-design/`, sets up the MCP server in `mcp_config.json`, and installs tool schemas.
2. **Claude Desktop**: Configures the stdio MCP server in `claude_desktop_config.json`.
3. **Cursor IDE**: Drops the configured `.cursorrules` into your project root.
4. **Claude Code / Windsurf / Codex**: Creates universal `AGENTS.md` and `CLAUDE.md` steering guides.

---

## 🛠️ Model Context Protocol (MCP) Integration

The built-in MCP server (`bin/anti-slop-mcp.js`) runs natively over `stdio` with **zero external npm dependencies** on any platform (Windows, macOS, Linux).

### Claude Desktop (`claude_desktop_config.json`)

#### Directly from GitHub:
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

#### Or Local Installed Path:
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

### Cursor IDE MCP Settings

Add a new MCP server in Cursor Settings -> Features -> MCP:
- **Name**: `anti-slop-design`
- **Type**: `command`
- **Command**: `npx -y github:<your-username>/anti-slop-design mcp`
*(or `npx anti-slop mcp` if installed globally)*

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

## 🧰 Available MCP Tools

Once installed, your AI agent can natively invoke these 5 deterministic craft tools:

| MCP Tool | Description | Input Arguments |
| :--- | :--- | :--- |
| `audit_design` | Executes a **10-dimension Superfuture senior design review** with ranked triage (🚨 Blocking, ⚠️ Important, ✨ Polish) and Rule of 3 bounding. Auto-discovers UI files if no target is passed. | `{ "target"?: "src/App.tsx", "mode"?: "operate", "dials"?: "{\"energy\": 4}" }` |
| `check_contrast` | **Zero-hallucination WCAG 2.1 relative luminance calculator** (<2ms). Returns exact ratio and AA/AAA compliance for normal, large text, and UI components. | `{ "foreground": "#3b82f6", "background": "#ffffff" }` |
| `evaluate_liveliness` | Lever prescription engine for **ENERGY**, **RHYTHM**, and **MOTION** dials. Prevents sterile overcorrection. | `{ "energy": 4, "rhythm": 3, "motion": 2, "surface": "dashboard" }` |
| `anti_slop_scan` | Deterministic AST & regex scanner flagging 18 canonical AI slop tells with line numbers and severity. | `{ "target": "src/components/Card.tsx" }` |
| `anti_slop_fix` | Autonomous mechanical tell remediation with automatic `.bak` rollback safety. | `{ "target": "src/components/Hero.tsx" }` |

---

## 🏛️ Invariant Rule Registry (R-01 to R-40)

The engine enforces 40 non-negotiable architectural invariants grouped into three tiers:

- **Hard Gates (R-01 to R-15)**: Instant rejection for gradient text on dark backgrounds, unconfigured Inter defaults, compound nested cards, non-standard icon strokes, missing keyboard focus rings, and contrast violations.
- **Purpose Gates (R-16 to R-30)**: Surface-mode calibration (Persuade, Operate, Read, Experience). Dashboards enforce high information density; marketing pages enforce deliberate pacing.
- **Quality Locks (R-31 to R-40)**: Responsive resilience, 5-state operational completeness, fluid type scales (`clamp()`), and zero-hallucination color token isolation.

---

## 🎛️ Liveliness Dials (Anti-Sterility System)

The engine eliminates the common failure where agents overcorrect AI slop into sterile, lifeless grey boxes. By declaring three dials from 1 to 5, the agent crafts the exact intended personality:

- **ENERGY (1–5)**: Controls chromatic presence, surface saturation, and accent contrast (from quiet utilitarian monochrome to vivid editorial confidence).
- **RHYTHM (1–5)**: Controls spatial density, asymmetric container distribution, and typographic scale contrast.
- **MOTION (1–5)**: Controls micro-interactions, spring physics, hover scale responsiveness, and entrance staggered reveals.

---

## 💻 CLI Commands

Run directly via `npx`:

```bash
# Audit design with 10-dimension Superfuture review
npx anti-slop audit [path]

# Scan for mechanical AI slop tells
npx anti-slop scan [path]

# Auto-remediate tells in-place
npx anti-slop fix [path]

# Autonomous closed-loop healing (scan + fix + browser inspect)
npx anti-slop heal [path]

# Design system entropy & token discipline scorecard
npx anti-slop score [path]

# Initialize DESIGN.md and PRODUCT.md governance templates
npx anti-slop init

# Install Git pre-commit hook to block slop in CI/CD
npx anti-slop hook
```

---

## 💰 Commercial Distribution & Online Sales Guide

If you are distributing or selling this package online (e.g. on **Gumroad**, **Lemon Squeezy**, or **Agent Marketplaces**):

### 1. Publishing to npm

To make `npx anti-slop install` and `npx anti-slop mcp` work globally for every buyer:

```bash
# 1. Login to your npm account
npm login

# 2. Publish package to the public registry
npm publish --access public
```

### 2. Packaging for Gumroad / Lemon Squeezy

Create a customer-ready digital download:
- **What the buyer receives**:
  1. A `.zip` archive containing the pre-configured project repository.
  2. Quickstart PDF / Markdown guide with 1-line installation commands.
  3. Pre-made high-craft templates (`DESIGN.md`, `PRODUCT.md`, OKLCH tokens).
  4. Access to private GitHub repository for automated updates.
- **Recommended Price Points**:
  - **Solo Developer License**: \$29 – \$49 (Single developer, unlimited personal & client projects).
  - **Team / Agency License**: \$99 – \$199 (Full team access, CI/CD pre-commit hooks, multi-seat).

### 3. Listing on Agent Registries & skills.sh

Submit to:
- [skills.sh](https://skills.sh) / Agent Skills Registry
- Cursor Directory / Awesome Cursor Rules
- Claude Desktop MCP Registry (`glama.ai/mcp/servers`, `mcp.so`)

---

## 📂 Repository Structure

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
├── templates/
│   ├── DESIGN.template.md            # Persistent project visual tokens & font scale
│   └── PRODUCT.template.md           # Durable product truth & verified metrics
├── references/
│   ├── rule_registry.md              # R-01 to R-40 Invariant Rule Registry
│   ├── liveliness_dials.md           # Energy, Rhythm, Motion calibration guide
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

## 🛡️ License
MIT License. Free to use, modify, and distribute across all AI agent workflows.
