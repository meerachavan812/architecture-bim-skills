---
name: revit-bim-automation
description: Automate Revit 2024 BIM workflows safely using IFC4/DWG/DXF linking, ISO 19650 naming, model health auditing, and thread-safe ExternalEvent/Transaction patterns.
---

# Revit & BIM Automation (`revit-bim-automation`)

## 1. Revit API Threading & Safety Rules

- The **Revit API is strictly single-threaded** (UI thread only). Never mutate a live Revit document from a background thread.
- Any live MCP or pyRevit bridge MUST queue mutations through Revit's `ExternalEvent` framework and wrap every edit in an explicit `Transaction` (`using (var tx = new Transaction(doc, "..."))`).
- **Non-Destructive Rule**: Never overwrite live `.rvt` central/client models without a backup or working copy; keep shared family libraries read-only.

## 2. DWG/DXF & IFC4 Interoperability Workflow

When live Revit MCP is not connected, use the **Clean Handoff Pipeline**:
1. **2D Site / Plotting**: Generate layered `.dwg` / `.dxf` (`SITE_BOUNDARY`, `PLOTS`, `ROAD_9M`, `RG_OPEN_SPACE`, `TEXT_LABELS`) in meters.
2. **3D BIM / Parcels**: Generate **ISO-16739 `IFC4`** (`IfcProject` → `IfcSite` → `IfcBuildingElementProxy` / `IfcSpace`) with `IFCSIUNIT(*,.LENGTHUNIT.,$,.METRE.)`.
3. **Revit Import/Link**:
   - Link CAD: `Insert → Link CAD` (Import Units: `Meter`, Positioning: `Origin to Origin`).
   - Link IFC: `Insert → Link IFC` for 3D massing, site pads, and schedule inspection.

## 3. Model Health Audit Checklist

- Count warnings, unplaced rooms, unused families, and view clutter.
- Enforce ISO 19650 / consistent parameter naming across `IfcSite`, `IfcBuilding`, and `IfcSpace`.
