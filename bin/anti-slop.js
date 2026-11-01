#!/usr/bin/env node

/**
 * Anti-Slop Interface Craft CLI Engine
 * Universal, zero-dependency cross-platform runner for Node.js
 */

const fs = require('fs');
const path = require('path');
const { spawnSync } = require('child_process');

const args = process.argv.slice(2);
const command = args[0] || 'scan';
const target = args[1] || '.';

const scriptDir = path.resolve(__dirname, '..', 'scripts');
const isWindows = process.platform === 'win32';

function printBanner() {
  console.log('\x1b[36m============================================================\x1b[0m');
  console.log('\x1b[1m\x1b[37m   ANTI-SLOP INTERFACE CRAFT & COGNITIVE ENGINE (CLI)\x1b[0m');
  console.log('\x1b[36m============================================================\x1b[0m');
}

function runScript(scriptName, scriptArgs) {
  let executable = '';
  let finalArgs = [];

  if (isWindows) {
    executable = 'powershell.exe';
    const psScript = path.join(scriptDir, `${scriptName}.ps1`);
    finalArgs = ['-ExecutionPolicy', 'Bypass', '-File', psScript, ...scriptArgs];
  } else {
    const shScript = path.join(scriptDir, `${scriptName}.sh`);
    if (fs.existsSync(shScript)) {
      executable = 'bash';
      finalArgs = [shScript, ...scriptArgs];
    } else {
      executable = 'powershell';
      const psScript = path.join(scriptDir, `${scriptName}.ps1`);
      finalArgs = ['-ExecutionPolicy', 'Bypass', '-File', psScript, ...scriptArgs];
    }
  }

  const result = spawnSync(executable, finalArgs, { stdio: 'inherit' });
  process.exit(result.status || 0);
}

switch (command) {
  case 'mcp': {
    require('./anti-slop-mcp.js');
    break;
  }

  case 'install': {
    require('./install.js');
    break;
  }

  case 'audit':
  case 'review':
    runScript('craft_scorecard', ['-Target', target]);
    break;

  case 'scan':
    runScript('slop_detector', ['-Target', target]);
    break;

  case 'fix':
    runScript('slop_detector', ['-Target', target, '-Fix']);
    break;

  case 'heal':
    runScript('autonomous_healer', ['-TargetPath', target]);
    break;

  case 'score':
    runScript('craft_scorecard', ['-Target', target]);
    break;

  case 'init':
    runScript('init_design_system', ['-TargetDir', target]);
    break;

  case 'hook':
    runScript('install_hook', ['-RepoPath', target]);
    break;

  case 'test': {
    const testTarget = target === '.' ? path.resolve(__dirname, '..', 'tests', 'fixtures', 'clean-sample.html') : target;
    runScript('slop_detector', ['-Target', testTarget]);
    break;
  }

  case 'help':
  case '--help':
  case '-h':
    printBanner();
    console.log('Usage: npx anti-slop [command] [target]\n');
    console.log('Commands:');
    console.log('  install       One-command installer for Antigravity, Cursor, and Claude Code');
    console.log('  mcp           Launch local stdio Model Context Protocol (MCP) server');
    console.log('  audit [path]  Run 10-dimension Superfuture design review & craft scorecard');
    console.log('  scan [path]   Run deterministic AST/regex slop detector (default)');
    console.log('  fix [path]    Auto-remediate mechanical slop tells in-place');
    console.log('  heal [path]   Run full autonomous cycle (scan + fix + browser verify)');
    console.log('  score [path]  Run design system entropy & token discipline scorecard');
    console.log('  init [path]   Initialize DESIGN.md and PRODUCT.md governance templates');
    console.log('  hook [path]   Install pre-commit Git hook to block slop in CI/CD');
    console.log('  help          Display this help documentation\n');
    break;

  default:
    console.error(`Unknown command: ${command}. Run "anti-slop help" for usage.`);
    process.exit(1);
}
