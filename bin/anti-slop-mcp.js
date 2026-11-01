#!/usr/bin/env node
/**
 * anti-slop-mcp (v3.2.0 - High-Performance & Token-Optimized)
 * Model Context Protocol (MCP) Server for Senior Interface Engineering:
 * - Superfuture 10-Dimension Craft Review with "Rule of 3" Bounded Token Budget
 * - R-01 to R-40 Invariant Rule Enforcement & Citations
 * - Anti-Sterility Liveliness Dials (ENERGY, RHYTHM, MOTION)
 * - Exact Mathematical WCAG 2.1 Relative Luminance Contrast Engine (Zero Hallucination)
 */

const fs = require('fs');
const path = require('path');
const readline = require('readline');
const { spawnSync } = require('child_process');

const SCRIPT_DIR = path.resolve(__dirname, '..', 'scripts');
const REF_DIR = path.resolve(__dirname, '..', 'references');

// ==========================================
// 1. WCAG 2.1 RELATIVE LUMINANCE MATH ENGINE
// ==========================================
function sRGBtoLin(c) {
  c = c / 255.0;
  return c <= 0.03928 ? c / 12.92 : Math.pow((c + 0.055) / 1.055, 2.4);
}

function parseHex(h) {
  let hex = (h || '').trim().replace(/^#/, '');
  if (hex.length === 3) hex = hex.split('').map(x => x + x).join('');
  if (!/^[0-9A-Fa-f]{6}$/.test(hex)) {
    throw new Error(`Invalid hex color: "${h}". Expected format: "#ffffff" or "ffffff".`);
  }
  const num = parseInt(hex, 16);
  return [(num >> 16) & 255, (num >> 8) & 255, num & 255];
}

function luminance(rgb) {
  return 0.2126 * sRGBtoLin(rgb[0]) + 0.7152 * sRGBtoLin(rgb[1]) + 0.0722 * sRGBtoLin(rgb[2]);
}

function calculateContrast(fgHex, bgHex) {
  const l1 = luminance(parseHex(fgHex));
  const l2 = luminance(parseHex(bgHex));
  const lighter = Math.max(l1, l2);
  const darker = Math.min(l1, l2);
  const ratio = (lighter + 0.05) / (darker + 0.05);
  return {
    ratio: Math.round(ratio * 100) / 100,
    rawRatio: ratio,
    normalTextAA: ratio >= 4.5,
    largeTextAA: ratio >= 3.0,
    uiComponentsAA: ratio >= 3.0,
    normalTextAAA: ratio >= 7.0
  };
}

// ==========================================
// 2. MCP TOOL REGISTRY MANIFEST
// ==========================================
const TOOLS = [
  {
    name: 'audit_design',
    description: 'Executes a token-optimized, high-profundity 10-dimension senior design review (Superfuture Rubric) citing R-01 to R-40 Invariant Rules and evaluating Liveliness Dials. Enforces a crisp "Rule of 3" budget (Top 3 Blocking, Top 3 Important, Top 2 Polish, 2 Strengths, 1 Single Highest-Leverage Fix with exact surgical diffs/code).',
    inputSchema: {
      type: 'object',
      properties: {
        target: {
          type: 'string',
          description: 'Path to local component file (.tsx, .jsx, .html, .vue, .svelte, .css), directory, or image/URL.'
        },
        visitor_mode: {
          type: 'string',
          enum: ['Persuade', 'Operate', 'Read', 'Experience'],
          description: 'Optional declared surface mode (Persuade: landing, Operate: app/dashboard, Read: docs, Experience: showcase).'
        },
        energy_dial: {
          type: 'number',
          enum: [1, 2, 3],
          description: 'Optional ENERGY dial: 1 (Calm/Dense), 2 (Balanced Modern SaaS), 3 (Expressive High-Impact).'
        },
        rhythm_dial: {
          type: 'number',
          enum: [1, 2, 3],
          description: 'Optional RHYTHM dial: 1 (Uniform grid), 2 (Structured with breaks), 3 (Asymmetric dynamic).'
        },
        motion_dial: {
          type: 'number',
          enum: [1, 2, 3],
          description: 'Optional MOTION dial: 1 (Hover 150ms), 2 (Transitions 250ms), 3 (Choreographed).'
        }
      }
    }
  },
  {
    name: 'check_contrast',
    description: 'Mathematically calculates exact WCAG 2.1 relative luminance contrast ratios between two hex colors in <2ms. Returns pass/fail verdicts for normal text (4.5:1), large text (3:1), and UI components (3:1). Prevents LLM hallucinations (Rule R-25).',
    inputSchema: {
      type: 'object',
      properties: {
        foreground: {
          type: 'string',
          description: 'Hex color of text or icon (e.g. "#111827" or "64748b").'
        },
        background: {
          type: 'string',
          description: 'Hex color of background surface (e.g. "#ffffff" or "0f172a").'
        }
      },
      required: ['foreground', 'background']
    }
  },
  {
    name: 'evaluate_liveliness',
    description: 'Calibrates and validates Liveliness Dials (ENERGY, RHYTHM, MOTION) to eliminate sterile grey-box overcorrection while preventing AI slop (Rule R-37). Returns high-density architectural visual levers.',
    inputSchema: {
      type: 'object',
      properties: {
        surface: {
          type: 'string',
          enum: ['Persuade', 'Operate', 'Read', 'Experience'],
          description: 'Visitor mode of the interface.'
        },
        energy: {
          type: 'number',
          enum: [1, 2, 3],
          description: 'ENERGY Level: 1 (Calm/Utilitarian), 2 (Balanced SaaS), 3 (High-Impact Editorial).'
        },
        rhythm: {
          type: 'number',
          enum: [1, 2, 3],
          description: 'RHYTHM Level: 1 (Uniform grid), 2 (Structured with breaks), 3 (Asymmetric dynamic).'
        },
        motion: {
          type: 'number',
          enum: [1, 2, 3],
          description: 'MOTION Level: 1 (Micro-hover 150ms), 2 (Transitions 250ms), 3 (Choreographed).'
        }
      },
      required: ['surface', 'energy', 'rhythm', 'motion']
    }
  },
  {
    name: 'anti_slop_scan',
    description: 'Runs fast deterministic AST/regex linting across frontend code to flag AI purple (#6366f1), beige overcorrections, Inter autopilot (R-06), Cardocalypse (R-14), missing states (R-27), dead controls (R-26), and filler buzzwords (R-02).',
    inputSchema: {
      type: 'object',
      properties: {
        target: {
          type: 'string',
          description: 'Directory or file path to scan (default: current directory).'
        },
        severity: {
          type: 'string',
          enum: ['all', 'high', 'medium'],
          description: 'Severity filter (default: all).'
        }
      }
    }
  },
  {
    name: 'anti_slop_fix',
    description: 'Automatically remediates mechanical AI slop tells in-place on target code (cleans #6366f1, enforces 16px body font floor, injects missing :focus-visible rings per R-32).',
    inputSchema: {
      type: 'object',
      properties: {
        target: {
          type: 'string',
          description: 'Target directory or file path to auto-remediate.'
        }
      },
      required: ['target']
    }
  }
];

function runPs(scriptName, args = []) {
  const psScript = path.join(SCRIPT_DIR, `${scriptName}.ps1`);
  if (!fs.existsSync(psScript)) {
    return { status: 1, output: `Script not found: ${psScript}` };
  }
  const child = spawnSync('powershell.exe', ['-ExecutionPolicy', 'Bypass', '-File', psScript, ...args], {
    encoding: 'utf8'
  });
  return {
    status: child.status || 0,
    output: (child.stdout || '') + (child.stderr || '')
  };
}

function findDesignFiles(dir = '.', maxFiles = 25) {
  const exts = new Set(['.tsx', '.jsx', '.html', '.vue', '.svelte', '.astro', '.css']);
  const ignore = new Set(['node_modules', '.git', 'dist', 'build', '.gemini', 'tmp']);
  const files = [];

  function walk(current) {
    if (files.length >= maxFiles) return;
    let entries;
    try {
      entries = fs.readdirSync(current, { withFileTypes: true });
    } catch {
      return;
    }
    for (const entry of entries) {
      if (entry.name.startsWith('.') && entry.name !== '.cursorrules') continue;
      if (entry.isDirectory()) {
        if (!ignore.has(entry.name)) {
          walk(path.join(current, entry.name));
        }
      } else if (entry.isFile()) {
        const ext = path.extname(entry.name).toLowerCase();
        if (exts.has(ext)) {
          files.push(path.join(current, entry.name).replace(/\\/g, '/'));
          if (files.length >= maxFiles) break;
        }
      }
    }
  }
  walk(dir);
  return files;
}

// ==========================================
// 3. TOOL IMPLEMENTATIONS
// ==========================================
function handleAuditDesign(args) {
  const isAutoScan = !args.target || args.target === '.' || args.target.trim() === '';
  const target = isAutoScan ? '.' : args.target;
  const mode = args.visitor_mode || 'Operate';
  const energy = args.energy_dial || 2;
  const rhythm = args.rhythm_dial || 2;
  const motion = args.motion_dial || 1;

  const discovered = isAutoScan ? findDesignFiles(target) : [target];
  const discoveredMsg = isAutoScan
    ? `\n**Auto-Discovered UI Files (${discovered.length})**: ${discovered.length > 0 ? discovered.map(f => `\`${f}\``).join(', ') : 'No UI files detected.'}\n`
    : '';

  const scorecardRes = runPs('craft_scorecard', ['-Target', target]);
  const detectorRes = runPs('slop_detector', ['-Target', target]);

  const responseText = `
