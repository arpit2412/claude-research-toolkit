# Claude Research Toolkit

A comprehensive Claude Code research environment for experiments, in-depth analysis, and top-tier research paper development.

## What's Included

| Layer | Source | What It Provides |
|-------|--------|-----------------|
| **Context Optimization** | [context-mode](https://github.com/mksglu/context-mode) | 6 sandbox tools, 98% context reduction, session continuity via SQLite/FTS5 |
| **Research Skills** | [everything-claude-code](https://github.com/affaan-m/everything-claude-code) | 16 skills, 9 commands, 3 agents, research context |
| **API Documentation** | [context-hub](https://github.com/andrewyng/context-hub) | Curated docs for 605+ libraries (PyTorch, NumPy, W&B, etc.) |

### MCP Servers
- **context-mode** — Context optimization and session continuity
- **sequential-thinking** — Chain-of-thought problem decomposition
- **playwright** — Browser automation
- **context7** — Live version-specific documentation
- **github** — Repository management (optional, requires `gh auth login`)

### Skills (16)
deep-research, iterative-retrieval, exa-search, eval-harness, python-patterns, python-testing, pytorch-patterns, ai-first-engineering, cost-aware-llm-pipeline, continuous-learning, article-writing, docker-patterns, data-scraper-agent, agent-eval, documentation-lookup, get-api-docs

### Commands (9)
`/plan`, `/orchestrate`, `/code-review`, `/python-review`, `/tdd`, `/checkpoint`, `/save-session`, `/resume-session`, `/docs`

### Agents (3)
planner, architect, python-reviewer

## Quick Setup

```bash
git clone https://github.com/arpit2412/claude-research-toolkit.git
cd claude-research-toolkit
./setup.sh
```

## Prerequisites
- Node.js >= 18
- Claude Code CLI (`npm install -g @anthropic-ai/claude-code`)
- Git

## Optional: GitHub MCP Server
```bash
gh auth login --git-protocol ssh --web
claude mcp add github --scope user -- gh mcp-server
```

## Research Workflows

### Literature Review
1. `deep-research` skill for multi-step investigation
2. `iterative-retrieval` for search-and-refine
3. `ctx_fetch_and_index` to index papers into knowledge base
4. `ctx_search` to query with BM25 ranking

### Experiment Development
1. `/plan` to design experiment architecture
2. `pytorch-patterns` + `python-patterns` for implementation
3. `/tdd` for test-driven development
4. `chub get torch --lang py` for correct API usage

### Paper Writing
1. `article-writing` skill for structured drafts
2. `/docs` to generate documentation
3. `/save-session` to persist state between sessions

## Verify Installation
```bash
claude mcp list          # All MCP servers connected
chub search "pytorch"    # context-hub working
ls ~/.claude/skills/     # All 16 skills present
ls ~/.claude/commands/   # All 9 commands present
ls ~/.claude/agents/     # All 3 agents present
```
