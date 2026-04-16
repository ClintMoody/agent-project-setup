# Quickstart

## Option 1: Copy-paste prompt (fastest, any AI agent)

1. Open your AI coding assistant (Claude Code, Cursor, Windsurf, Aider, etc.)
2. Navigate to your project directory
3. Copy the full contents of [`skill/prompt.md`](skill/prompt.md)
4. Paste it as your first message
5. Answer the questions. Say "done" when the interview is complete.
6. The agent generates all your project files automatically.

---

## Option 2: Shell scaffold + manual fill

```bash
# Clone this repo
git clone https://github.com/ClintMoody/agent-project-setup
cd agent-project-setup

# Run the scaffold script in your project directory
cd /path/to/your/project
bash /path/to/agent-project-setup/scripts/setup.sh

# Then fill in the generated template files manually or with your agent
```

---

## Option 3: cortextOS skill

```bash
cortextos bus install-community-item project-setup
```

Then in your agent session: "Run project setup"

---

## What gets created

```
your-project/
├── CLAUDE.md                    # Agent instructions (links everything)
├── docs/
│   ├── prd.md                   # Product requirements
│   ├── constraints.md           # What the agent must NOT do
│   ├── progress.md              # Feature tracker
│   ├── learnings.md             # Error log
│   ├── load-testing-plan.md     # Load/stress testing plan
│   └── rules/
│       ├── frontend.md          # Path-specific rules
│       ├── api.md
│       └── [component].md
└── tests/
    └── [spec-derived stubs]     # Written from PRD before implementation
```

---

## After setup

1. Review `CLAUDE.md` — adjust anything that doesn't fit your workflow
2. Configure any agents, MCPs, or tools from the checklist
3. Start building — your agent has full context before the first prompt

**Keep these files updated as you build:**
- `docs/progress.md` — after every feature
- `docs/learnings.md` — after every non-trivial bug fix
- `CLAUDE.md` — whenever you discover something the agent needs to know