# Senior Design Audit: Superfuture x Anti-Slop (v3.2.0)
**Scope**: \`${isAutoScan ? 'Whole Codebase (Auto-Scan)' : target}\` | **Surface**: \`${mode}\` | **Dials**: ENERGY ${energy}/3 · RHYTHM ${rhythm}/3 · MOTION ${motion}/3
${discoveredMsg}
### 1. Token Discipline & Linter Telemetry
\`\`\`
${scorecardRes.output.trim()}
---
${detectorRes.output.trim()}
\`\`\`

### 2. High-Profundity Critique ("Rule of 3" Bounded Budget)
Apply the 10 Superfuture Dimensions mapped to Rules R-01..R-40 across the codebase:

- 🚨 **Blocking Findings (Max Top 3)**:
  - Cites [R-XX] (e.g. [R-25] Contrast < 4.5:1, [R-26] Dead control, [R-32] Focus erasure, [R-03] Tap < 44px).
  - Include file:line + 1-line ergonomic why + exact surgical code fix/diff.
- ⚠️ **Important Findings (Max Top 3)**:
  - Cites [R-XX] (e.g. [R-06] Inter autopilot, [R-14] Cardocalypse, [R-02] Em dash/buzzwords, [R-37] Sterile void).
  - Include file:line + 1-line why + exact replacement.
- ✨ **Polish Refinements (Max Top 2)**:
  - Optical kerning, micro-spacing rhythm (base 4/8px), transition curves.
- 💎 **Strengths (Exactly 2)**:
  - High-craft foundations executed cleanly across the discovered files.
- 🚀 **Highest-Leverage Single Change**:
  - The single highest-ROI modification across the whole design system.
`.trim();

  return { isError: false, text: responseText };
}

