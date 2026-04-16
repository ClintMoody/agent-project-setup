# Agent Project Setup

A harness-agnostic framework for setting up any coding project for maximum AI agent effectiveness.

Works with Claude Code, Cursor, Windsurf, Aider, Copilot, or any AI coding assistant. No vendor lock-in.

## The Problem

AI agents are powerful but undirected. Without structured context, they:
- Implement features that weren't asked for
- Repeat mistakes they've already made
- Lose track of what's done vs. what's pending
- Produce tests that only verify what was built, missing what was specified
- Make design choices you'd never approve

The solution is setting up the agent's environment **before writing a single implementation prompt**.

## What This Framework Provides

**9-step pre-build protocol** covering:
1. Product Requirements Document (PRD) — via exhaustive multi-domain interview
2. Agent instruction file (CLAUDE.md / AGENTS.md / system prompt)
3. Agent, skill, and tool configuration
4. Path-specific rule files
5. Negative constraints (what the agent must NOT do)
6. Progress and learnings files
7. Spec-derived tests (written before implementation)
8. Issue tracking from day one
9. Load and stress testing plan

## Quick Start

**Option A — Copy-paste prompt (any agent)**
Copy the contents of `skill/prompt.md` and paste it as your first message to any AI agent in your project.

**Option B — Use the templates directly**
Copy the files from `templates/` into your project and fill them in manually or with your agent's help.

**Option C — cortextOS skill**
If you use [cortextOS](https://github.com/grandamenium/cortextos):
```bash
cortextos bus install-community-item project-setup
```

## Repository Contents

```
agent-project-setup/
├── README.md                         # This file
├── FRAMEWORK.md                      # Full 9-step framework with rationale
├── QUICKSTART.md                     # Get started in 5 minutes
├── skill/
│   ├── prompt.md                     # Universal copy-paste prompt (any agent)
│   └── SKILL.md                      # cortextOS skill format
├── templates/
│   ├── CLAUDE.md.template            # Agent instruction file template
│   ├── prd.md.template               # Product Requirements Document
│   ├── progress.md.template          # Feature completion tracker
│   ├── learnings.md.template         # Error and fix log
│   ├── constraints.md.template       # Negative constraints
│   ├── rules-section.md.template     # Path-specific rules (one per component)
│   └── load-testing-plan.md.template # Load/stress testing plan
└── scripts/
    └── setup.sh                      # Shell script to scaffold the full structure
```

## The Core Insight

> "AI will never revolutionize software building in the way people think — the 60-year-old processes of product development still matter. They now exist to enable AI agents to work the way humans did."

Environment before execution. A well-briefed agent with clear constraints, a living progress tracker, and spec-derived tests will outperform an unbriefed one every time — regardless of model or harness.

## Contributing

PRs welcome. If you extend the interview question bank, improve a template, or adapt this for a specific harness, open a PR.

## License

MIT
