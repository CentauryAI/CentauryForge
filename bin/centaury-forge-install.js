#!/usr/bin/env node
/*
 * Centaury Forge installer — `npx centaury-forge [install|local|help]`.
 *
 * Claude Code plugins install through a marketplace, not npm. This is a thin,
 * dependency-free wrapper that drives the `claude` CLI for you:
 *   npx centaury-forge install   → claude plugin marketplace add + install
 *   npx centaury-forge local     → prints the `--plugin-dir` dev command
 * Override the source repo with CENTAURY_REPO (e.g. a fork or local path).
 */
'use strict';
const { spawnSync } = require('node:child_process');
const path = require('node:path');

const REPO = process.env.CENTAURY_REPO || 'Solar2004/centaury-forge';
const MARKETPLACE = 'centaury';
const PLUGIN = 'centaury-forge';
const PLUGIN_ROOT = path.resolve(__dirname, '..');

function claude(args) {
  console.log('  $ claude ' + args.join(' '));
  return spawnSync('claude', args, { stdio: 'inherit' }).status;
}
function hasClaude() {
  const r = spawnSync('claude', ['--version'], { stdio: 'ignore' });
  return r.status === 0;
}

function manual() {
  console.log(`
Manual install (any of these work):

  1) Marketplace (recommended):
       claude plugin marketplace add ${REPO}
       claude plugin install ${PLUGIN}@${MARKETPLACE}

  2) Local checkout, no install (dev):
       claude --plugin-dir ${PLUGIN_ROOT}

  3) Personal skills-dir plugin:
       cp -r ${PLUGIN_ROOT} ~/.claude/skills/${PLUGIN}
       # loads as ${PLUGIN}@skills-dir next session

Then set your stage and go:
       ./bin/centaury stage idea
       /centaury-forge:centaury
`);
}

const cmd = process.argv[2] || 'install';

if (cmd === 'help' || cmd === '--help' || cmd === '-h') {
  console.log(`Centaury Forge installer

  npx centaury-forge install   add the marketplace and install the plugin
  npx centaury-forge local     print the local dev (--plugin-dir) command
  npx centaury-forge help      this message

Env: CENTAURY_REPO (default "${REPO}")`);
  process.exit(0);
}

if (cmd === 'local') {
  console.log(`\nRun Claude Code with the plugin loaded from this checkout:\n\n  claude --plugin-dir ${PLUGIN_ROOT}\n`);
  process.exit(0);
}

if (cmd !== 'install') {
  console.error(`unknown command: ${cmd}\n`);
  manual();
  process.exit(1);
}

if (!hasClaude()) {
  console.error('\nClaude Code CLI not found on PATH.');
  console.error('Install it first: https://code.claude.com/docs\n');
  manual();
  process.exit(1);
}

console.log(`\nInstalling Centaury Forge from ${REPO} ...\n`);
let status = claude(['plugin', 'marketplace', 'add', REPO]);
if (status !== 0) {
  console.error('\nCould not add the marketplace automatically.');
  manual();
  process.exit(status || 1);
}
status = claude(['plugin', 'install', `${PLUGIN}@${MARKETPLACE}`]);
if (status !== 0) {
  console.error('\nMarketplace added, but install failed.');
  manual();
  process.exit(status || 1);
}
console.log(`\n✔ Centaury Forge installed. Next:\n    centaury stage idea\n    /centaury-forge:centaury\n`);
