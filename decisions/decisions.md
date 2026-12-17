# Decisions & Exploration Log

Every idea explored in this repository â€” **both adopted and rejected** â€” must be recorded here with clear reasoning so no agent repeats failed experiments or loses context.

## Summary Table

| ID | Date | Idea / Topic | Status | Branch / Ref | Summary Reason |
| --- | --- | --- | --- | --- | --- |
| ADR-0001 | 2026-12-17 | Use `agent-workflow` as GitHub template repo | Adopted | `main` | Standardizes branching, iteration commits, decision logs, and BIM/CAD skills across all new repos |

---

## Detailed Entries

### ADR-0001 â€” Use `agent-workflow` as GitHub Template Repository
- **Date:** 2026-12-17
- **Status:** Adopted
- **Context:** Starting new projects with AI agents requires consistent Git hygiene, iteration tracking, and domain-specific BIM/CAD skills.
- **Options Considered:**
  1. Repeat instructions in chat prompts for every new repo (Rejected â€” error-prone, loses context across sessions).
  2. Maintain a dedicated GitHub template repo with `agents.md`, `decisions/`, and `skills/` (Adopted).
- **Why Adopted:** Any agent can read `meerachavan812/agent-workflow` on Turn 1 and immediately follow the exact workflow.
