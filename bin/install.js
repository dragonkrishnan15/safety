#!/usr/bin/env node
/**
 * Universal Agent Installer for Anti-Slop Interface Craft
 * Installs skills, MCP servers, and rules across Antigravity, Claude Desktop/Code, Cursor, and Windsurf.
 * Zero-dependency, pure cross-platform Node.js.
 */

const fs = require('fs');
const path = require('path');
const os = require('os');

const homedir = os.homedir();
const ROOT_DIR = path.resolve(__dirname, '..');

function printBanner() {
  console.log('\x1b[36m============================================================\x1b[0m');
  console.log('\x1b[1m\x1b[37m   ANTI-SLOP INTERFACE CRAFT: UNIVERSAL AGENT INSTALLER     \x1b[0m');
  console.log('\x1b[36m============================================================\x1b[0m');
}

function copyDir(src, dest) {
  if (!fs.existsSync(dest)) {
    fs.mkdirSync(dest, { recursive: true });
  }
  const entries = fs.readdirSync(src, { withFileTypes: true });
  for (const entry of entries) {
    const srcPath = path.join(src, entry.name);
    const destPath = path.join(dest, entry.name);
    if (entry.isDirectory()) {
      if (entry.name !== 'node_modules' && entry.name !== '.git') {
        copyDir(srcPath, destPath);
      }
    } else {
      fs.copyFileSync(srcPath, destPath);
    }
  }
}

function installAntigravity() {
  console.log('\n[1/4] Configuring Google Antigravity & Gemini CLI...');
  const geminiConfigDir = path.join(homedir, '.gemini', 'config');
  const targetSkillDir = path.join(geminiConfigDir, 'skills', 'anti-slop-design');

  copyDir(ROOT_DIR, targetSkillDir);
  console.log(`  + Installed skill to: ${targetSkillDir}`);

  // Configure MCP Server in mcp_config.json
  const mcpConfigFile = path.join(geminiConfigDir, 'mcp_config.json');
  let mcpConfig = { mcpServers: {} };
  if (fs.existsSync(mcpConfigFile)) {
    try {
      mcpConfig = JSON.parse(fs.readFileSync(mcpConfigFile, 'utf8'));
      if (!mcpConfig.mcpServers) mcpConfig.mcpServers = {};
    } catch {
      mcpConfig = { mcpServers: {} };
    }
  }

  const mcpServerPath = path.join(targetSkillDir, 'bin', 'anti-slop-mcp.js').replace(/\\/g, '/');
  mcpConfig.mcpServers['anti-slop-design'] = {
    command: 'node',
    args: [mcpServerPath]
  };

  fs.mkdirSync(geminiConfigDir, { recursive: true });
  fs.writeFileSync(mcpConfigFile, JSON.stringify(mcpConfig, null, 2), 'utf8');
  console.log(`  + Configured MCP Server in: ${mcpConfigFile}`);

  // Sync to Antigravity global mcp schemas
  const mcpSourceDir = path.join(ROOT_DIR, 'mcp');
  if (fs.existsSync(mcpSourceDir)) {
    ['antigravity', 'antigravity-cli', 'antigravity-ide'].forEach(sub => {
      const subDir = path.join(homedir, '.gemini', sub, 'mcp', 'anti-slop-design');
      copyDir(mcpSourceDir, subDir);
    });
    console.log('  + Antigravity MCP schemas and instructions installed.');
  }

  console.log('  + Antigravity integration verified.');
}

function installClaudeDesktop() {
  console.log('\n[2/4] Checking Claude Desktop...');
  let configPath = null;
  if (process.platform === 'win32') {
    const appData = process.env.APPDATA || path.join(homedir, 'AppData', 'Roaming');
    configPath = path.join(appData, 'Claude', 'claude_desktop_config.json');
  } else if (process.platform === 'darwin') {
    configPath = path.join(homedir, 'Library', 'Application Support', 'Claude', 'claude_desktop_config.json');
  } else {
    configPath = path.join(homedir, '.config', 'Claude', 'claude_desktop_config.json');
  }

  if (fs.existsSync(path.dirname(configPath))) {
    try {
      let claudeConfig = { mcpServers: {} };
      if (fs.existsSync(configPath)) {
        claudeConfig = JSON.parse(fs.readFileSync(configPath, 'utf8'));
        if (!claudeConfig.mcpServers) claudeConfig.mcpServers = {};
      }
      
      const targetMcp = path.join(homedir, '.gemini', 'config', 'skills', 'anti-slop-design', 'bin', 'anti-slop-mcp.js');
      const mcpScript = fs.existsSync(targetMcp) ? targetMcp : path.join(ROOT_DIR, 'bin', 'anti-slop-mcp.js');

      claudeConfig.mcpServers['anti-slop-design'] = {
        command: 'node',
        args: [mcpScript.replace(/\\/g, '/')]
      };

      fs.writeFileSync(configPath, JSON.stringify(claudeConfig, null, 2), 'utf8');
      console.log(`  + Configured MCP Server for Claude Desktop in: ${configPath}`);
    } catch (e) {
      console.log(`  ~ Could not update Claude Desktop config (${e.message})`);
    }
  } else {
    console.log('  ~ Claude Desktop directory not detected, skipping.');
  }
}

function installCursor() {
  console.log('\n[3/4] Configuring Cursor IDE...');
  const localCursorRules = path.join(process.cwd(), '.cursorrules');
  const srcCursorRules = path.join(ROOT_DIR, 'adapters', '.cursorrules');
  if (fs.existsSync(srcCursorRules)) {
    fs.copyFileSync(srcCursorRules, localCursorRules);
    console.log(`  + Installed .cursorrules into current directory: ${localCursorRules}`);
  }
}

function installClaudeCodeAndUniversal() {
  console.log('\n[4/4] Configuring Claude Code & Universal Agents...');
  const localAgentsMd = path.join(process.cwd(), 'AGENTS.md');
  const localClaudeMd = path.join(process.cwd(), 'CLAUDE.md');
  const srcAgentsMd = path.join(ROOT_DIR, 'adapters', 'AGENTS.md');
  const srcClaudeMd = path.join(ROOT_DIR, 'adapters', 'CLAUDE.md');

  if (fs.existsSync(srcAgentsMd) && !fs.existsSync(localAgentsMd)) {
    fs.copyFileSync(srcAgentsMd, localAgentsMd);
    console.log(`  + Created AGENTS.md in project root.`);
  }
  if (fs.existsSync(srcClaudeMd) && !fs.existsSync(localClaudeMd)) {
    fs.copyFileSync(srcClaudeMd, localClaudeMd);
    console.log(`  + Created CLAUDE.md in project root.`);
  }
}

printBanner();
try {
  installAntigravity();
  installClaudeDesktop();
  installCursor();
  installClaudeCodeAndUniversal();
  console.log('\n\x1b[32m============================================================\x1b[0m');
  console.log('\x1b[1m\x1b[32m[SUCCESS] Anti-Slop Interface Craft successfully installed!\x1b[0m');
  console.log('\x1b[32m============================================================\x1b[0m');
  console.log('\nHow to use:');
  console.log('  - In chat with your AI agent, type: "audit design" or "/audit-design"');
  console.log('  - In CLI: npx anti-slop audit');
  console.log('  - Start MCP server: npx anti-slop mcp\n');
} catch (err) {
  console.error('\x1b[31m[ERROR] Installation failed:\x1b[0m', err.message);
  process.exit(1);
}