function handleCheckContrast(args) {
  try {
    const res = calculateContrast(args.foreground, args.background);
    const text = `
### WCAG 2.1 Contrast Calculation
- **Foreground**: \`${args.foreground}\` | **Background**: \`${args.background}\`
- **Contrast Ratio**: **${res.ratio}:1** (Raw: ${res.rawRatio.toFixed(4)})
- **Normal Text (WCAG AA $\\ge$ 4.5:1)**: ${res.normalTextAA ? '✅ PASS' : '❌ FAIL'}
- **Large Text ($\\ge 24$px / $18$px bold, $\ge$ 3.0:1)**: ${res.largeTextAA ? '✅ PASS' : '❌ FAIL'}
- **UI Components & Icons ($\\ge$ 3.0:1)**: ${res.uiComponentsAA ? '✅ PASS' : '❌ FAIL'}
- **Enhanced Normal Text (WCAG AAA $\\ge$ 7.0:1)**: ${res.normalTextAAA ? '✅ PASS' : '❌ FAIL'}

${!res.normalTextAA ? `> ⚠️ **Rule R-25 Violation**: Fails WCAG AA normal body text (4.5:1). Adjust lightness.` : `> ✅ Meets Rule R-25.`}
`.trim();
    return { isError: false, text };
  } catch (err) {
    return { isError: true, text: `Contrast Calculation Error: ${err.message}` };
  }
}

