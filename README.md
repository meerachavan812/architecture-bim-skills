# Architecture, BIM & Indian Land-Plotting Agent Skills

Open-source **AI Agent Skills (`SKILL.md`)** for architects, BIM managers, civil/town-planning engineers, and CAD automation workflows — maintained by **Meera Chavan** (`@meerachavan812`).

Compatible with **Google Antigravity**, **Claude Code**, **Cursor**, **Codex**, and any agent supporting the `SKILL.md` standard.

---

## Included Skills

| Skill | Focus | Path |
| --- | --- | --- |
| **India 7/12 & Land Records** | Maharashtra 7/12 (Satbara Utara), Gatbook / Mojni maps, `Ha-Are-SqM`, `साखळी` conversions | [skills/india-7-12-land-records/SKILL.md](skills/india-7-12-land-records/SKILL.md) |
| **India UDCPR NA Plotting** | Maharashtra UDCPR Chapter III: 10% RG/ROS, Table 3A road widths (`9m`/`12m`/`15m`), cul-de-sacs | [skills/india-udcpr-na-plotting/SKILL.md](skills/india-udcpr-na-plotting/SKILL.md) |
| **Revit & BIM Automation** | Revit 2024 + IFC4 + DWG/DXF linking, `ExternalEvent` transaction safety, ISO 19650 auditing | [skills/revit-bim-automation/SKILL.md](skills/revit-bim-automation/SKILL.md) |
| **AutoCAD Plotting & Drafting** | Headless `accoreconsole.exe` `.scr` automation, layer standards, `.dwg`/`.dxf` export | [skills/autocad-plotting-drafting/SKILL.md](skills/autocad-plotting-drafting/SKILL.md) |
| **BIM MCP Ecosystem** | Connecting Revit, AutoCAD, and IFC4 with open-source MCP servers safely | [skills/bim-mcp-ecosystem/SKILL.md](skills/bim-mcp-ecosystem/SKILL.md) |
| **SketchUp Live Control** | Live Ruby TCP/JSON bridge (`ag_sketchup_bridge.rb`), `-RubyStartup` batching, editable Groups/Tags | [skills/sketchup-live-control/SKILL.md](skills/sketchup-live-control/SKILL.md) |

---

## How to Use

1. **Clone this repository**:
   ```bash
   git clone https://github.com/meerachavan812/architecture-bim-skills.git
   ```
2. **Copy any skill folder** into your agent's skills directory (e.g., `~/.gemini/skills/`, `.claude/skills/`, or `.cursor/skills/`).
3. **Contribute**: PRs with regional DCR/UDCPR rules (PMRDA, MMRDA, BMC, Town Planning), Revit/Dynamo scripts, and CAD templates are welcome!

## License

MIT License — free for the architecture & BIM community to copy, adapt, and share.
