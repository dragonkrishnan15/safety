# Anti-Slop Interface Craft: Project Blueprint & Gemini Handoff Document

> **Purpose**: This document contains the complete summary, architecture, monetization strategy, and technical implementation of the **Anti-Slop Interface Craft & MCP Engine (v3.2.0)**. Use this document to transfer or continue this conversation directly in **Main Gemini (gemini.google.com)**.

---

## 1. Executive Project Summary

- **Repository**: `D:\anti-slop-design`
- **GitHub Target**: `https://github.com/dragonkrishnan15/safety.git` (or `anti-slop-design`)
- **Version**: `3.2.0` (Production-Ready)
- **Engine Type**: Dual-Engine Cognitive Interface System (Engineering + Visual Craft)
- **Protocol**: Model Context Protocol (MCP) Stdio Protocol 2.0 (Zero-dependency Node.js)

### Core Mission:
Eliminate the probabilistic "mode collapse" (AI Slop) in AI-generated user interfaces—such as saturated AI purple (`#6366f1`), glowing cyan halos, unconfigured Inter fonts, nested card clutter ("Cardocalypse"), and missing edge-case states—by enforcing **R-01 to R-40 invariant rules**, **Liveliness Dials**, and **10-dimension Superfuture design audits**.

---

## 2. Technical Architecture & Delivered Features

### 5 Native MCP Tools (`bin/anti-slop-mcp.js`):
1. **`audit_design`**: Executes the 10-dimension Superfuture senior design review with ranked triage (🚨 Blocking, ⚠️ Important, ✨ Polish) and Rule of 3 bounding. Auto-discovers UI files if called with `{}`.
2. **`check_contrast`**: Zero-hallucination WCAG 2.1 relative luminance calculator (<2ms).
3. **`evaluate_liveliness`**: Lever prescription engine for **ENERGY**, **RHYTHM**, and **MOTION** dials (1–5) to prevent sterile grey-box overcorrection.
4. **`anti_slop_scan`**: Deterministic AST/regex linter checking for 18 canonical AI UI slop tells.
5. **`anti_slop_fix`**: Autonomous mechanical tell repair with `.bak` rollback safety.

### Multi-Agent Integration & 1-Command Universal Installer:
- **`bin/install.js`**: Cross-platform zero-dependency installer that automatically configures:
  - Google Antigravity & Gemini CLI (`~/.gemini/config/skills/anti-slop-design/` + `mcp_config.json` + schemas)
  - Claude Desktop (`claude_desktop_config.json`)
  - Cursor IDE (`.cursorrules`)
  - Claude Code, Windsurf, Codex (`AGENTS.md` and `CLAUDE.md`)

---

## 3. Monetization Strategy: Making Money Without Selling the Skill

Instead of selling raw code files that can be copied, the user wants a model where **people pay them directly**:

### Primary Models:
1. **Model 1: "AI Design Audit as a Service" (\$99 – \$299 per site)**
   - Offer design transformation services to indie hackers and startups with AI-generated UI.
   - Run `npx anti-slop audit` + `npx anti-slop heal` in 2 minutes to generate professional reports and pull requests.
2. **Model 2: Remote Hosted MCP Server with Paid API Keys (\$19/month)**
   - Host the MCP server on Cloudflare Workers (free 100k requests/day) or Render.
   - Customers connect their Claude Desktop or Cursor to your URL using a private API key they pay monthly to retain.
3. **Model 3: Pay-Per-Audit Micro-SaaS Website (\$5 – \$10 per audit)**
   - Simple web interface where founders submit code/URLs, get a teaser score, and pay to unlock the full 10-dimension audit and fixes.
4. **Model 4: Agent-to-Agent Micropayments via Nevermined**
   - Meter tool calls so AI agents pay sub-cents (\$0.10–\$0.50) per tool call directly to your wallet.

---

## 4. Key CLI Commands

```bash
# Universal 1-command installer
node bin/install.js   # or: npx anti-slop install

# Start stdio MCP server
node bin/anti-slop-mcp.js   # or: npx anti-slop mcp

# 10-dimension Superfuture review
node bin/anti-slop.js audit [target]

# Deterministic AST slop scan
node bin/anti-slop.js scan [target]

# Auto-remediation in-place
node bin/anti-slop.js fix [target]
```

---

## 5. Local Storage & File Paths

- **Workspace**: `D:\anti-slop-design`
- **Global Skill Directory**: `C:\Users\Welcome\.gemini\config\skills\anti-slop-design`
- **Global MCP Schemas**: `C:\Users\Welcome\.gemini\antigravity\mcp\anti-slop-design`
- **MCP Config File**: `C:\Users\Welcome\.gemini\config\mcp_config.json`
- **Claude Desktop Config**: `C:\Users\Welcome\AppData\Roaming\Claude\claude_desktop_config.json`
- **Full Conversation Log**: `C:\Users\Welcome\.gemini\antigravity\brain\bb3fc1db-1f50-4d46-a410-5b984551910e\.system_generated\logs\transcript.jsonl`
