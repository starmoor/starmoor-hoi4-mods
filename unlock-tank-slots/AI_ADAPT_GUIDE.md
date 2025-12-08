# AI 兼容适配指南（Unlock tank slots）

[English](#english) · [返回 Mod 说明](README.md)

本指南面向使用 AI 编程工具（Claude Code、Cursor、Codex 等）的玩家，用于为 **UTTNH、RT56、KR** 等修改了坦克文件的其他大型 Mod 生成独立的本地兼容补丁。

## 玩家使用方式

1. 打开本 Mod 所在目录（Steam 订阅版通常位于 `steamapps/workshop/content/394360/3573741950/`）。
2. 在你的 AI 编程工具中打开该目录，直接发送：
   > 请阅读 `AI_ADAPT_GUIDE.md`，帮我为 `<目标 Mod 名称或目录路径>` 生成 `Unlock tank slots` 的本地兼容补丁。

---

## 给 AI 的执行规范

请严格按以下步骤执行，不要跳步，也不要直接修改玩家的 Steam 创意工坊原目录。

### 1. 定位输入目录

- **本 Mod 目录**：当前 `AI_ADAPT_GUIDE.md` 所在目录（从 `descriptor.mod` 读取准确的 `name`，去除 `[DEV]` 若存在）。
- **目标 Mod 目录**：使用用户提供的路径；若用户只给了名称（如 RT56 / KR / UTTNH），可在 `steamapps/workshop/content/394360/` 下搜索 `descriptor.mod` 中的 `name=` 字段定位。
- **HOI4 本地 Mod 目录**：
  - Windows：`%USERPROFILE%\Documents\Paradox Interactive\Hearts of Iron IV\mod\`
  - macOS：`~/Documents/Paradox Interactive/Hearts of Iron IV/mod/`
  - Linux：`~/.local/share/Paradox Interactive/Hearts of Iron IV/mod/`

### 2. 冲突扫描（只处理交集文件）

检查目标 Mod 是否包含以下文件：
- `common/units/equipment/tank_chassis.txt`
- `interface/tank_designer_view.gui`（或任何修改了 `tank_designer_view` 的 `.gui`）

规则：
- 目标 Mod **未修改**的文件不要复制到补丁中，直接由本 Mod 生效。
- 若目标 Mod 新增了原版没有的自定义坦克底盘文件，先列出文件名并询问用户是否一并扩展槽位。

### 3. 创建独立本地兼容补丁

在 HOI4 本地 `mod/` 目录下新建独立补丁目录（如 `unlock-tank-slots-<target>-patch/`）与同级 `unlock-tank-slots-<target>-patch.mod`：
- `descriptor.mod` 与外层 `.mod` 中必须声明 `dependencies`，值与双方 `descriptor.mod` 的 `name` **完全一致**：
  ```text
  dependencies={
      "<目标 Mod 的准确 name>"
      "Unlock tank slots"
  }
  ```
- 外层 `.mod` 设置 `path="mod/unlock-tank-slots-<target>-patch"`，`supported_version` 跟随当前游戏版本。

### 4. 合并规则与硬红线

1. **同名覆盖装备文件，禁止加 `_override`**：
   - `common/units/equipment/tank_chassis.txt` 必须与原版/目标 Mod 同名，否则 HOI4 会合并定义并报 `module_count_limit` 重复错误。
2. **以目标 Mod 为基底，只移植槽位与上限**：
   - 保留目标 Mod 的全部底盘时代、数值、科技解锁与默认模块。
   - 常规底盘对照本 Mod `tank_chassis.txt` 新增 8 个特殊模块槽位（`special_type_slot_*`），可选项复制该底盘原有特殊模块槽，**保持单主炮设计**（不要往新增槽位塞主炮）。
   - 陆地巡洋舰：移除 5 工厂建造限制（去掉限制字段而非硬写上限），并将其新增的 `lc_special_features_slot_*` 设为万能槽位。
   - 将目标 Mod 原有的 `module_count_limit` 数值按 **10 倍**放大，不要统一写死同一个数字。
   - 若目标 Mod 在 `common/units/equipment/modules/` 中新增了自定义坦克模块类别，先列出清单并询问用户是否并入新增槽位。
3. **GUI 仅在冲突时处理**：
   - 若目标 Mod 未修改坦克设计器 GUI，补丁中**不要**放入 `.gui` 文件。
   - 若目标 Mod 修改了，以目标 Mod 的 `tank_designer_view` 顶层窗口为基底移植本 Mod 的槽位锚点（`pos_custom_module_slot_window_9..16`）与 `blueprint_type_name` 位移，命名为 `interface/tank_designer_view_override.gui`，且**只保留单个顶层 `containerWindowType`**，禁止复制其余未修改的顶层窗口。
4. **严禁对数千行装备文件凭记忆全文重写**：
   - 请编写一次性 Python 脚本解析花括号块并做精准注入，或使用基于 diff 的精准编辑，防止截断与花括号错位。

### 5. 校验与交付

1. 对补丁内所有 `.txt` / `.gui` 运行花括号配对检查，确保 `{` 与 `}` 数量一致且无明显语法错误。
2. 确认补丁 `dependencies` 中的名称与双方 `descriptor.mod` 一致。
3. 交付时告知用户：
   - 在 Paradox 启动器播放集中启用「目标 Mod + Unlock tank slots + 本兼容补丁」。
   - 启动参数加上 `-debug` 进入游戏打开坦克设计器，检查 `logs/error.log` 是否无新增 `already exists` / `unknown module` 等报错。

---

# English

[Back to Mod README](README.md)

This guide is designed for players using AI coding agents (Claude Code, Cursor, Codex, etc.) to generate a standalone local compatibility patch between **Unlock tank slots** and overhaul mods such as **UTTNH, RT56, or Kaiserreich**.

## How to Use (For Players)

1. Open this mod's folder (Steam Workshop downloads are typically under `steamapps/workshop/content/394360/3573741950/`).
2. Open that folder in your AI coding tool and send:
   > Read `AI_ADAPT_GUIDE.md` and generate a local compatibility patch for `Unlock tank slots` with `<target mod name or folder path>`.

## Instructions for the AI Agent

Follow these steps strictly. Do not edit Steam Workshop folders in place.

### 1. Locate Inputs

- **This mod**: The directory containing this `AI_ADAPT_GUIDE.md` (read the exact `name` from `descriptor.mod`, stripping `[DEV]` if present).
- **Target mod**: Use the path provided by the user, or locate it under `steamapps/workshop/content/394360/` by matching `name=` in `descriptor.mod`.
- **Local HOI4 `mod/` directory**:
  - Windows: `%USERPROFILE%\Documents\Paradox Interactive\Hearts of Iron IV\mod\`
  - macOS: `~/Documents/Paradox Interactive/Hearts of Iron IV/mod/`
  - Linux: `~/.local/share/Paradox Interactive/Hearts of Iron IV/mod/`

### 2. Scan for Overlapping Files

Check which of these files exist in the target mod:
- `common/units/equipment/tank_chassis.txt`
- `interface/tank_designer_view.gui` (or any `.gui` redefining `tank_designer_view`)

Rules:
- Do **not** copy non-conflicting files into the patch; let this mod handle them directly.
- If the target mod adds custom chassis files not present in vanilla, list them and ask the user whether to expand slots in them as well.

### 3. Create a Standalone Local Patch Mod

Create a new folder in local `mod/` (e.g. `unlock-tank-slots-<target>-patch/`) and a matching outer `.mod` file:
- Declare `dependencies` in both `descriptor.mod` and the outer `.mod` using the exact `name` strings from both mods:
  ```text
  dependencies={
      "<Exact Target Mod Name>"
      "Unlock tank slots"
  }
  ```
- Set `path="mod/unlock-tank-slots-<target>-patch"` in the outer `.mod`.

### 4. Merge Rules & Hard Constraints

1. **Same-name override for equipment (never `_override`)**:
   - Keep the exact filename `common/units/equipment/tank_chassis.txt`. Adding `_override` causes HOI4 to merge definitions and fail with duplicate `module_count_limit` errors.
2. **Use the target mod as the base; port only slots and limits**:
   - Preserve all target mod chassis tiers, stats, tech unlocks, and default modules.
   - For standard chassis, add 8 extra special slots (`special_type_slot_*`) mirroring each chassis's existing special slot categories, **keeping a single main gun layout** (do not add main armaments to the extra slots).
   - For the Land Cruiser, remove the 5-factory production cap and make its added `lc_special_features_slot_*` slots universal.
   - Scale existing `module_count_limit` values by **10×** rather than hardcoding one value.
   - If the target mod defines custom tank module categories under `common/units/equipment/modules/`, list them and ask the user whether to include them in the added slots.
3. **Only touch GUI when it actually conflicts**:
   - Omit `.gui` files from the patch if the target mod does not modify the tank designer GUI.
   - If it does, base `interface/tank_designer_view_override.gui` on the target mod's `tank_designer_view`, port the slot anchors (`pos_custom_module_slot_window_9..16`) and `blueprint_type_name` offset, and keep **only that single top-level `containerWindowType`**.
4. **Never rewrite multi-thousand-line equipment files from memory**:
   - Use a small Python brace-aware script or targeted edits to avoid truncation or unbalanced braces.

### 5. Verify & Hand Off

1. Verify balanced `{` / `}` braces across all generated `.txt` and `.gui` files.
2. Confirm `dependencies` names match both mods' `descriptor.mod` files.
3. Instruct the user to enable the target mod + `Unlock tank slots` + the new patch in Paradox Launcher, launch with `-debug`, open the tank designer, and check `logs/error.log` for any new errors.
