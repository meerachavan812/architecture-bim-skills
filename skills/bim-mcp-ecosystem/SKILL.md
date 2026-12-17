---
name: bim-mcp-ecosystem
description: Reference guide for connecting AI agents to Autodesk Revit, AutoCAD, and IFC4 BIM workflows using open-source Model Context Protocol (MCP) servers.
---

# BIM & Architecture MCP Ecosystem (`bim-mcp-ecosystem`)

## 1. Architecture Pattern for Live Revit MCP

1. **AI Client** (Antigravity / Claude / Cursor) sends structured JSON tool calls.
2. **MCP Server** (Node/Python/.NET) forwards commands over Named Pipes, Stdio, or localhost HTTP.
3. **Revit Add-in / pyRevit Bridge** executes inside Revit's UI thread via `ExternalEvent` + `Transaction`.

## 2. Notable Open-Source Revit MCP Projects

- `bimwright/rvt-mcp` — .NET MCP gateway (Revit 2022–2027) with typed element/view/schedule/family tools.
- `shuotao/REVIT_MCP_study` — Runtime MCP tools + BIM SOPs + skill files.
- `oakplank/RevitMCP` — Lightweight Windows named-pipe C# add-in for auditing & element inspection.
- `Ziad-Amr1/bim-ai-agent` — pyRevit + Flask bridge with manual UI confirmation for transaction safety.
- `sharafutdinovdi/revit-model-mcp` — Apache-2.0 server with rollback and safe-commit support.

## 3. Hybrid Fallback (When No Live Revit Add-in Is Installed)

Combine:
- **AutoCAD `accoreconsole.exe`** for 2D `.dwg`/`.dxf` drafting.
- **Python `IFC4` generators** for 3D BIM parcels/massing.
- **Interactive 2D/3D viewers** for visual verification before linking into Revit.
