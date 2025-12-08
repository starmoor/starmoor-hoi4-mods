# macOS SIP 关闭时 Paradox 启动器修复工具

[English](#english) · [下载预编译版 (v1.0.0)](https://github.com/starmoor/starmoor-hoi4-mods/releases/tag/macos-sip-launcher-fix-v1.0.0) · [返回合集主页](../../README.md)

在 Apple Silicon Mac 上关闭 SIP 后，从 Steam 启动《钢铁雄心 IV》或其他 Paradox 游戏时，Paradox 启动器卡在后台没有窗口？本工具是一个 **50 KB 绿色单文件**（无安装、无卸载脚本、无后台残留），直接放进游戏目录、配一行 Steam 启动选项即可解决，且不受 Steam、游戏或启动器后续更新影响。

## 使用方法

### 1. 下载并放到任意固定目录

1. 下载 [steam-clean-env-macos-universal.tar.gz](https://github.com/starmoor/starmoor-hoi4-mods/releases/download/macos-sip-launcher-fix-v1.0.0/steam-clean-env-macos-universal.tar.gz) 并解压出 `steam-clean-env`（双击压缩包即可解压，无需编译环境）。
2. 将 `steam-clean-env` 放到**任意你方便管理的固定目录**即可（不强制要求特定位置）。推荐直接放进游戏目录（Steam 右键游戏 → **管理** → **浏览本地文件**），卸载游戏时更容易一并清理。
   > 若通过浏览器下载且首次启动被 macOS 安全提示拦截，按文末命令执行一次 `xattr -d com.apple.quarantine` 即可（也可直接在终端用文末 `curl | tar` 命令下载，不会触发隔离）。

### 2. 配置 Steam 启动选项

1. 在访达中右键你存放的 `steam-clean-env`，**按住 `Option (⌥)` 键**，点击 **将“steam-clean-env”拷贝为路径名称**。
2. 回到 Steam，右键游戏 → **属性 (Properties)** → **通用 (General)** → **启动选项 (Launch Options)**，用双引号包裹刚才复制的路径，后面空一格加上 `%command%`（以下以默认 HOI4 游戏目录为例，按你实际存放路径替换即可）：
   ```text
   "/Users/<你的用户名>/Library/Application Support/Steam/steamapps/common/Hearts of Iron IV/steam-clean-env" %command%
   ```
   > Steam 不支持相对路径，也不会展开 `~/`，请务必使用带双引号的完整路径。
3. 关闭属性窗口，若此前有卡死在后台的旧进程先结束 `Paradox Launcher`，再点击 **开始游戏** 即可正常弹出启动器。

> **不需要时如何清理？** 清空 Steam 启动选项，直接删掉你存放的 `steam-clean-env` 文件即可，不会在系统其他位置留残留。

## 为什么会这样

1. Steam 启动游戏时会注入 `DYLD_INSERT_LIBRARIES` 和 `STEAM_DYLD_INSERT_LIBRARIES`（指向 `steamloader.dylib` 与 `gameoverlayrenderer.dylib`）。
2. 开启 SIP 时，macOS 在执行系统 `arm64e` 二进制（如 `/bin/sh`）时会自动剥离 `DYLD_*`；关闭 SIP 后不会剥离。
3. Paradox 启动器（原生 `arm64`）初始化时会通过 `/bin/sh` 调用 `ioreg` 获取 `machineId`。由于 `steamloader.dylib` 缺少 `arm64e` 切片，`dyld` 会直接以 `SIGABRT` 杀掉 `/bin/sh`，导致启动器初始化卡死。
4. 系统自带的 `/usr/bin/env` 同样是 `arm64e`，直接在 Steam 启动选项里写 `/usr/bin/env -u ... %command%` 也会以同样原因崩溃。

`steam-clean-env` 是一个非 `arm64e` 的通用二进制（`arm64` + `x86_64`），先正常承接 Steam 注入环境，再清除上述两个环境变量并 `execvp` 原启动命令。

## 常见问题

- **会影响创意工坊、云存档或成就吗？**  
  不会。清除 `DYLD_INSERT_LIBRARIES` 仅禁用该游戏的 Steam 游戏内覆盖层（Shift+Tab），Steam API、创意工坊 Mod、成就与云存档均正常工作。
- **游戏、Steam 或启动器更新后需要重新配置吗？**  
  不需要。Steam 启动选项与游戏目录里的 `steam-clean-env` 均不会被更新覆盖。
- **其他 Paradox 游戏能用吗？**  
  可以（Stellaris、EU4、CK3、Vic3 等均可），直接把 `steam-clean-env` 放进对应游戏目录或直接指向同一份文件的路径即可。

---

# English

Paradox Launcher hanging in the background with no window when launching *Hearts of Iron IV* (or other Paradox games) from Steam on Apple Silicon macOS with SIP disabled? This is a **50 KB portable single binary**—no installer, no uninstaller, no hidden files. Drop it into the game folder, set one Steam Launch Option, and it survives Steam, game, and launcher updates.

## Usage

### 1. Download & Place in Any Permanent Folder

1. Download [steam-clean-env-macos-universal.tar.gz](https://github.com/starmoor/starmoor-hoi4-mods/releases/download/macos-sip-launcher-fix-v1.0.0/steam-clean-env-macos-universal.tar.gz) and extract `steam-clean-env` (double-click in Finder; no compiler needed).
2. Place `steam-clean-env` in **any permanent folder you prefer** (the exact directory does not matter). Placing it inside the game folder (Steam → right-click game → **Manage** → **Browse local files**) is recommended simply because it is easy to find and remove alongside the game.
   > If downloaded via a browser and blocked by macOS Gatekeeper on first run, clear the quarantine flag once using the `xattr` command below (or download with the `curl | tar` one-liner below to avoid quarantine).

### 2. Configure Steam Launch Options

1. In Finder, right-click `steam-clean-env` wherever you placed it, hold **`Option (⌥)`**, and click **Copy "steam-clean-env" as Pathname**.
2. In Steam, right-click the game → **Properties** → **General** → **Launch Options**, wrap the copied path in double quotes, and append `%command%` (example below uses the default HOI4 folder; replace with your actual path):
   ```text
   "/Users/<your-username>/Library/Application Support/Steam/steamapps/common/Hearts of Iron IV/steam-clean-env" %command%
   ```
   > Steam does not resolve relative paths or `~/`—always use the quoted full path.
3. Close Properties. If an older hung `Paradox Launcher` process is still running, quit it first, then click **Play**.

> **To remove later:** Clear the Steam Launch Options and delete `steam-clean-env` from wherever you placed it.

## Root Cause

1. Steam launches games with `DYLD_INSERT_LIBRARIES` and `STEAM_DYLD_INSERT_LIBRARIES` set (`steamloader.dylib` and `gameoverlayrenderer.dylib`).
2. With SIP enabled, macOS strips `DYLD_*` variables when executing system `arm64e` binaries such as `/bin/sh`. With SIP disabled, it does not.
3. Paradox Launcher (native `arm64`) spawns `/bin/sh` to run `ioreg` for `machineId` during startup. Because `steamloader.dylib` has no `arm64e` slice, `dyld` aborts `/bin/sh` with `SIGABRT`, leaving the launcher stuck in the background.
4. System `/usr/bin/env` is also `arm64e`, so putting `/usr/bin/env -u ... %command%` in Steam Launch Options crashes for the same reason.

`steam-clean-env` is a non-`arm64e` universal binary (`arm64` + `x86_64`). It loads Steam's injected dylibs cleanly, unsets both `DYLD_*` variables, and `execvp`s the real command.

## FAQ

- **Does this break Workshop mods, cloud saves, or achievements?**  
  No. Unsetting `DYLD_INSERT_LIBRARIES` only disables the Steam In-Game Overlay (Shift+Tab). Steam API, Workshop mods, achievements, and cloud saves work normally.
- **Will Steam, game, or launcher updates break this fix?**  
  No. Both Steam Launch Options and `steam-clean-env` persist across updates.
- **Does it work for other Paradox games?**  
  Yes (Stellaris, EU4, CK3, Vic3, etc.)—either drop `steam-clean-env` into that game's folder or point its Launch Options to the same binary.

---

## 终端快捷命令 / Terminal Shortcuts

```bash
# Optional: download directly into the HOI4 folder via curl (avoids browser Gatekeeper quarantine)
GAME_DIR="$HOME/Library/Application Support/Steam/steamapps/common/Hearts of Iron IV"
curl -fsSL https://github.com/starmoor/starmoor-hoi4-mods/releases/download/macos-sip-launcher-fix-v1.0.0/steam-clean-env-macos-universal.tar.gz \
  | tar -xz -C "$GAME_DIR" && \
echo "Launch Option: \"$GAME_DIR/steam-clean-env\" %command%"

# Only needed if downloaded via browser and blocked by macOS Gatekeeper:
xattr -d com.apple.quarantine "$HOME/Library/Application Support/Steam/steamapps/common/Hearts of Iron IV/steam-clean-env"
```

## 从源码自行编译 / Build from Source

```bash
# Requires Xcode Command Line Tools (xcode-select --install)
clang -O2 -Wall -Wextra -arch arm64 -arch x86_64 \
  tools/macos-sip-launcher-fix/steam-clean-env.c \
  -o steam-clean-env
```
