---
name: autocad-plotting-drafting
description: Draft 2D architectural site plans and NA plotting layouts headlessly using AutoCAD accoreconsole.exe (.scr scripts), standard layers, closed polylines, and clean DWG/DXF exports.
---

# AutoCAD Headless Plotting & Drafting (`autocad-plotting-drafting`)

## 1. `accoreconsole.exe` Script Rules (Verified Gotchas)

- Always start with `FILEDIA 0` so `SAVEAS` and `DXFOUT` never hang waiting for a UI file dialog.
- Always create layers with `-LAYER M <LAYER_NAME> C <COLOR>  ` (Make + Color + two spaces/newlines to exit `-LAYER`) instead of `-LAYER S <NAME>` (which fails if the layer does not exist yet).
- End every closed parcel boundary with `C` (Close) on `PLINE`.
- Save both `.dwg` (`SAVEAS 2018 "<path>"`) and `.dxf` (`DXFOUT "<path>" 16`).

## 2. Standard Plotting Layers

| Layer Name | AutoCAD Color | Purpose |
| --- | --- | --- |
| `SITE_BOUNDARY` | `1` (Red) | Outer survey/7-12 boundary |
| `PLOTS` | `3` (Green) | Subdivided saleable plot polylines |
| `ROAD_9M` | `8` (Grey) | Internal road corridor |
| `RG_OPEN_SPACE` | `92` (Green-Teal) | Recreational Open Space (10% RG) |
| `TEXT_LABELS` | `7` (White/Black) | Plot numbers, areas, road labels, title block |
