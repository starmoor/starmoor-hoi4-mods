# AI Compatibility Patch Guide — Unlock ship slots

- **中文**：在 Claude Code / Cursor / Codex 等 AI 工具中打开本目录，直接发送：「请阅读 `AI_ADAPT_GUIDE.md`，帮我为 `<目标 Mod 名称或路径>` 生成本地兼容补丁。」
- **English**: Open this folder in Claude Code / Cursor / Codex and send: *"Read `AI_ADAPT_GUIDE.md` and generate a local compatibility patch for `<target mod name or path>`."*

---

## Instructions for the AI Agent

Respond to the user in their language. Follow these steps strictly, and **never** edit Steam Workshop folders in place.

### 1. Locate Inputs

- **This mod**: The directory containing this `AI_ADAPT_GUIDE.md`. Read its exact `name` from `descriptor.mod` (strip `[DEV]` if present).
- **Target mod**: Use the path provided by the user, or locate it under `steamapps/workshop/content/394360/` by matching `name=` in `descriptor.mod` (e.g., UTTNH, RT56, Kaiserreich).
- **Local HOI4 `mod/` directory**:
  - Windows: `%USERPROFILE%\Documents\Paradox Interactive\Hearts of Iron IV\mod\`
  - macOS: `~/Documents/Paradox Interactive/Hearts of Iron IV/mod/`
  - Linux: `~/.local/share/Paradox Interactive/Hearts of Iron IV/mod/`

### 2. Scan for Overlapping Files

Check which of these files exist in the target mod:
- `common/units/equipment/ship_hull_carrier.txt`
- `common/units/equipment/ship_hull_cruiser.txt`
- `common/units/equipment/ship_hull_heavy.txt`
- `common/units/equipment/ship_hull_light.txt`
- `common/units/equipment/ship_hull_submarine.txt`
- `interface/equipmentdesignerview.gui` (or any `.gui` redefining `countryequipmentdesignerview`)

Rules:
- Do **not** copy non-conflicting files into the patch; let this mod handle them directly.
- If the target mod adds custom hull files not present in vanilla, list them and ask the user whether to expand slots in them as well.

### 3. Create a Standalone Local Patch Mod

Create a new folder in local `mod/` (e.g. `unlock-ship-slots-<target>-patch/`) and a matching outer `.mod` file:
- Declare `dependencies` in both `descriptor.mod` and the outer `.mod` using the exact `name` strings from both mods:
  ```text
  dependencies={
      "<Exact Target Mod Name>"
      "Unlock ship slots"
  }
  ```
- Set `path="mod/unlock-ship-slots-<target>-patch"` in the outer `.mod` and match `supported_version` to the current game version.

### 4. Merge Rules & Hard Constraints

1. **Same-name override for equipment (never `_override`)**:
   - Keep exact filenames for `common/units/equipment/ship_hull_*.txt`. Adding `_override` causes HOI4 to merge definitions and fail with duplicate `module_count_limit` errors.
2. **Use the target mod as the base; port only slots and limits**:
   - Preserve all target mod hull tiers, stats, tech unlocks, and default modules.
   - Mirror this mod's added `fixed_ship_slot_x` (bottom row) and `mid_x_custom_slot` (top row) into each hull's base archetype, preserving the `fixed` / `mid` prefixes for slot sorting.
   - **Never allow capital-ship heavy batteries** (such as `ship_heavy_battery`) on destroyers or submarines.
   - Scale existing `module_count_limit` values by **10×** rather than hardcoding one value.
   - If the target mod defines custom module categories under `common/units/equipment/modules/`, list them and ask the user whether to include them in the universal slots.
3. **Only touch GUI when it actually conflicts**:
   - Omit `.gui` files from the patch if the target mod does not modify the ship designer GUI.
   - If it does, base `interface/equipmentdesignerview_override.gui` on the target mod's `countryequipmentdesignerview`, port the slot anchors and capital badge offset, and keep **only that single top-level `containerWindowType`**.
4. **Never rewrite multi-thousand-line equipment files from memory**:
   - Use a small Python brace-aware script or targeted edits to avoid truncation or unbalanced braces.

### 5. Verify & Hand Off

1. Verify balanced `{` / `}` braces across all generated `.txt` and `.gui` files.
2. Confirm `dependencies` names match both mods' `descriptor.mod` files.
3. Tell the user to enable the target mod + `Unlock ship slots` + the new patch in Paradox Launcher, launch with `-debug`, open the ship designer, and check `logs/error.log` for any new errors.