function handleEvaluateLiveliness(args) {
  const { surface, energy, rhythm, motion } = args;

  let advice = [];
  if (surface === 'Operate') {
    advice.push('- Density: 8px–12px compact gaps; monochromatic slate surface with 1 deliberate status accent.');
    if (energy > 2) advice.push('- ⚠️ ENERGY 3 is too loud for an Operate dashboard; keep data charts primary.');
    if (motion > 2) advice.push('- ⚠️ Keep MOTION $\\le 2$ (150ms transitions) to avoid slowing operational workflows.');
  } else if (surface === 'Persuade') {
    advice.push('- Focal Point: Exactly 1 hero visual and 1 outcome-oriented CTA.');
    advice.push('- Typography: High contrast scale (Display $\\ge 48$px, Body 16px floor).');
    advice.push('- Rhythm: Asymmetric section densities (full-bleed visual between dense proof grids).');
  } else if (surface === 'Read') {
    advice.push('- Measure: Clamped between 45ch and 75ch with 1.65–1.8 line-height.');
  }

  const text = `
### Liveliness Calibration (Anti-Sterility Shield per R-37)
- **Surface**: **${surface}** | **ENERGY**: **${energy}/3** | **RHYTHM**: **${rhythm}/3** | **MOTION**: **${motion}/3**

#### Prescribed Architectural Levers:
${advice.join('\n')}
- **Anti-Sterility Rule**: Pair an **Identity Motif** with **Whitespace as Structure** to eliminate both AI mode-collapse and sterile grey-box void.
`.trim();

  return { isError: false, text };
}

function handleScan(args) {
  const target = args.target || '.';
  const sevArgs = args.severity ? ['-Severity', args.severity] : [];
  const res = runPs('slop_detector', ['-Target', target, ...sevArgs]);
  return { isError: res.status !== 0, text: res.output };
}

function handleFix(args) {
  const target = args.target || '.';
  const res = runPs('slop_detector', ['-Target', target, '-Fix']);
  return { isError: res.status !== 0, text: res.output };
}

// ==========================================
// 4. STDIO JSON-RPC 2.0 PROTOCOL LOOP
// ==========================================
const rl = readline.createInterface({ input: process.stdin, output: process.stdout, terminal: false });

rl.on('line', (line) => {
  if (!line || !line.trim()) return;
  let request;
  try {
    request = JSON.parse(line.trim());
  } catch (err) {
    return;
  }

  const { id, method, params } = request;

  if (method === 'initialize') {
    sendResponse(id, {
      protocolVersion: '2024-11-05',
      capabilities: { tools: {} },
      serverInfo: { name: 'anti-slop-design', version: '3.2.0' }
    });
  } else if (method === 'notifications/initialized') {
    // Ack
  } else if (method === 'tools/list') {
    sendResponse(id, { tools: TOOLS });
  } else if (method === 'tools/call') {
    const toolName = params && params.name;
    const toolArgs = (params && params.arguments) || {};
    let result;

    switch (toolName) {
      case 'audit_design':
        result = handleAuditDesign(toolArgs);
        break;
      case 'check_contrast':
        result = handleCheckContrast(toolArgs);
        break;
      case 'evaluate_liveliness':
        result = handleEvaluateLiveliness(toolArgs);
        break;
      case 'anti_slop_scan':
        result = handleScan(toolArgs);
        break;
      case 'anti_slop_fix':
        result = handleFix(toolArgs);
        break;
      default:
        result = { isError: true, text: `Unknown tool: ${toolName}` };
        break;
    }

    sendResponse(id, {
      content: [{ type: 'text', text: result.text }],
      isError: result.isError
    });
  } else {
    sendResponse(id, null, { code: -32601, message: `Method not found: ${method}` });
  }
});

function sendResponse(id, result, error) {
  if (id === undefined || id === null) return;
  const resp = { jsonrpc: '2.0', id };
  if (error) resp.error = error;
  else resp.result = result;
  process.stdout.write(JSON.stringify(resp) + '\n');
}
