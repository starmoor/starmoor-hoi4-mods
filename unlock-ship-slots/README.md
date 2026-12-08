# Unlock ship slots — 本地说明与适配手册

[English](#english) · [Steam 创意工坊](https://steamcommunity.com/sharedfiles/filedetails/?id=3574521037) · [GitHub](https://github.com/starmoor/starmoor-hoi4-mods)

本文件面向打开了 Mod 本地目录、想排查冲突或自行适配其他大型 Mod（如 RT56、KR、UTTNH 等）的玩家。当前适配版本：`1.20.*`。

## 改动一览与涉及文件

- 舰船设计器下层扩展至 14 槽、上层扩展至 17 槽，*不改动原有槽位及可选项*。
- 调整主力舰标志图标位置，避免与新增槽位重叠。
- 雷达、装甲等部件数量上限提升至原版的 10 倍。
- 潜艇新增槽位支持深水炸弹、舰炮、防空炮与潜艇航母机库；冰航母原引擎槽支持航母核动力引擎。
- 内置简体中文、英文、俄文三语槽位本地化。

涉及文件：
- `common/units/equipment/ship_hull_carrier.txt`
- `common/units/equipment/ship_hull_cruiser.txt`
- `common/units/equipment/ship_hull_heavy.txt`
- `common/units/equipment/ship_hull_light.txt`
- `common/units/equipment/ship_hull_submarine.txt`
- `interface/equipmentdesignerview_override.gui`
- `localisation/{simp_chinese,english,russian}/my_custom_ship_slots_l_*.yml`

## 冲突排查与自行适配

如果游戏中看到新增槽位但全部上锁无法选择，说明其他 Mod 覆盖了同名的 `ship_hull_*.txt`。可按以下三种方式处理：

1. **调整加载顺序**：在 Paradox 启动器播放集中将本 Mod 拖到冲突 Mod 之后，先尝试是否能正常游玩。
2. **用 AI 自动生成本地兼容补丁（推荐）**：用 Claude Code / Cursor / Codex 等 AI 工具打开本目录，直接让它阅读同目录下的 [AI_ADAPT_GUIDE.md](AI_ADAPT_GUIDE.md) 并为目标 Mod 生成独立本地补丁。
3. **手动 Diff 合并**：
   1. 将本目录中冲突的 `ship_hull_*.txt` 临时改名备份（例如去掉 `.txt` 后缀，避免被游戏加载）。
   2. 将目标 Mod（或新版原版游戏）的同名 `ship_hull_*.txt` 复制过来。
   3. 用 Diff 工具比对备份文件与新文件，将新增槽位和 10 倍 `module_count_limit` 合并进新文件。
   4. 删除临时备份，带 `-debug` 启动游戏并检查 `logs/error.log` 确认无新增报错。

## 核心规则与调试

- **同名覆盖装备文件，`_override` 覆盖界面文件**：
  - `common/units/equipment/ship_hull_*.txt` 必须与原版同名做整文件覆盖，**不要**加 `_override` 后缀，否则 HOI4 会合并定义并报 `module_count_limit` 重复错误。
  - `interface/equipmentdesignerview_override.gui` 必须使用 `_override` 后缀，且只保留被修改的单个顶层 `containerWindowType`（不要复制原版其余未修改的顶层窗口）。
- **槽位命名与排序**：
  - 仅修改各船体首级 archetype（如 `ship_hull_heavy`），后续型号自动继承。
  - 下层槽位命名 `fixed_ship_slot_x`（从 1 开始，驱逐舰与潜艇需 `x > 7`）；上层槽位命名 `mid_x_custom_slot`（从 4 开始）。必须保留 `fixed` / `mid` 前缀以确保排序正确。
- **热重载**：游戏内控制台输入 [`updateequipments`](https://hoi4.paradoxwikis.com/Troubleshooting) 可不重启直接重载装备定义。

各船体新增槽位允许的模块类别见文末 [新增槽位模块类别参考](#新增槽位模块类别参考--module-categories-reference)。

---

# English

[Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3574521037) · [GitHub](https://github.com/starmoor/starmoor-hoi4-mods)

Local reference and adaptation manual for players troubleshooting conflicts or adapting this mod to overhaul mods (RT56, Kaiserreich, UTTNH, etc.). Supported game version: `1.20.*`.

## What This Mod Changes

- Expands the ship designer to 14 bottom slots and 17 top slots *without altering existing slots or their options*.
- Adjusts the capital ship badge position to avoid overlapping the expanded slots.
- Increases module count limits (radar, armor, etc.) to 10× vanilla.
- Allows submarines to mount depth charges, naval guns, anti-air, and submarine carrier hangars; adds carrier nuclear engine support to the Ice Carrier's engine slot.
- Includes Simplified Chinese, English, and Russian slot localisations.

Modified & added files:
- `common/units/equipment/ship_hull_carrier.txt`
- `common/units/equipment/ship_hull_cruiser.txt`
- `common/units/equipment/ship_hull_heavy.txt`
- `common/units/equipment/ship_hull_light.txt`
- `common/units/equipment/ship_hull_submarine.txt`
- `interface/equipmentdesignerview_override.gui`
- `localisation/{simp_chinese,english,russian}/my_custom_ship_slots_l_*.yml`

## Conflict Resolution & Adaptation

If extra slots appear in the designer but are locked, another mod is overriding `ship_hull_*.txt`. Three ways to resolve it:

1. **Adjust load order**: Move this mod lower than the conflicting mod in your Paradox Launcher playset.
2. **Generate a local patch with AI (recommended)**: Open this folder in Claude Code / Cursor / Codex and ask it to follow [AI_ADAPT_GUIDE.md](AI_ADAPT_GUIDE.md) for your target mod.
3. **Manual diff merge**:
   1. Temporarily rename the conflicting `ship_hull_*.txt` in this folder (e.g., drop `.txt` so HOI4 ignores it).
   2. Copy the target mod's (or updated vanilla) `ship_hull_*.txt` into `common/units/equipment/`.
   3. Diff the backup against the new file and port over the added `module_slots` and 10× `module_count_limit` entries.
   4. Delete the temporary backup, launch with `-debug`, and inspect `logs/error.log` for zero new errors.

## Core Rules & Debugging

- **Same-name override for equipment, `_override` suffix for GUI**:
  - `common/units/equipment/ship_hull_*.txt` must keep the exact vanilla filename. Never add `_override`, or HOI4 will merge definitions and throw duplicate `module_count_limit` errors.
  - `interface/equipmentdesignerview_override.gui` must use `_override` and keep only the modified top-level `containerWindowType` (do not copy unmodified sibling windows).
- **Slot naming & inheritance**:
  - Edit only each hull's base archetype (`ship_hull_*`); higher tiers inherit automatically.
  - Bottom slots use `fixed_ship_slot_x` (starting at `1`; destroyers and submarines need `x > 7`); top slots use `mid_x_custom_slot` (starting at `4`). Keep the `fixed` / `mid` prefixes for slot ordering.
- **Hot reload**: Run [`updateequipments`](https://hoi4.paradoxwikis.com/Troubleshooting) in the in-game console to reload equipment definitions without restarting.

See [Module Categories Reference](#新增槽位模块类别参考--module-categories-reference) below for allowed module categories per hull.

---

## 新增槽位模块类别参考 / Module Categories Reference

### 巡洋舰、驱逐舰、战列舰 / Cruisers, Destroyers & Battleships

```text
ship_light_medium_battery   # 中型炮组（非主力）/ Light-medium battery
ship_heavy_battery          # 重型炮组（驱逐舰除外）/ Heavy battery (excluded on destroyers)
ship_super_heavy_battery    # 超重型炮组 / Super heavy battery
ship_anti_air               # 防空炮 / Anti-air
ship_fire_control_system    # 火控系统 / Fire control system
ship_radar                  # 雷达 / Radar
carrier_ship_engine         # 航母引擎 / Carrier engine
carrier_ship_nuclear_engine # 航母核能引擎 / Carrier nuclear engine
ship_heavy_armor            # 重型装甲 / Heavy armor
ship_depth_charge           # 反潜装备 / Depth charge
ship_mine_layer             # 布雷 / Mine layer
ship_mine_warfare           # 扫雷 / Mine warfare
ship_torpedo                # 鱼雷发射器 / Torpedo
ship_airplane_launcher      # 飞机弹射设施 / Airplane launcher
ship_extra_fuel_tank        # 额外油箱 / Extra fuel tank
```

> 驱逐舰不包含 `ship_heavy_battery`（驱逐舰/潜艇与主力舰炮组组合在引擎中为非法组合）。

### 潜艇额外包含 / Submarines (Additional)

```text
ship_torpedo_sub            # 潜艇鱼雷舱 / Submarine torpedo
ship_light_battery_sub      # 潜艇甲板炮 / Submarine deck gun
ship_sub_snorkel            # 通气管 / Snorkel
ship_sub_coating            # 消声涂层 / Anechoic coating
ship_rocket                 # 导弹发射器 / Missile launcher
ship_nuclear_rocket         # 核导弹发射器 / Nuclear missile launcher
ship_submarine_deck_space   # 潜水航母机库 / Submarine carrier hangar
```

> 潜艇水雷使用水面舰艇版本 `ship_mine_layer` 与 `ship_mine_warfare`（而非 `ship_mine_layer_sub`），以便在设计器中归入同一分组。

### 航母额外包含 / Carriers (Additional)

```text
ship_deck_space             # 机库 / Hangar deck space
big_ship_deck_space         # 冰航母机库 / Ice carrier deck space
```
