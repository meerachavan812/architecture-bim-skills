# agents.md â€” Mandatory Agent Operating Rules

Every AI agent operating in a repository derived from `agent-workflow` MUST follow these rules.

## 1. Context First

Before starting work, check Meera's personal context repositories if relevant:
- `meerachavan812/life` (`me.md`, `goals.md`, `plans.md`, `career-and-acceptances.md`)
- `meerachavan812/family`
- `meerachavan812/fitness`
- `meerachavan812/travel`
- `meerachavan812/job-search` / `resume` / `portfolio`

## 2. Branch Naming Convention

Never do experimental or feature work directly on `main` once a repo is initialized. Always create a properly named branch:

| Prefix | Purpose | Example |
| --- | --- | --- |
| `feat/` | New feature or deliverable | `feat/revit-wall-schedule-export` |
| `exp/` | Exploring an idea (may be kept or discarded) | `exp/dynamo-vs-pyrevit-qto` |
| `fix/` | Bug fix or model/script correction | `fix/workset-naming-lint` |
| `bim/` | BIM/CAD modelling, family, or drawing tasks | `bim/lod300-level2-floorplan` |
| `docs/` | Documentation, ADRs, or skill updates | `docs/add-bluebeam-workflow` |
| `chore/` | Tooling, CI, cleanup, repo setup | `chore/init-repo-structure` |

## 3. Commit & Push Every Iteration

- Commit **each and every meaningful iteration** — do not accumulate hours of unversioned changes.
- **After every commit, push to GitHub (`git push`) immediately** so remote history is always maintained and up to date.
- Use Conventional Commits:
  - `feat: ...`, `exp: ...`, `fix: ...`, `bim: ...`, `docs: ...`, `decision: ...`, `chore: ...`
- Every commit message should explain **what** changed and **why**.

## 4. Document All Explored Ideas & Reasoning (Adopted AND Rejected)

Whenever you explore an approach, tool, architecture, or design idea â€” **especially if you decide NOT to use it** â€” you MUST log it in `decisions/decisions.md` (and create an ADR in `decisions/` for major choices):

- **What was explored:** The idea, library, MCP, or modelling strategy tested.
- **Status:** `Adopted` | `Rejected` | `Deferred`
- **Reasoning:** Concrete reasons why it was taken or why it was NOT taken (performance, Revit API limits, cost, complexity, standards compliance, etc.).
- **Branch / Commit Reference:** Link the `exp/...` branch or commit hash so future agents never repeat a dead-end exploration.

## 5. Non-Destructive BIM/CAD & Data Safety

- Never overwrite live Revit/CAD models without a backup or working copy.
- Never store secrets, API tokens, or personal IDs in Git.
- Keep central/shared BIM libraries read-only unless explicitly authorized.
