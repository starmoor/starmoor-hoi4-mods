# Unlock plane slots — 本地说明与适配手册

[English](#english) · [Steam 创意工坊](https://steamcommunity.com/sharedfiles/filedetails/?id=3575118519) · [GitHub](https://github.com/starmoor/starmoor-hoi4-mods)

本文件面向打开了 Mod 本地目录、想排查冲突或自行适配其他大型 Mod（如 RT56、KR、UTTNH 等）的玩家。当前适配版本：`1.20.*`。

## 改动一览与涉及文件

- 飞机设计器上下两栏共至少增加 14 个槽位，*不改动原有槽位及可选项*。
- 所有新增槽位均为万能槽位，涵盖全部武器（含战术武器 `tac_weapon` 与战略武器 `strat_weapon`）、引擎与特殊功能模块。
- 各类模块数量上限提升至原版的 10 倍。
- 内置简体中文、英文、俄文三语槽位本地化。

涉及文件：
- `common/units/equipment/plane_airframes.txt`
- `interface/plane_designer_view_override.gui`
- `localisation/{simp_chinese,english,russian}/my_custom_plane_slots_l_*.yml`

## 冲突排查与自行适配

如果游戏中看到新增槽位但全部上锁无法选择，说明其他 Mod 覆盖了同名的 `plane_airframes.txt`。可按以下三种方式处理：

1. **调整加载顺序**：在 Paradox 启动器播放集中将本 Mod 拖到冲突 Mod 之后，先尝试是否能正常游玩。
2. **用 AI 自动生成本地兼容补丁（推荐）**：用 Claude Code / Cursor / Codex 等 AI 工具打开本目录，直接让它阅读同目录下的 [AI_ADAPT_GUIDE.md](AI_ADAPT_GUIDE.md) 并为目标 Mod 生成独立本地补丁。
3. **手动 Diff 合并**：
   1. 将本目录的 `plane_airframes.txt` 临时改名备份（例如去掉 `.txt` 后缀，避免被游戏加载）。
   2. 将目标 Mod（或新版原版游戏）的 `plane_airframes.txt` 复制过来。
   3. 用 Diff 工具比对备份文件与新文件，将新增万能槽位和 10 倍 `module_count_limit` 合并进新文件。
   4. 删除临时备份，带 `-debug` 启动游戏并检查 `logs/error.log` 确认无新增报错。

## 核心规则与调试

- **同名覆盖装备文件，`_override` 覆盖界面文件**：
  - `common/units/equipment/plane_airframes.txt` 必须与原版同名做整文件覆盖，**不要**加 `_override` 后缀，否则 HOI4 会合并定义并报 `module_count_limit` 重复错误。
  - `interface/plane_designer_view_override.gui` 必须使用 `_override` 后缀，且只保留被修改的单个顶层 `containerWindowType`（不要复制原版其余未修改的顶层窗口）。
- **槽位编号与结构**：
  - 原版副武器槽 `fixed_auxiliary_weapon_slot_*` 最大到 4，新增副武器槽从 5 开始编号（`5..11`）。
  - 新增特殊功能槽 `special_type_slot_*` 从 7 开始编号（`7..13`）。
  - 各机型直接展开槽位定义，方便跨版本 Diff 比对。
- **热重载**：游戏内控制台输入 [`updateequipments`](https://hoi4.paradoxwikis.com/Troubleshooting) 可不重启直接重载装备定义。

万能槽位允许的完整模块类别见文末 [万能槽位模块类别参考](#万能槽位模块类别参考--universal-slot-module-categories)。

---

# English

[Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3575118519) · [GitHub](https://github.com/starmoor/starmoor-hoi4-mods)

Local reference and adaptation manual for players troubleshooting conflicts or adapting this mod to overhaul mods (RT56, Kaiserreich, UTTNH, etc.). Supported game version: `1.20.*`.

## What This Mod Changes

- Adds at least 14 extra slots across the plane designer's upper and lower panels *without altering existing slots or their options*.
- All newly added slots are universal slots covering weapons (including `tac_weapon` and `strat_weapon`), engines, and special modules.
- Increases module count limits to 10× vanilla.
- Includes Simplified Chinese, English, and Russian slot localisations.

Modified & added files:
- `common/units/equipment/plane_airframes.txt`
- `interface/plane_designer_view_override.gui`
- `localisation/{simp_chinese,english,russian}/my_custom_plane_slots_l_*.yml`

## Conflict Resolution & Adaptation

If extra slots appear in the designer but are locked, another mod is overriding `plane_airframes.txt`. Three ways to resolve it:

1. **Adjust load order**: Move this mod lower than the conflicting mod in your Paradox Launcher playset.
2. **Generate a local patch with AI (recommended)**: Open this folder in Claude Code / Cursor / Codex and ask it to follow [AI_ADAPT_GUIDE.md](AI_ADAPT_GUIDE.md) for your target mod.
3. **Manual diff merge**:
   1. Temporarily rename `plane_airframes.txt` in this folder (e.g., drop `.txt` so HOI4 ignores it).
   2. Copy the target mod's (or updated vanilla) `plane_airframes.txt` into `common/units/equipment/`.
   3. Diff the backup against the new file and port over the universal `module_slots` and 10× `module_count_limit` entries.
   4. Delete the temporary backup, launch with `-debug`, and inspect `logs/error.log` for zero new errors.

## Core Rules & Debugging

- **Same-name override for equipment, `_override` suffix for GUI**:
  - `common/units/equipment/plane_airframes.txt` must keep the exact vanilla filename. Never add `_override`, or HOI4 will merge definitions and throw duplicate `module_count_limit` errors.
  - `interface/plane_designer_view_override.gui` must use `_override` and keep only the modified top-level `containerWindowType` (do not copy unmodified sibling windows).
- **Slot numbering & layout**:
  - Vanilla auxiliary weapon slots (`fixed_auxiliary_weapon_slot_*`) go up to 4; added auxiliary slots start at 5 (`5..11`).
  - Added special slots (`special_type_slot_*`) start at 7 (`7..13`).
  - Airframe slot blocks are written out explicitly rather than inherited to keep diffs clear across updates.
- **Hot reload**: Run [`updateequipments`](https://hoi4.paradoxwikis.com/Troubleshooting) in the in-game console to reload equipment definitions without restarting.

See [Universal Slot Module Categories](#万能槽位模块类别参考--universal-slot-module-categories) below for the full list of allowed module categories.

---

## 万能槽位模块类别参考 / Universal Slot Module Categories

```text
# 武器与任务设备 / Weapons & Mission Equipment
fighter_weapon
cas_weapon
nav_bomber_weapon
kamikaze_bomber_weapon
tac_weapon
strat_weapon
recon_camera
mine_warfare_offense
mine_warfare_defense

# 引擎 / Engines
plane_engine_type
twin_plane_engine_type
medium_plane_engine_type
quad_large_plane_engine_type
plane_jet_engine_type
twin_plane_jet_engine_type
medium_plane_jet_engine_type
quad_large_plane_jet_engine_type
large_plane_jet_engine_type
plane_rocket_engine_type

# 特殊模块 / Special Modules
plane_special_module_small
plane_special_module_medium
plane_special_module_large
plane_special_module_bomb_sights
plane_special_module_radio_navigation
plane_special_module_air_ground_radar
plane_special_module_air_air_radar
plane_special_module_defense_turret
plane_special_module_defense_turret_x2
```
