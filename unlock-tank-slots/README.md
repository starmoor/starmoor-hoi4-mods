# Unlock tank slots — 本地说明与适配手册

[English](#english) · [Steam 创意工坊](https://steamcommunity.com/sharedfiles/filedetails/?id=3573741950) · [GitHub](https://github.com/starmoor/starmoor-hoi4-mods)

本文件面向打开了 Mod 本地目录、想排查冲突或自行适配其他大型 Mod（如 RT56、KR、UTTNH 等）的玩家。当前适配版本：`1.20.*`。

## 改动一览与涉及文件

- 坦克设计器新增 8 个特殊模块槽位，*不改动原有槽位*，保持单主炮设计，可选项与原特殊模块槽一致。
- 各部件数量上限提升至原版的 10 倍。
- 特殊项目“陆地巡洋舰”取消 5 工厂建造限制，且新增槽位为万能槽位。
- 内置简体中文、英文、俄文三语槽位本地化。

涉及文件：
- `common/units/equipment/tank_chassis.txt`
- `interface/tank_designer_view_override.gui`
- `localisation/{simp_chinese,english,russian}/my_custom_tank_slots_l_*.yml`

## 冲突排查与自行适配

如果游戏中看到新增槽位但全部上锁无法选择，说明其他 Mod 覆盖了同名的 `tank_chassis.txt`。可按以下三种方式处理：

1. **调整加载顺序**：在 Paradox 启动器播放集中将本 Mod 拖到冲突 Mod 之后，先尝试是否能正常游玩。
2. **用 AI 自动生成本地兼容补丁（推荐）**：用 Claude Code / Cursor / Codex 等 AI 工具打开本目录，直接让它阅读同目录下的 [AI_ADAPT_GUIDE.md](AI_ADAPT_GUIDE.md) 并为目标 Mod 生成独立本地补丁。
3. **手动 Diff 合并**：
   1. 将本目录的 `tank_chassis.txt` 临时改名备份（例如去掉 `.txt` 后缀，避免被游戏加载）。
   2. 将目标 Mod（或新版原版游戏）的 `tank_chassis.txt` 复制过来。
   3. 用 Diff 工具比对备份文件与新文件，将新增槽位、10 倍 `module_count_limit` 与陆地巡洋舰改动合并进新文件。
   4. 删除临时备份，带 `-debug` 启动游戏并检查 `logs/error.log` 确认无新增报错。

## 核心规则与调试

- **同名覆盖装备文件，`_override` 覆盖界面文件**：
  - `common/units/equipment/tank_chassis.txt` 必须与原版同名做整文件覆盖，**不要**加 `_override` 后缀，否则 HOI4 会合并定义并报 `module_count_limit` 重复错误。
  - `interface/tank_designer_view_override.gui` 必须使用 `_override` 后缀，且只保留被修改的单个顶层 `containerWindowType`（不要复制原版其余未修改的顶层窗口）。
- **热重载**：游戏内控制台输入 [`updateequipments`](https://hoi4.paradoxwikis.com/Troubleshooting) 可不重启直接重载装备定义。

## 致谢

参考了 [@W123](https://steamcommunity.com/profiles/76561198981406887/myworkshopfiles/) 的 [解锁坦克设计栏](https://steamcommunity.com/sharedfiles/filedetails/?id=3162367304)。

---

# English

[Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3573741950) · [GitHub](https://github.com/starmoor/starmoor-hoi4-mods)

Local reference and adaptation manual for players troubleshooting conflicts or adapting this mod to overhaul mods (RT56, Kaiserreich, UTTNH, etc.). Supported game version: `1.20.*`.

## What This Mod Changes

- Adds 8 extra special module slots to the tank designer *without altering existing slots*, keeping a single main gun layout.
- Increases module count limits to 10× vanilla.
- Removes the 5-factory production limit on the "Land Cruiser" special project and makes its newly added slots universal.
- Includes Simplified Chinese, English, and Russian slot localisations.

Modified & added files:
- `common/units/equipment/tank_chassis.txt`
- `interface/tank_designer_view_override.gui`
- `localisation/{simp_chinese,english,russian}/my_custom_tank_slots_l_*.yml`

## Conflict Resolution & Adaptation

If extra slots appear in the designer but are locked, another mod is overriding `tank_chassis.txt`. Three ways to resolve it:

1. **Adjust load order**: Move this mod lower than the conflicting mod in your Paradox Launcher playset.
2. **Generate a local patch with AI (recommended)**: Open this folder in Claude Code / Cursor / Codex and ask it to follow [AI_ADAPT_GUIDE.md](AI_ADAPT_GUIDE.md) for your target mod.
3. **Manual diff merge**:
   1. Temporarily rename `tank_chassis.txt` in this folder (e.g., drop `.txt` so HOI4 ignores it).
   2. Copy the target mod's (or updated vanilla) `tank_chassis.txt` into `common/units/equipment/`.
   3. Diff the backup against the new file and port over the added `module_slots`, 10× `module_count_limit` entries, and Land Cruiser changes.
   4. Delete the temporary backup, launch with `-debug`, and inspect `logs/error.log` for zero new errors.

## Core Rules & Debugging

- **Same-name override for equipment, `_override` suffix for GUI**:
  - `common/units/equipment/tank_chassis.txt` must keep the exact vanilla filename. Never add `_override`, or HOI4 will merge definitions and throw duplicate `module_count_limit` errors.
  - `interface/tank_designer_view_override.gui` must use `_override` and keep only the modified top-level `containerWindowType` (do not copy unmodified sibling windows).
- **Hot reload**: Run [`updateequipments`](https://hoi4.paradoxwikis.com/Troubleshooting) in the in-game console to reload equipment definitions without restarting.

## Credits

Inspired by [@W123](https://steamcommunity.com/profiles/76561198981406887/myworkshopfiles/)'s [解锁坦克设计栏](https://steamcommunity.com/sharedfiles/filedetails/?id=3162367304).
