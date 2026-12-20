---
name: sketchup-live-control
description: Connect AI agents directly to SketchUp on Windows via a non-blocking Ruby API bridge (`ag_sketchup_bridge.rb`) or `-RubyStartup` batch scripts to create, move, resize, and tag architectural models with clean editable Groups/Components.
---

# SketchUp Live Control & Modeling Standards

Use this skill whenever the user wants an AI agent to control SketchUp directly—moving furniture ("move this table here"), placing doors/windows with high-level dimensions, or building complete interior/architectural models that remain **100% manually editable** in SketchUp.

---

## 1. Architecture: How the Agent Connects to SketchUp

SketchUp embeds a full **Ruby API** (`Sketchup.active_model`). Never try to reverse-engineer `.skp` binary files; drive SketchUp through its native Ruby kernel using either:

1. **Live TCP/JSON Bridge (`ag_sketchup_bridge.rb`)** — When SketchUp is open:
   - Install `ag_sketchup_bridge.rb` into:
     `%APPDATA%\SketchUp\SketchUp <YEAR>\SketchUp\Plugins\ag_sketchup_bridge.rb`
   - It starts a **non-blocking** `UI.start_timer(0.15, true)` loop listening on `127.0.0.1:9876` (so SketchUp's viewport never freezes).
   - The agent sends Ruby/JSON payloads over TCP to `127.0.0.1:9876` to inspect named groups, move/rotate furniture, cut openings, place doors/windows, or build new components live.
2. **Startup Batch Mode (`-RubyStartup`)** — When launching SketchUp for automated builds:
   ```powershell
   & "C:\Program Files\SketchUp\SketchUp 2024\SketchUp\SketchUp.exe" -RubyStartup "C:\path\to\build_model.rb"
   ```

---

## 2. Mandatory Modeling Standards (No Shortcuts)

Every script or live command MUST follow these rules so the user can easily make manual final touches in SketchUp:

1. **Single-Undo Transaction Safety:**
   Wrap every edit in `model.start_operation('AG: <action>', true)` and `model.commit_operation` (with `model.abort_operation` in `rescue`) so `Ctrl+Z` cleanly undoes the entire AI step.
2. **No Loose Geometry in Root Entities:**
   NEVER draw raw edges/faces directly in `model.active_entities`. Every wall, floor, door, window, table, chair, and sofa MUST be a named `Sketchup::Group` or `Sketchup::ComponentInstance` (e.g., `Table_Reception_01`, `Door_Entrance_Fluted`, `Window_Lobby_01`).
3. **Real 3D Structure & Thickness (No Flat Planes or Lazy Lines):**
   - Walls: closed 2D footprint extruded via `face.pushpull(height)`.
   - Doors & Windows: separate frame, mullions, glazing/panel, and handle sub-groups inside one parent `ComponentInstance`.
   - Furniture (tables, chairs, sofas): real legs/pedestal, seat cushion, backrest, armrests—never single placeholder boxes.
4. **Organized Tags (Layers) & Units:**
   - Use explicit millimeter/inch/foot helpers (`500.mm`, `8.feet`)—never raw floats without units.
   - Assign every entity to clean Tags: `01_Walls`, `02_Doors`, `03_Windows`, `04_Furniture`, `05_Lighting_Signage`.
5. **Safe Relative Edits ("Move this table here"):**
   Look up entities by `entity.name` (`model.entities.grep(Sketchup::Group).find { |g| g.name == 'Table_01' }`) and apply `Geom::Transformation.translation([dx.mm, dy.mm, dz.mm])` rather than rebuilding the model.
