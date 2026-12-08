# Unlock ship slots

[English](#english) · [Steam 创意工坊](https://steamcommunity.com/sharedfiles/filedetails/?id=3574521037) · [GitHub](https://github.com/starmoor/starmoor-hoi4-mods)

扩展《钢铁雄心 IV》舰船设计器槽位与模块上限的独立 Mod，当前适配版本 `1.20.*`。

## 功能介绍

- 上下两栏共至少增加 14 个槽位（下层扩展至 14 槽、上层扩展至 17 槽），*不影响原有槽位及可选项*。
- 调整主力舰标志图标位置，避免与扩展槽位重叠。
- 雷达、装甲等部件数量上限提升至原版的 10 倍。
- 潜艇新增槽位可搭载深水炸弹、舰炮、防空炮与潜艇航母机库，单艘潜艇即可兼顾反潜、水面打击与制空任务。
- 冰航母原引擎槽位支持航母核动力引擎。
- 内置简体中文、英文、俄文三语新增槽位本地化。

## 涉及文件

- `common/units/equipment/ship_hull_carrier.txt`
- `common/units/equipment/ship_hull_cruiser.txt`
- `common/units/equipment/ship_hull_heavy.txt`
- `common/units/equipment/ship_hull_light.txt`
- `common/units/equipment/ship_hull_submarine.txt`
- `interface/equipmentdesignerview_override.gui`
- `localisation/{simp_chinese,english,russian}/my_custom_ship_slots_l_*.yml`

## Q&A

### 虽然有槽位但是上锁了无法选择

存在 Mod 冲突。请检查其他哪些 Mod 修改了 `ship_hull_*.txt`，先尝试在启动器播放集中将本 Mod 放到更靠后的加载顺序；若仍冲突，可参考下方 [自行适配与开发指南](#自行适配与开发指南) 手动合并。

### AI 会使用这些槽位吗？

不会。AI 只会使用预设模板，可以通过控制台 `tag` 切换国家验证。

### 可以为其他大型 Mod 做适配吗？

由于 HOI4 的 `common/units/equipment/*.txt` 不支持局部合并，每个适配补丁都必须跟随目标 Mod 的每次更新同步维护，工作量过大，因此不计划维护各大型 Mod 的官方适配补丁。如果你想用 AI 工具（如 Claude Code、Cursor、Codex）自行生成本地兼容补丁，可直接把本目录中的 [AI_ADAPT_GUIDE.md](AI_ADAPT_GUIDE.md) 交给 AI 执行，或参考下方指南手动合并。

## 自行适配与开发指南

### 核心规则

1. **同名覆盖装备文件，`_override` 覆盖界面文件**：
   - `common/units/equipment/*.txt` 必须与原版同名做整文件覆盖，**不要**加 `_override` 后缀；否则 HOI4 会将新文件与原版合并，导致 `module_count_limit` 重复报错并被原版上限覆盖。
   - `interface/*.gui` 相反，必须使用 `_override` 后缀，以窗口级方式覆盖原版设计器界面，且只保留被修改的单个顶层 `containerWindowType`（不要复制原版其余未修改的顶层窗口）。
2. **槽位命名与排序**：
   - 仅在各船体首级定义（如 `ship_hull_heavy`）中修改槽位，后续型号通过继承生效。
   - 下层槽位命名为 `fixed_ship_slot_x`（`x` 从 1 开始，超出界面显示数量的部分会自动隐藏；驱逐舰与潜艇原生下层槽位较少，`x` 上限需大于 7）。
   - 上层槽位命名为 `mid_x_custom_slot`（原版中段槽位最大到 3，因此 `x` 从 4 开始）。
   - 命名需以 `fixed` / `mid` 开头，游戏会据此对设计器槽位排序。
3. **热重载与调试**：
   - 启动参数加上 `-debug`，修改后查看 HOI4 日志目录中的 `logs/error.log`，确保无新增报错。
   - 游戏中可通过控制台命令 [`updateequipments`](https://hoi4.paradoxwikis.com/Troubleshooting) 在不重启的情况下重载装备定义。

### 手动合并 / 版本升级流程

1. 将当前 Mod 中需要合并的 `ship_hull_*.txt` 临时改名备份（例如去掉 `.txt` 后缀，避免被游戏加载）。
2. 将新版游戏或目标 Mod 的同名 `ship_hull_*.txt` 复制到 `common/units/equipment/`。
3. 用 Diff 工具比对备份文件与新文件，将新增槽位和 10 倍 `module_count_limit` 合并进新文件。
4. 删除临时备份文件，使用 `-debug` 启动游戏并打开舰船设计器验证无报错。

各船体新增槽位允许的模块类别清单见文末 [新增槽位模块类别参考](#新增槽位模块类别参考--module-categories-reference)。

---

# English

[Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3574521037) · [GitHub](https://github.com/starmoor/starmoor-hoi4-mods)

A standalone *Hearts of Iron IV* mod that expands ship designer module slots and limits. Supported game version: `1.20.*`.

## Features

- Adds at least 14 extra slots across the top and bottom rows (14 bottom slots, 17 top slots total) *without altering existing slots or their available options*.
- Adjusts the capital ship badge position so it does not overlap with the expanded slots.
- Increases module count limits (radar, armor, etc.) to 10× vanilla.
- Submarines can mount depth charges, naval guns, anti-air, and submarine carrier hangars in the new slots, allowing a single submarine to cover ASW, surface combat, and air cover.
- Adds carrier nuclear engine support to the original engine slot of the Ice Carrier.
- Includes Simplified Chinese, English, and Russian localisation for the added slots.

## Modified & Added Files

- `common/units/equipment/ship_hull_carrier.txt`
- `common/units/equipment/ship_hull_cruiser.txt`
- `common/units/equipment/ship_hull_heavy.txt`
- `common/units/equipment/ship_hull_light.txt`
- `common/units/equipment/ship_hull_submarine.txt`
- `interface/equipmentdesignerview_override.gui`
- `localisation/{simp_chinese,english,russian}/my_custom_ship_slots_l_*.yml`

## FAQ

### Slots appear in the designer, but they are locked

This indicates a mod conflict. Check which other mod edits `ship_hull_*.txt`, try placing this mod lower in your launcher load order, or merge the files manually using the [Manual Adaptation & Development Guide](#manual-adaptation--development-guide) below.

### Does the AI use the extra slots?

No. The AI only builds from preset templates, which you can verify using the `tag` console command.

### Will you make compatibility patches for overhaul mods?

HOI4 does not support partial merging for `common/units/equipment/*.txt`, so maintaining separate compatibility patches across every target mod update is not sustainable. If you use an AI coding agent (Claude Code, Cursor, Codex, etc.), point it at [AI_ADAPT_GUIDE.md](AI_ADAPT_GUIDE.md) in this folder to generate a local patch automatically, or merge manually using the guide below.

## Manual Adaptation & Development Guide

### Core Rules

1. **Same-name override for equipment, `_override` suffix for GUI**:
   - `common/units/equipment/*.txt` must keep the exact vanilla filename for file-level replacement. Do **not** add `_override`, or HOI4 will merge both files and throw duplicate `module_count_limit` errors while reverting the limits.
   - `interface/*.gui` must use the `_override` suffix for window-level GUI replacement, keeping only the modified top-level `containerWindowType` without copying unmodified sibling windows from vanilla.
2. **Slot naming & inheritance**:
   - Edit only the base archetype of each hull (`ship_hull_*`); higher tiers inherit from it.
   - Bottom-row slots use `fixed_ship_slot_x` (starting at `1`; excess indices stay hidden; destroyers and submarines need `x > 7`).
   - Top-row slots use `mid_x_custom_slot` (starting at `4`, since vanilla mid slots go up to `3`).
   - Keep the `fixed` / `mid` prefixes so the designer sorts slots correctly.
3. **Reloading & debugging**:
   - Launch with `-debug` and inspect `logs/error.log` in your HOI4 user directory to verify zero new errors.
   - Use the [`updateequipments`](https://hoi4.paradoxwikis.com/Troubleshooting) console command to reload equipment definitions without restarting.

### Manual Merge / Update Workflow

1. Temporarily rename the existing `ship_hull_*.txt` in this mod (for example, remove the `.txt` extension so the game ignores it).
2. Copy the target mod's or updated vanilla `ship_hull_*.txt` into `common/units/equipment/`.
3. Diff the backup against the new file and port over the added `module_slots` and 10× `module_count_limit` entries.
4. Delete the temporary backup, launch with `-debug`, and verify the ship designer in-game.

See [Module Categories Reference](#新增槽位模块类别参考--module-categories-reference) below for the full list of allowed module categories per hull.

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
