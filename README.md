# HOI4 Unlock Designer Slots

[English](#english)

觉得《钢铁雄心 IV》原版海军、空军、陆军装备设计器的槽位不够用，又不想破坏原版槽位结构或让 AI 造出离谱装备？

本仓库包含 3 个独立的《钢铁雄心 IV》装备设计器槽位扩展 Mod，可按需单独启用或组合使用。所有新增槽位均为独立扩展，不改动原版已有槽位；AI 仍按原版预设模板生产装备，不会滥用新增槽位。

## 包含的 Mod

| Mod | 目录 | 核心改动 | Steam 创意工坊 |
| --- | --- | --- | --- |
| **Unlock ship slots** | [`unlock-ship-slots/`](unlock-ship-slots/) | 舰船设计器下层扩展至 14 槽、上层扩展至 17 槽，新增万能槽位（含火炮、防空、火控、雷达、引擎、装甲、反潜、水雷、鱼雷等）；取消舰船建造船坞上限 | [Workshop #3574521037](https://steamcommunity.com/sharedfiles/filedetails/?id=3574521037) |
| **Unlock plane slots** | [`unlock-plane-slots/`](unlock-plane-slots/) | 飞机设计器大幅扩展副武器与特殊功能槽位，新增万能槽位（含各类武器、战术/战略轰炸武器、引擎、油箱、电子与防护模块等）；部件数量上限 ×10 | [Workshop #3575118519](https://steamcommunity.com/sharedfiles/filedetails/?id=3575118519) |
| **Unlock tank slots** | [`unlock-tank-slots/`](unlock-tank-slots/) | 坦克设计器新增 8 个槽位（保持单主炮设计，可选项继承原版），部件数量上限 ×10；取消陆地巡洋舰 5 工厂限制并为其新增万能槽位 | [Workshop #3573741950](https://steamcommunity.com/sharedfiles/filedetails/?id=3573741950) |

- **当前适配版本**：HOI4 `1.20.*`
- **语言支持**：简体中文 / English / Русский（完整覆盖新增槽位名称）

## 安装方式

### 方式一：Steam 创意工坊（推荐）
直接点击上方表格中的创意工坊链接订阅即可，更新会自动同步。

### 方式二：GitHub Release 手动安装
1. 前往本仓库 [Releases](../../releases) 页面，下载对应 Mod 的 `.zip` 压缩包（如 `unlock-ship-slots-v1.20.zip`）。
2. 将压缩包直接解压到 HOI4 本地 Mod 目录（路径见文末 [Mod 目录路径](#mod-目录路径--mod-directory-paths)），解压后目录中应同时出现 `<mod名>/` 文件夹与 `<mod名>.mod` 文件。
3. 打开 Paradox 启动器，在播放集中勾选启用即可。

## 常见问题

- **设计器里能看到新槽位但处于锁定状态？**  
  通常是因为与其他修改了相同装备文件（`ship_hull_*.txt` / `plane_airframes.txt` / `tank_chassis.txt`）的大型 Mod 发生冲突。可以尝试在启动器中调整加载顺序，或参考对应子目录 `README.md` 中的开发说明自行合并。
- **AI 会使用新增槽位吗？**  
  不会。AI 仅使用预设模板，可通过控制台 `tag` 切换国家验证。
- **为什么每个子目录里 `descriptor.mod` 带 `[DEV]`？**  
  用于本地开发时与 Steam 创意工坊订阅版区分，避免被启动器去重。Steam 创意工坊与 GitHub Release 发布包都会自动移除 `[DEV]`。

---

# English

Want more module slots in *Hearts of Iron IV*'s ship, plane, and tank designers without breaking vanilla slot layouts or letting the AI build absurd templates?

This repository hosts three standalone HOI4 designer slot expansion mods. Use any of them individually or together. All added slots leave vanilla slots intact, and the AI continues using its scripted templates without abusing extra slots.

## Included Mods

| Mod | Directory | Highlights | Steam Workshop |
| --- | --- | --- | --- |
| **Unlock ship slots** | [`unlock-ship-slots/`](unlock-ship-slots/) | Expands ship designer to 14 bottom slots and 17 top slots with universal module options (batteries, AA, fire control, radar, engines, armor, depth charges, mines, torpedoes, etc.); removes dockyard assignment cap | [Workshop #3574521037](https://steamcommunity.com/sharedfiles/filedetails/?id=3574521037) |
| **Unlock plane slots** | [`unlock-plane-slots/`](unlock-plane-slots/) | Expands plane designer auxiliary weapon and special slots with universal options (weapons including tactical/strategic bombs, engines, fuel tanks, electronics, defense modules, etc.); 10× module count limits | [Workshop #3575118519](https://steamcommunity.com/sharedfiles/filedetails/?id=3575118519) |
| **Unlock tank slots** | [`unlock-tank-slots/`](unlock-tank-slots/) | Adds 8 extra tank designer slots (preserving single main armament design) with 10× module count limits; removes the 5-factory limit on Land Cruisers and adds universal slots for them | [Workshop #3573741950](https://steamcommunity.com/sharedfiles/filedetails/?id=3573741950) |

- **Supported Game Version**: HOI4 `1.20.*`
- **Localisation**: English / Simplified Chinese / Russian (all custom slots localised)

## Installation

### Option 1: Steam Workshop (Recommended)
Subscribe via the Workshop links in the table above for automatic updates.

### Option 2: Manual Install from GitHub Releases
1. Download the `.zip` archive for the mod(s) you want from [Releases](../../releases) (e.g. `unlock-ship-slots-v1.20.zip`).
2. Extract it directly into your local HOI4 `mod` folder (see [Mod Directory Paths](#mod-目录路径--mod-directory-paths) below). Both the `<mod-name>/` folder and `<mod-name>.mod` file should sit side by side in `mod/`.
3. Enable the mod in your Paradox Launcher playset.

## FAQ

- **New slots appear in the designer, but they are locked?**  
  Another mod is overriding the same equipment file (`ship_hull_*.txt`, `plane_airframes.txt`, or `tank_chassis.txt`). Try placing this mod lower in your load order, or check the mod's subdirectory `README.md` for manual conflict resolution notes.
- **Does the AI use the extra slots?**  
  No. The AI relies on scripted design templates (verifiable via the `tag` console command).
- **Why does `descriptor.mod` in source contain `[DEV]`?**  
  To avoid name collisions with Steam Workshop subscriptions during local development. Both Steam Workshop uploads and GitHub Release zips strip `[DEV]` automatically.

---

## Mod 目录路径 / Mod Directory Paths

| OS | Path |
| --- | --- |
| Windows | `%USERPROFILE%\Documents\Paradox Interactive\Hearts of Iron IV\mod\` |
| macOS | `~/Documents/Paradox Interactive/Hearts of Iron IV/mod/` |
| Linux | `~/.local/share/Paradox Interactive/Hearts of Iron IV/mod/` |

## 许可证 / License

[GNU General Public License v3.0](LICENSE)
