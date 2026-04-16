# Project Setup (cortextOS skill)

> Scaffolds a complete AI-assisted development environment via the 9-step pre-build framework.
> Harness-agnostic version: see `skill/prompt.md` for universal copy-paste format.

Trigger: "Run project setup" or "/project-setup" or "Set up this project"

---

This skill implements the universal prompt in `skill/prompt.md` as a structured cortextOS skill.

For full phase-by-phase instructions, read `skill/prompt.md` — that file is the canonical source of truth for this skill's behavior.

## Phases

1. Requirements interview (open-ended, multi-domain, until user says "done")
2. Generate all project files (PRD, constraints, progress, learnings, rules, load testing)
3. Generate CLAUDE.md linking everything
4. Agent/MCP configuration checklist
5. Spec-derived test stubs
6. Final confirmation and next steps

## Per-Project Onboarding (Existing Project)

If the project already has files:

```bash
ls docs/ 2>/dev/null
cat CLAUDE.md 2>/dev/null | head -30
```

- CLAUDE.md exists: audit against the framework, add missing sections (do not replace)
- docs/ partially populated: create only missing files
- Tests exist: note whether they are spec-derived or code-derived in CLAUDE.md
- No PRD: run Phase 1 interview, create docs/prd.md, link from CLAUDE.md

## Templates

All templates are in `templates/` adjacent to this skill. Use them as starting points — do not start from blank files.

## Reference

- Framework: `FRAMEWORK.md`
- Universal prompt: `skill/prompt.md`
- Source video: https://youtu.be/ywIhw15za9Y
