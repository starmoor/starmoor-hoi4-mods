# Unlock plane slots

[English](#english) · [Steam 创意工坊](https://steamcommunity.com/sharedfiles/filedetails/?id=3575118519) · [GitHub](https://github.com/starmoor/starmoor-hoi4-mods)

扩展《钢铁雄心 IV》飞机设计器槽位与模块上限的独立 Mod，当前适配版本 `1.20.*`。

## 功能介绍

- 上下两栏共至少增加 14 个槽位，*不影响原有槽位及可选项*。
- 所有新增槽位均为万能槽位，涵盖全部武器（含战术武器 `tac_weapon` 与战略武器 `strat_weapon`）、引擎与特殊功能模块，由制造成本自然限制配装。
- 各类模块数量上限提升至原版的 10 倍。
- 内置简体中文、英文、俄文三语新增槽位本地化。

## 涉及文件

- `common/units/equipment/plane_airframes.txt`
- `interface/plane_designer_view_override.gui`
- `localisation/{simp_chinese,english,russian}/my_custom_plane_slots_l_*.yml`

## Q&A

### 虽然有槽位但是上锁了无法选择

存在 Mod 冲突。请检查其他哪些 Mod 修改了 `plane_airframes.txt`，先尝试在启动器播放集中将本 Mod 放到更靠后的加载顺序；若仍冲突，可参考下方 [自行适配与开发指南](#自行适配与开发指南) 手动合并。

### AI 会使用这些槽位吗？

不会。AI 只会使用预设模板，可以通过控制台 `tag` 切换国家验证。

### 可以调整制造成本吗？

成本直接关联原版设计和 AI 平衡，本 Mod 不修改制造成本。

### 支持战略和战术武器吗？

支持。现已在所有新增万能槽中加入战略武器 `strat_weapon` 与战术武器 `tac_weapon`。

### 可以为其他大型 Mod 做适配吗？

由于 HOI4 的 `common/units/equipment/*.txt` 不支持局部合并，每个适配补丁都必须跟随目标 Mod 的每次更新同步维护，工作量过大，因此不计划维护各大型 Mod 的官方适配补丁。如果你想用 AI 工具（如 Claude Code、Cursor、Codex）自行生成本地兼容补丁，可直接把本目录中的 [AI_ADAPT_GUIDE.md](AI_ADAPT_GUIDE.md) 交给 AI 执行，或参考下方指南手动合并。

## 自行适配与开发指南

### 核心规则

1. **同名覆盖装备文件，`_override` 覆盖界面文件**：
   - `common/units/equipment/plane_airframes.txt` 必须与原版同名做整文件覆盖，**不要**加 `_override` 后缀；否则 HOI4 会将新文件与原版合并，导致 `module_count_limit` 重复报错并被原版上限覆盖。
   - `interface/plane_designer_view_override.gui` 相反，必须使用 `_override` 后缀，以窗口级方式覆盖原版设计器界面，且只保留被修改的单个顶层 `containerWindowType`（不要复制原版其余未修改的顶层窗口）。
2. **槽位编号与结构**：
   - 原版副武器槽位 `fixed_auxiliary_weapon_slot_*` 最大到 4，新增副武器槽从 5 开始编号。
   - 新增特殊功能槽 `special_type_slot_*` 从 7 开始编号。
   - 为方便版本升级时做 Diff 比对，各机型直接展开槽位定义，未采用隐式继承。
3. **热重载与调试**：
   - 启动参数加上 `-debug`，修改后查看 HOI4 日志目录中的 `logs/error.log`，确保无新增报错。
   - 游戏中可通过控制台命令 [`updateequipments`](https://hoi4.paradoxwikis.com/Troubleshooting) 在不重启的情况下重载装备定义。

### 手动合并 / 版本升级流程

1. 将当前 Mod 的 `plane_airframes.txt` 临时改名备份（例如去掉 `.txt` 后缀，避免被游戏加载）。
2. 将新版游戏或目标 Mod 的 `plane_airframes.txt` 复制到 `common/units/equipment/`。
3. 用 Diff 工具比对备份文件与新文件，将新增万能槽位和 10 倍 `module_count_limit` 合并进新文件。
4. 删除临时备份文件，使用 `-debug` 启动游戏并打开飞机设计器验证无报错。

万能槽位允许的完整模块类别清单见文末 [万能槽位模块类别参考](#万能槽位模块类别参考--universal-slot-module-categories)。

---

# English

[Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3575118519) · [GitHub](https://github.com/starmoor/starmoor-hoi4-mods)

A standalone *Hearts of Iron IV* mod that expands plane designer module slots and limits. Supported game version: `1.20.*`.

## Features

- Adds at least 14 extra slots across the upper and lower panels *without altering existing slots or their available options*.
- All newly added slots are universal slots covering weapons (including tactical weapons `tac_weapon` and strategic weapons `strat_weapon`), engines, and special modules, leaving manufacturing cost as the natural limiter.
- Increases module count limits to 10× vanilla.
- Includes Simplified Chinese, English, and Russian localisation for the added slots.

## Modified & Added Files

- `common/units/equipment/plane_airframes.txt`
- `interface/plane_designer_view_override.gui`
- `localisation/{simp_chinese,english,russian}/my_custom_plane_slots_l_*.yml`

## FAQ

### Slots appear in the designer, but they are locked

This indicates a mod conflict. Check which other mod edits `plane_airframes.txt`, try placing this mod lower in your launcher load order, or merge the files manually using the [Manual Adaptation & Development Guide](#manual-adaptation--development-guide) below.

### Does the AI use the extra slots?

No. The AI only builds from preset templates, which you can verify using the `tag` console command.

### Can manufacturing costs be reduced?

Manufacturing costs are tied to vanilla balance and AI behavior, so this mod intentionally leaves costs unchanged.

### Are strategic and tactical weapons supported?

Yes. Both `strat_weapon` and `tac_weapon` are included in all newly added universal slots.

### Will you make compatibility patches for overhaul mods?

HOI4 does not support partial merging for `common/units/equipment/*.txt`, so maintaining separate compatibility patches across every target mod update is not sustainable. If you use an AI coding agent (Claude Code, Cursor, Codex, etc.), point it at [AI_ADAPT_GUIDE.md](AI_ADAPT_GUIDE.md) in this folder to generate a local patch automatically, or merge manually using the guide below.

## Manual Adaptation & Development Guide

### Core Rules

1. **Same-name override for equipment, `_override` suffix for GUI**:
   - `common/units/equipment/plane_airframes.txt` must keep the exact vanilla filename for file-level replacement. Do **not** add `_override`, or HOI4 will merge both files and throw duplicate `module_count_limit` errors while reverting the limits.
   - `interface/plane_designer_view_override.gui` must use the `_override` suffix for window-level GUI replacement, keeping only the modified top-level `containerWindowType` without copying unmodified sibling windows from vanilla.
2. **Slot numbering & layout**:
   - Vanilla auxiliary weapon slots (`fixed_auxiliary_weapon_slot_*`) go up to 4; added auxiliary slots start at 5.
   - Added special slots (`special_type_slot_*`) start at 7.
   - Airframe slot blocks are written out explicitly rather than inherited to keep diffs clear across game updates.
3. **Reloading & debugging**:
   - Launch with `-debug` and inspect `logs/error.log` in your HOI4 user directory to verify zero new errors.
   - Use the [`updateequipments`](https://hoi4.paradoxwikis.com/Troubleshooting) console command to reload equipment definitions without restarting.

### Manual Merge / Update Workflow

1. Temporarily rename the existing `plane_airframes.txt` in this mod (for example, remove the `.txt` extension so the game ignores it).
2. Copy the target mod's or updated vanilla `plane_airframes.txt` into `common/units/equipment/`.
3. Diff the backup against the new file and port over the added universal `module_slots` and 10× `module_count_limit` entries.
4. Delete the temporary backup, launch with `-debug`, and verify the plane designer in-game.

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
