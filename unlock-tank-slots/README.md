# Unlock tank slots

[English](#english) · [Steam 创意工坊](https://steamcommunity.com/sharedfiles/filedetails/?id=3573741950) · [GitHub](https://github.com/starmoor/starmoor-hoi4-mods)

扩展《钢铁雄心 IV》坦克设计器槽位与模块上限的独立 Mod，当前适配版本 `1.20.*`。

## 功能介绍

- 坦克设计器新增 8 个特殊模块槽位，*不影响原有槽位*，保持单主炮设计。
- 新增槽位的可选项与原有特殊模块槽位一致。
- 各部件数量上限提升至原版的 10 倍。
- 特殊项目“陆地巡洋舰”取消 5 工厂建造限制，且新增槽位为万能槽位。
- 内置简体中文、英文、俄文三语新增槽位本地化。

## 涉及文件

- `common/units/equipment/tank_chassis.txt`
- `interface/tank_designer_view_override.gui`
- `localisation/{simp_chinese,english,russian}/my_custom_tank_slots_l_*.yml`

## Q&A

### 虽然有槽位但是上锁了无法选择

存在 Mod 冲突。请检查其他哪些 Mod 修改了 `tank_chassis.txt`，先尝试在启动器播放集中将本 Mod 放到更靠后的加载顺序；若仍冲突，可参考下方 [自行适配与开发指南](#自行适配与开发指南) 手动合并。

### AI 会使用这些槽位吗？

不会。AI 只会使用预设模板，可以通过控制台 `tag` 切换国家验证。

### 可以为其他大型 Mod 做适配吗？

由于 HOI4 的 `common/units/equipment/*.txt` 不支持局部合并，每个适配补丁都必须跟随目标 Mod 的每次更新同步维护，工作量过大，因此不计划维护各大型 Mod 的官方适配补丁。如果你想用 AI 工具（如 Claude Code、Cursor、Codex）自行生成本地兼容补丁，可直接把本目录中的 [AI_ADAPT_GUIDE.md](AI_ADAPT_GUIDE.md) 交给 AI 执行，或参考下方指南手动合并。

## 致谢

参考了 [@W123](https://steamcommunity.com/profiles/76561198981406887/myworkshopfiles/) 的 [解锁坦克设计栏](https://steamcommunity.com/sharedfiles/filedetails/?id=3162367304)。

## 自行适配与开发指南

### 核心规则

1. **同名覆盖装备文件，`_override` 覆盖界面文件**：
   - `common/units/equipment/tank_chassis.txt` 必须与原版同名做整文件覆盖，**不要**加 `_override` 后缀；否则 HOI4 会将新文件与原版合并，导致 `module_count_limit` 重复报错并被原版上限覆盖。
   - `interface/tank_designer_view_override.gui` 相反，必须使用 `_override` 后缀，以窗口级方式覆盖原版设计器界面，且只保留被修改的单个顶层 `containerWindowType`（不要复制原版其余未修改的顶层窗口）。
2. **热重载与调试**：
   - 启动参数加上 `-debug`，修改后查看 HOI4 日志目录中的 `logs/error.log`，确保无新增报错。
   - 游戏中可通过控制台命令 [`updateequipments`](https://hoi4.paradoxwikis.com/Troubleshooting) 在不重启的情况下重载装备定义。

### 手动合并 / 版本升级流程

1. 将当前 Mod 的 `tank_chassis.txt` 临时改名备份（例如去掉 `.txt` 后缀，避免被游戏加载）。
2. 将新版游戏或目标 Mod 的 `tank_chassis.txt` 复制到 `common/units/equipment/`。
3. 用 Diff 工具比对备份文件与新文件，将新增槽位、10 倍 `module_count_limit` 与陆地巡洋舰改动合并进新文件。
4. 删除临时备份文件，使用 `-debug` 启动游戏并打开坦克设计器验证无报错。

---

# English

[Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3573741950) · [GitHub](https://github.com/starmoor/starmoor-hoi4-mods)

A standalone *Hearts of Iron IV* mod that expands tank designer module slots and limits. Supported game version: `1.20.*`.

## Features

- Adds 8 extra special module slots to the tank designer *without altering existing slots*, keeping a single main gun layout.
- Each added slot mirrors the allowed options of the original special module slots.
- Increases module count limits to 10× vanilla.
- For the "Land Cruiser" special project: removes the 5-factory production limit and makes its newly added slots universal.
- Includes Simplified Chinese, English, and Russian localisation for the added slots.

## Modified & Added Files

- `common/units/equipment/tank_chassis.txt`
- `interface/tank_designer_view_override.gui`
- `localisation/{simp_chinese,english,russian}/my_custom_tank_slots_l_*.yml`

## FAQ

### Slots appear in the designer, but they are locked

This indicates a mod conflict. Check which other mod edits `tank_chassis.txt`, try placing this mod lower in your launcher load order, or merge the files manually using the [Manual Adaptation & Development Guide](#manual-adaptation--development-guide) below.

### Does the AI use the extra slots?

No. The AI only builds from preset templates, which you can verify using the `tag` console command.

### Will you make compatibility patches for overhaul mods?

HOI4 does not support partial merging for `common/units/equipment/*.txt`, so maintaining separate compatibility patches across every target mod update is not sustainable. If you use an AI coding agent (Claude Code, Cursor, Codex, etc.), point it at [AI_ADAPT_GUIDE.md](AI_ADAPT_GUIDE.md) in this folder to generate a local patch automatically, or merge manually using the guide below.

## Credits

Inspired by [@W123](https://steamcommunity.com/profiles/76561198981406887/myworkshopfiles/)'s [解锁坦克设计栏](https://steamcommunity.com/sharedfiles/filedetails/?id=3162367304).

## Manual Adaptation & Development Guide

### Core Rules

1. **Same-name override for equipment, `_override` suffix for GUI**:
   - `common/units/equipment/tank_chassis.txt` must keep the exact vanilla filename for file-level replacement. Do **not** add `_override`, or HOI4 will merge both files and throw duplicate `module_count_limit` errors while reverting the limits.
   - `interface/tank_designer_view_override.gui` must use the `_override` suffix for window-level GUI replacement, keeping only the modified top-level `containerWindowType` without copying unmodified sibling windows from vanilla.
2. **Reloading & debugging**:
   - Launch with `-debug` and inspect `logs/error.log` in your HOI4 user directory to verify zero new errors.
   - Use the [`updateequipments`](https://hoi4.paradoxwikis.com/Troubleshooting) console command to reload equipment definitions without restarting.

### Manual Merge / Update Workflow

1. Temporarily rename the existing `tank_chassis.txt` in this mod (for example, remove the `.txt` extension so the game ignores it).
2. Copy the target mod's or updated vanilla `tank_chassis.txt` into `common/units/equipment/`.
3. Diff the backup against the new file and port over the added `module_slots`, 10× `module_count_limit` entries, and Land Cruiser changes.
4. Delete the temporary backup, launch with `-debug`, and verify the tank designer in-game.
