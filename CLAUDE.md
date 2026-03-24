# Research Toolkit Configuration

## Overview
This environment is configured for top-tier research paper development — experiments, in-depth analysis, and publication-quality code.

## Installed Components

### Context Optimization: context-mode (mksglu/context-mode)
- **MCP Server** with 6 sandbox tools for 98% context reduction
- Tools: `ctx_execute`, `ctx_execute_file`, `ctx_batch_execute`, `ctx_index`, `ctx_search`, `ctx_fetch_and_index`
- Session continuity via SQLite + FTS5 with BM25 ranking
- Hooks: PreToolUse, PostToolUse, PreCompact, SessionStart, UserPromptSubmit

### Research Skills: everything-claude-code (affaan-m/everything-claude-code)

**Skills (16):**
- `deep-research` — Multi-step literature review and methodology analysis
- `iterative-retrieval` — Search-and-refine evidence gathering
- `exa-search` — Find papers, datasets, related work
- `eval-harness` — Build evaluation harnesses for benchmarking
- `python-patterns` — Python best practices
- `python-testing` — Rigorous experiment testing
- `pytorch-patterns` — PyTorch experiment patterns
- `ai-first-engineering` — AI-native development patterns
- `cost-aware-llm-pipeline` — Optimize LLM experiment costs
- `continuous-learning` — Learn from usage patterns over time
- `article-writing` — Structured paper draft workflows
- `docker-patterns` — Containerize for reproducibility
- `data-scraper-agent` — Scrape datasets from web sources
- `agent-eval` — Evaluate agent systems
- `documentation-lookup` — Live library doc lookup
- `get-api-docs` — Curated API docs via context-hub (torch, transformers, numpy, wandb, etc.)

**Commands (9):**
- `/plan` — Structured experiment planning
- `/orchestrate` — Multi-step analysis orchestration
- `/code-review` — Structured code review
- `/python-review` — Python-specific review
- `/tdd` — Test-driven experiment development
- `/checkpoint` — Save points in long workflows
- `/save-session` / `/resume-session` — Persist and resume research sessions
- `/docs` — Generate experiment documentation

**Agents (3):**
- `planner` — Decompose research tasks into steps
- `architect` — Design experiment architecture
- `python-reviewer` — Review experiment code quality

**Context:**
- `research.md` — Research-mode system prompt (activates research-first behavior)

### API Documentation: context-hub (@aisuite/chub)
- CLI tool for curated, versioned API docs for 605+ libraries
- Covers: torch, transformers, openai, anthropic, wandb, numpy, scipy, pandas, jax, scikit-learn, matplotlib, vllm, deepspeed, hydra, optuna
- Usage: `chub search "query"`, `chub get torch --lang py`
- Annotations persist across sessions for project-specific notes
- Version pinning for reproducibility: `chub get torch --version 2.1.0`

### MCP Servers
- **context-mode** — Context optimization and session continuity
- **sequential-thinking** — Chain-of-thought problem decomposition
- **playwright** — Browser automation for web scraping and testing
- **context7** — Version-specific live documentation lookup
- **github** — Repository management (requires `gh auth login`)

## Research Workflows

### Literature Review
1. Use `deep-research` skill for multi-step investigation
2. Use `iterative-retrieval` for search-and-refine
3. Use `ctx_fetch_and_index` to index papers/docs into knowledge base
4. Use `ctx_search` to query indexed content with BM25 ranking

### Experiment Development
1. `/plan` to design experiment architecture
2. Use `pytorch-patterns` and `python-patterns` for implementation
3. `/tdd` for test-driven development
4. `/checkpoint` to save progress at milestones
5. Use `get-api-docs` skill (chub) for correct API usage

### Paper Writing
1. Use `article-writing` skill for structured drafts
2. `/docs` to generate experiment documentation
3. Use `ctx_index` to build searchable knowledge base from notes
4. `/save-session` to persist working state between sessions

### Code Quality
1. `/code-review` or `/python-review` for review
2. `python-testing` skill for rigorous test coverage
3. `docker-patterns` for reproducible environments
