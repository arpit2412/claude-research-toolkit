#!/usr/bin/env bash
# Claude Research Toolkit — Automated Setup
# Replicates the full research environment on a new machine
set -euo pipefail

echo "=== Claude Research Toolkit Setup ==="
echo ""

# Check prerequisites
command -v node >/dev/null 2>&1 || { echo "Node.js required (>=18). Install via nvm."; exit 1; }
command -v npm >/dev/null 2>&1 || { echo "npm required."; exit 1; }
command -v claude >/dev/null 2>&1 || { echo "Claude Code CLI required. Install: npm install -g @anthropic-ai/claude-code"; exit 1; }

echo "[1/6] Installing context-mode (context optimization)..."
npm install -g context-mode
claude mcp add context-mode --scope user -- npx -y context-mode

echo "[2/6] Installing MCP servers..."
claude mcp add sequential-thinking --scope user -- npx -y @modelcontextprotocol/server-sequential-thinking
claude mcp add playwright --scope user -- npx -y @playwright/mcp@latest
claude mcp add context7 --scope user -- npx -y @upstash/context7-mcp

echo "[3/6] Installing context-hub (API docs)..."
npm install -g @aisuite/chub
chub update

echo "[4/6] Cloning everything-claude-code for research components..."
TMPDIR=$(mktemp -d)
git clone --depth 1 https://github.com/affaan-m/everything-claude-code.git "$TMPDIR/ecc"

echo "[5/6] Copying research components..."
mkdir -p ~/.claude/commands ~/.claude/skills ~/.claude/agents ~/.claude/contexts

# Commands
for cmd in plan orchestrate code-review python-review tdd checkpoint save-session resume-session docs; do
  cp "$TMPDIR/ecc/commands/${cmd}.md" ~/.claude/commands/ 2>/dev/null || true
done

# Skills
for skill in deep-research iterative-retrieval exa-search eval-harness python-patterns python-testing pytorch-patterns ai-first-engineering cost-aware-llm-pipeline continuous-learning article-writing docker-patterns data-scraper-agent agent-eval documentation-lookup; do
  [ -d "$TMPDIR/ecc/skills/${skill}" ] && cp -r "$TMPDIR/ecc/skills/${skill}" ~/.claude/skills/
done

# Agents
for agent in planner architect python-reviewer; do
  cp "$TMPDIR/ecc/agents/${agent}.md" ~/.claude/agents/ 2>/dev/null || true
done

# Context
cp "$TMPDIR/ecc/contexts/research.md" ~/.claude/contexts/ 2>/dev/null || true

echo "[6/6] Installing context-hub skill..."
git clone --depth 1 https://github.com/andrewyng/context-hub.git "$TMPDIR/chub"
mkdir -p ~/.claude/skills/get-api-docs
cp "$TMPDIR/chub/cli/skills/get-api-docs/SKILL.md" ~/.claude/skills/get-api-docs/SKILL.md

# Cleanup
rm -rf "$TMPDIR"

echo ""
echo "=== Setup Complete ==="
echo ""
echo "Installed:"
echo "  - context-mode MCP server (6 sandbox tools)"
echo "  - sequential-thinking MCP server"
echo "  - playwright MCP server"
echo "  - context7 MCP server"
echo "  - 16 research skills"
echo "  - 9 slash commands"
echo "  - 3 agents"
echo "  - context-hub CLI (605+ API docs)"
echo ""
echo "Optional next steps:"
echo "  1. gh auth login  (for GitHub MCP server)"
echo "  2. claude mcp add github --scope user -- gh mcp-server"
echo ""
echo "Verify: claude mcp list"
