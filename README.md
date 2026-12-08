# Starmoor HOI4 Mods

[English](#english)

《钢铁雄心 IV》独立 Mod 与实用工具合集。仓库内每个 Mod 子目录可按需单独启用或自由组合，同时提供 Steam 创意工坊订阅与 GitHub Release 手动安装包；`tools/` 目录收录配套辅助工具。

## Mod 列表

| Mod | 目录 | 简介 | 适配版本 | 下载 |
| --- | --- | --- | --- | --- |
| **Unlock ship slots** | [`unlock-ship-slots/`](unlock-ship-slots/) | 舰船设计器下层扩展至 14 槽、上层扩展至 17 槽，新增万能槽位，雷达/装甲等部件数量上限 ×10 | `1.20.*` | [Steam](https://steamcommunity.com/sharedfiles/filedetails/?id=3574521037) · [ZIP](https://github.com/starmoor/starmoor-hoi4-mods/releases/latest/download/unlock-ship-slots.zip) |
| **Unlock plane slots** | [`unlock-plane-slots/`](unlock-plane-slots/) | 飞机设计器大幅扩展副武器与特殊功能万能槽位，支持战术/战略轰炸武器，部件数量上限 ×10 | `1.20.*` | [Steam](https://steamcommunity.com/sharedfiles/filedetails/?id=3575118519) · [ZIP](https://github.com/starmoor/starmoor-hoi4-mods/releases/latest/download/unlock-plane-slots.zip) |
| **Unlock tank slots** | [`unlock-tank-slots/`](unlock-tank-slots/) | 坦克设计器新增 8 个槽位、保持单主炮设计，部件数量上限 ×10；取消陆地巡洋舰 5 工厂限制并新增万能槽位 | `1.20.*` | [Steam](https://steamcommunity.com/sharedfiles/filedetails/?id=3573741950) · [ZIP](https://github.com/starmoor/starmoor-hoi4-mods/releases/latest/download/unlock-tank-slots.zip) |

各 Mod 的详细说明、本地化支持与冲突排查指南见对应子目录的 `README.md`。

## 实用工具

| 工具 | 目录 | 简介 | 下载 |
| --- | --- | --- | --- |
| **macOS SIP 启动器修复** | [`tools/macos-sip-launcher-fix/`](tools/macos-sip-launcher-fix/) | 解决 Apple Silicon Mac 关闭 SIP 后 Steam 启动 Paradox 启动器卡死无窗口的问题 | [tar.gz](https://github.com/starmoor/starmoor-hoi4-mods/releases/download/macos-sip-launcher-fix-v1.0.0/steam-clean-env-macos-universal.tar.gz) |

## 实用工具

| 工具 | 目录 | 简介 | 适用平台 |
| --- | --- | --- | --- |
| **macOS SIP 启动器修复** | [`tools/macos-sip-launcher-fix/`](tools/macos-sip-launcher-fix/) | 解决关闭 SIP 后 Steam 注入 `steamloader.dylib` 导致 Paradox 启动器卡死无窗口的问题 | macOS (Apple Silicon) |

## 安装方式

### Steam 创意工坊
直接点击表格中的创意工坊链接订阅，后续更新会自动同步。

### GitHub Release 手动安装
1. 前往本仓库 [Releases](../../releases) 页面，下载对应 Mod 的 `.zip` 压缩包。
2. 将压缩包直接解压到 HOI4 本地 Mod 目录，路径见文末 [Mod 目录路径](#mod-目录路径--mod-directory-paths)；解压后目录中应同时出现 `<mod名>/` 文件夹与 `<mod名>.mod` 文件。
3. 打开 Paradox 启动器，在播放集中勾选启用即可。

## 常见问题

- **与其他大型 Mod 冲突怎么办？**  
  先尝试在启动器播放集中将本 Mod 放到更靠后的加载顺序；若仍冲突，可直接把对应 Mod 目录下的 `AI_ADAPT_GUIDE.md` 交给 AI 编程工具生成独立兼容补丁，或参考子目录 `README.md` 手动合并。
- **为什么源码里的 `descriptor.mod` 带 `[DEV]`？**  
  用于本地开发时与 Steam 创意工坊订阅版区分，避免被启动器去重。Steam 创意工坊与 GitHub Release 发布包都会自动移除 `[DEV]`。

---

# English

A collection of standalone *Hearts of Iron IV* mods and utility tools. Each mod subdirectory can be enabled individually or combined freely (distributed via Steam Workshop and GitHub Releases), and `tools/` provides companion utilities.

## Mods

| Mod | Directory | Summary | Game Version | Download |
| --- | --- | --- | --- | --- |
| **Unlock ship slots** | [`unlock-ship-slots/`](unlock-ship-slots/) | Expands ship designer to 14 bottom and 17 top slots with universal module options; 10× module count limits | `1.20.*` | [Steam](https://steamcommunity.com/sharedfiles/filedetails/?id=3574521037) · [ZIP](https://github.com/starmoor/starmoor-hoi4-mods/releases/latest/download/unlock-ship-slots.zip) |
| **Unlock plane slots** | [`unlock-plane-slots/`](unlock-plane-slots/) | Expands plane designer auxiliary weapon and special slots with universal options including tactical/strategic bombs; 10× module count limits | `1.20.*` | [Steam](https://steamcommunity.com/sharedfiles/filedetails/?id=3575118519) · [ZIP](https://github.com/starmoor/starmoor-hoi4-mods/releases/latest/download/unlock-plane-slots.zip) |
| **Unlock tank slots** | [`unlock-tank-slots/`](unlock-tank-slots/) | Adds 8 extra tank designer slots while keeping a single main gun, 10× module count limits; removes Land Cruiser 5-factory limit and adds universal slots | `1.20.*` | [Steam](https://steamcommunity.com/sharedfiles/filedetails/?id=3573741950) · [ZIP](https://github.com/starmoor/starmoor-hoi4-mods/releases/latest/download/unlock-tank-slots.zip) |

See each mod's subdirectory `README.md` for full details, localisation coverage, and conflict notes.

## Tools

| Tool | Directory | Summary | Download |
| --- | --- | --- | --- |
| **macOS SIP Launcher Fix** | [`tools/macos-sip-launcher-fix/`](tools/macos-sip-launcher-fix/) | Fixes Paradox Launcher hanging without a window when launching from Steam on Apple Silicon macOS with SIP disabled | [tar.gz](https://github.com/starmoor/starmoor-hoi4-mods/releases/download/macos-sip-launcher-fix-v1.0.0/steam-clean-env-macos-universal.tar.gz) |

## Tools

| Tool | Directory | Summary | Platform |
| --- | --- | --- | --- |
| **macOS SIP Launcher Fix** | [`tools/macos-sip-launcher-fix/`](tools/macos-sip-launcher-fix/) | Fixes Paradox Launcher hanging with no window when SIP is disabled on Apple Silicon due to Steam's `steamloader.dylib` injection | macOS (Apple Silicon) |

## Installation

### Steam Workshop
Subscribe via the Workshop links in the table above for automatic updates.

### Manual Install from GitHub Releases
1. Download the `.zip` archive for the mod you want from [Releases](../../releases).
2. Extract it directly into your local HOI4 `mod` folder, see [Mod Directory Paths](#mod-目录路径--mod-directory-paths) below. Both `<mod-name>/` and `<mod-name>.mod` should sit side by side in `mod/`.
3. Enable the mod in your Paradox Launcher playset.

## FAQ

- **How do I handle conflicts with overhaul mods?**  
  Try placing the mod lower in your launcher load order first. If conflicts persist, pass the `AI_ADAPT_GUIDE.md` inside that mod's folder to an AI coding agent to generate a standalone local patch, or check the subdirectory `README.md` for manual merge notes.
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
