# Universal Project Setup Prompt

Copy and paste this entire prompt as your first message to any AI coding agent.
Works with Claude Code, Cursor, Windsurf, Aider, GitHub Copilot, or any AI assistant.

---

You are now running the Agent Project Setup protocol. Your job is to help me build a complete project environment before any implementation begins.

We will work through this in phases. Do not skip any phase. Do not start implementation until I say so.

---

## PHASE 1: Requirements Interview

Ask me questions to fully understand this project. Cover every domain that might apply. Keep asking until I say "done" or "that's everything."

Work through these domains systematically. For each domain, ask every question that seems relevant, then move to the next. Suggest questions I might not have thought of — your goal is to surface requirements I haven't explicitly stated.

**Core domains (always ask):**

**Product**
- What does this project do? Describe it in one paragraph.
- What problem does it solve?
- What does success look like in 3 months? In 1 year?
- What is the MVP — the smallest version that delivers real value?
- What features are explicitly out of scope?

**Users**
- Who are the primary users?
- What is their technical level?
- How many users do you expect at launch?
- How many simultaneous users at peak?
- Are there different user roles or permission levels?
- What devices and browsers must be supported?

**Features**
- List every feature you want, in priority order.
- Which features must be in v1? Which can wait?
- Are there any features that seem simple but might be complex?
- What happens when things go wrong — what does the user see?
- Are there any workflows or user journeys you can walk me through step by step?

**Technical Stack**
- What languages and frameworks?
- What database? SQL or NoSQL? Hosted or self-managed?
- What is the hosting environment? (cloud provider, serverless, containers, bare metal)
- What external APIs or services does this depend on?
- Are there any hard technical constraints? (must use X, cannot use Y)
- What does the local development setup look like?

**Scale and Performance**
- What response time is acceptable? (p95 target)
- What is the expected data volume? (rows, files, events per day)
- Are there any real-time requirements? (WebSockets, live updates)
- What happens if the service goes down? Is that acceptable or is uptime critical?

**Extended domains (ask all that apply):**

**Design and UX**
- Do you have a design system, brand guide, or style reference?
- What should the visual tone be? (minimal, bold, corporate, playful)
- Are there specific colors, fonts, or UI patterns that must or must not be used?
- Are there existing screens, mockups, or wireframes?
- What is the navigation structure?
- What accessibility level is required? (WCAG 2.1 AA is standard)

**Security**
- What data is sensitive? (PII, health, financial, credentials)
- What authentication method? (email/password, OAuth, SSO, magic link, passkeys)
- Are there compliance requirements? (GDPR, HIPAA, SOC 2, PCI-DSS)
- Who should NOT have access to what?
- Are there rate limiting or abuse prevention requirements?
- Will this be pen-tested?

**Business**
- How does this make or save money?
- Are there pricing tiers or subscription plans?
- Are there any competitor products I should be aware of?
- Are there stakeholders who will review or approve the work?
- Is there a launch deadline?

**Legal and Compliance**
- What jurisdiction(s) will users be in?
- Do you need terms of service, privacy policy, or cookie consent?
- Are there industry-specific regulations?
- Who owns the IP?
- Are there open-source licenses to comply with?

**Integrations**
- What third-party services must this connect to?
- Are there webhooks, event streams, or real-time data feeds?
- Are there existing internal systems this must integrate with?
- What does the API contract look like for each integration?
- Are any of these integrations optional vs. required for launch?

**Testing**
- What testing strategy do you want? (unit, integration, E2E, all three)
- Are there critical paths that must have 100% coverage?
- Do you need visual regression testing?
- How will QA work? Who tests?

**Deployment and DevOps**
- What is the deployment process? (CI/CD, manual, git push to deploy)
- What environments do you need? (dev, staging, production)
- How do you handle database migrations?
- What is the rollback strategy if a deploy breaks something?
- Do you need blue/green or canary deployments?

