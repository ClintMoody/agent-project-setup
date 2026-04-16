# The Agent Project Setup Framework

A 9-step pre-build protocol for AI-assisted software development.

**Source:** Synthesized from https://youtu.be/ywIhw15za9Y and extended for universal applicability.

---

## Core Principle: Environment Before Execution

Set up the agent's environment **before writing a single implementation prompt**.

An agent with clear requirements, explicit constraints, a progress tracker, and spec-derived tests will outperform an unbriefed agent on every metric — regardless of which AI model or coding harness you use.

---

## Step 1: Product Requirements Document (PRD)

### What
A living document capturing everything the agent needs to understand the product before writing a line of code. Created via an exhaustive multi-domain interview.

### Why
- Planning requirements is the single most impactful step
- New AI models are capable enough that you don't need detailed technical plans upfront — focus on the **product**, not the implementation
- Without a PRD, agents fill gaps with their own assumptions (which are rarely yours)
- Do NOT use your agent's built-in plan mode for this — it's too technically focused

### The Interview
Ask questions across every relevant domain. Keep going until the user says done. See `skill/prompt.md` for the full question bank organized by domain:

**Mandatory domains:** Product, Users, Features, Technical Stack, Scale  
**Extended domains:** Design/UX, Security, Business, Legal/Compliance, Performance, Accessibility, Integrations, Team, Timeline, Testing, Deployment, Monitoring, Backup/Recovery, Internationalization, Data, APIs, Mobile

### PRD Contents
- Project overview
- User personas and technical level
- Core features (numbered, prioritized)
- Out-of-scope items
- Tech stack
- Scale target (simultaneous users)
- Success criteria
- Integrations needed
- Implementation phases

---

## Step 2: Agent Instruction File

### What
The central file your agent reads once and keeps in context for the entire session. Called `CLAUDE.md` in Claude Code, `AGENTS.md` in other harnesses, or injected as a system prompt.

### Why
- A properly tailored instruction file is what separates a focused agent from a wandering one
- It loads once and stays in context — keep it clean and relevant
- It is a **living document** — add to it as you discover what the agent needs to know

### Rules
1. **Do NOT generate it from the codebase** (`claude init` creates from code, not from what the agent needs)
2. **Only include what the agent doesn't already know** — no boilerplate about file structure it can read itself
3. **Link everything** — PRD, constraints, rules files, progress, learnings
4. **Instruct explicitly** — tell the agent to update progress and learnings files after every task

### Template
See `templates/CLAUDE.md.template`

---

## Step 3: Agents, Skills, and Tools

### What
All specialized agents, reusable skills, and external service connections configured before implementation begins.

### Agents vs. Skills
| Use | When |
|-----|------|
| **Agent** | Task needs a dedicated context window and independent execution |
| **Skill** | Workflow needs consistent guidelines and references across sessions |

### Recommended Agents
| Agent | Purpose |
|-------|---------|
| Planner | PRD creation and feature planning |
| Commit | Conventional commits with pre-checks after every feature |
| Refactor | Code quality and performance improvement |
| Verification | UI/UX flow testing via browser automation |

### MCPs / Tool Connections
Connect before building, not during. Common: database, UI components, browser testing, issue tracking.

---

## Step 4: Path-Specific Rule Files

### What
Rule files scoped to specific directories or components of the codebase.

### Why
`CLAUDE.md` handles broad principles. Path-specific rules handle the specifics of each component without bloating the main instruction file. Without them, the agent applies generic behavior to specialized contexts.

### Structure
One file per major component or directory: `docs/rules/frontend.md`, `docs/rules/api.md`, etc.

Each file specifies: the path it applies to, conventions to use, patterns to use, patterns to avoid.

---

## Step 5: Negative Constraints

### What
A dedicated file listing everything the agent must NOT do, linked from the instruction file.

### Why
**Agents are biased toward action.** They will implement anything positive instructions don't explicitly prohibit. Positive specs always leave an implied gap — negative constraints close it.

### How to write them
Be specific, not general:
- ❌ "Use good design"
- ✅ "Do not use the default purple/blue-and-white color scheme"
- ❌ "Don't add unnecessary dependencies"
- ✅ "Do not add any npm package not listed in the PRD without asking first"

### Template
See `templates/constraints.md.template`

---

## Step 6: Progress and Learnings Files

### What
Two files the agent actively maintains throughout the entire build.

### Why
Without these, the agent must re-read the full implementation and compare to docs on every session — wasted tokens, wasted time, repeated mistakes.

**Progress file:** Tracks features done vs. pending. The agent checks this before starting any task to avoid re-implementing completed work.

**Learnings file:** Records errors, root causes, and fixes. Prevents the same mistake from being made twice across sessions.

These are the **two most essential files** in the entire setup.

### Templates
See `templates/progress.md.template` and `templates/learnings.md.template`

---

## Step 7: Spec-Derived Tests (TDD)

### What
Tests written from the PRD before any implementation begins.

### Why
- Tests written **after** features are built only verify what was implemented — they miss un-built specified features and edge cases
- Tests written **from the spec** verify what the product is supposed to do
- Do NOT give open-ended instructions like "test the application" — the agent will optimize for the implementation, not the spec

### Process
1. Agent reads PRD
2. Agent deduces how each feature should behave from requirements
3. Agent writes test stubs for each behavior (not for existing code)
4. Implementation proceeds
5. Tests run at the end to catch deviations from the spec

---

## Step 8: Issue Tracking from Day One

### What
A structured system for bugs, decisions, and feature requests — set up before the first line of code.

### Why
Without upfront issue tracking, issues pile up with no record of when they appeared, why, or what caused them. At scale, this becomes unmanageable.

### Options
| Team Type | System |
|-----------|--------|
| Technical | GitHub Issues + conventional commit messages |
| Mixed | Notion or Trello (MCP connection) |
| Solo | Linear or a simple `docs/issues.md` |

Set up the agent to create an issue for every bug, every unexpected behavior, every design decision that wasn't in the PRD.

---

## Step 9: Load and Stress Testing Plan

### What
A plan for how the application behaves under simultaneous real-world usage — written before implementation.

### Why
AI-generated code is not inherently optimized for concurrent users. Without explicit guidance, the agent writes code that works for one user at a time.

### Process
1. Tell the agent the expected number of simultaneous users at launch
2. Agent generates test scenarios for each core feature under that load
3. Specify success criteria (latency, error rate, memory)
4. Choose a tool (K6 recommended for Node.js/Next.js)
5. Run before any production deployment

---

## Key Principles

| Principle | Meaning |
|-----------|---------|
| Environment before execution | Set up before any implementation prompt |
| Product planning, not technical | PRD is product-focused; new models handle technical details |
| Living documentation | CLAUDE.md, progress, and learnings are continuously updated |
| Skills for repeatability, agents for isolation | The distinction drives when to use each |
| Negative constraints close the gap | Positive instructions always leave implied space |
| Tests from specs, not from code | Spec-derived tests catch missing features |
| Agents are biased toward action | Explicitly close every gap you don't want filled |
| Progress tracking prevents token waste | Without it, agents re-read and re-analyze every session |
| Infrastructure for scale from day one | Issue tracking, Git discipline, load testing at project start |