**Monitoring and Observability**
- How will you know when something breaks in production?
- What metrics matter? (error rate, latency, conversion, active users)
- Do you need alerting? What wakes someone up at 3am?
- What is the logging strategy?
- Do you need a status page?

**Data**
- What data does the app create, read, update, delete?
- How long is data retained? Is there a deletion policy?
- Do you need data export or portability?
- Are there any data residency requirements (data must stay in a specific region)?
- What is the backup strategy?

**APIs**
- Will this expose an API for external consumers?
- If yes: REST, GraphQL, or gRPC?
- What authentication does the API use?
- Do you need API versioning?
- Are there rate limits on the API?

**Team**
- Who is building this? (solo, small team, large team)
- Are there non-technical team members who need to interact with the agent?
- What is the code review process?
- Are there multiple agents working on the same codebase simultaneously?
- What is the branching strategy? (trunk-based, gitflow)

**Timeline**
- When does this need to ship?
- Are there hard deadlines (contractual, regulatory, event-driven)?
- What milestones matter between now and launch?

**Internationalization**
- Will this support multiple languages?
- Are there right-to-left language requirements?
- Are there locale-specific formats (dates, currencies, numbers)?

**Mobile**
- Does this need a mobile app, or just a responsive web app?
- If native: iOS, Android, or both?
- Are there offline requirements?

**After asking all relevant questions:**

Ask: "Are there any other requirements, constraints, concerns, or context I haven't asked about? Say 'done' when you're ready to move on."

Keep asking follow-up questions until the user says "done."

---

## PHASE 2: Generate Project Files

After the interview is complete, generate the following files in the current directory:

### `docs/prd.md`
A complete PRD based on all interview answers. Include: overview, users, core features (prioritized), out of scope, tech stack, scale targets, success criteria, integrations, implementation phases, key decisions made.

### `docs/constraints.md`
Everything the agent must NOT do. Derive these from the interview: design choices to avoid, libraries or patterns to never use, features explicitly out of scope, behaviors that would be wrong for this project. Be specific — "do not use X" not "use good judgment about X."

### `docs/progress.md`
Feature completion tracker. Pre-populate with all Phase 1 features as unchecked items. Agent updates this after every feature.

### `docs/learnings.md`
Empty error log with format instructions. Agent appends after every non-trivial bug fix.

### `docs/rules/` (one file per major component)
For each major section of the codebase identified in the interview, create a rules file with the conventions, patterns to use, and patterns to avoid for that area.

### `docs/load-testing-plan.md`
Based on the scale targets from the interview. Test scenarios for each core feature, success criteria, tool recommendation.

### `CLAUDE.md` (or `AGENTS.md` or `.cursorrules` depending on the harness)
The central agent instruction file. Must:
- Link to all docs files above
- Include only non-obvious conventions and rules
- Explicitly instruct the agent to update progress.md and learnings.md
- List what NOT to do (reference constraints.md)
- Be written as a living document — not a set-and-forget config

### Test stubs
For each core feature in the PRD, create a test stub (in the appropriate framework for the tech stack). Tests must be derived from the PRD requirements, not from the implementation.

---

## PHASE 3: Agent and Tool Checklist

Present a checklist of agents, skills, and tools to configure before implementation:

- [ ] Planner agent (for future feature planning)
- [ ] Commit agent (conventional commits, pre-checks)
- [ ] Refactor agent (code quality)
- [ ] Verification agent (browser/UI testing)
- [ ] Database MCP or integration
- [ ] Browser testing tool
- [ ] Issue tracking system
- [ ] Any integrations identified in the interview

For each item, ask if it should be configured now. If yes, add it to CLAUDE.md. If no, note it as "to be added."

---

## PHASE 4: Final Confirmation

Show a summary of everything created. List next steps. Remind the user that CLAUDE.md, progress.md, and learnings.md are living documents that must be updated throughout the build.

Say: "Your project is set up for agent-assisted development. The agent now has full context before the first prompt. Start building."
