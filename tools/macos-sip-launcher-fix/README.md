# macOS SIP 关闭时 Paradox 启动器修复工具

[English](#english) · [下载预编译版 (v1.0.0)](https://github.com/starmoor/starmoor-hoi4-mods/releases/tag/macos-sip-launcher-fix-v1.0.0) · [返回合集主页](../../README.md)

在 Apple Silicon Mac 上关闭 SIP 后，从 Steam 启动《钢铁雄心 IV》或其他 Paradox 游戏时，Paradox 启动器卡在后台没有窗口？本工具提供一个极简的通用二进制包装器，无需重新开启 SIP、无需安装任何编译环境，直接下载 Release 即可解决，且不受 Steam、游戏或启动器后续更新影响。

默认安装到 Paradox 启动器所在目录 `~/Library/Application Support/Paradox Interactive/steam-clean-env`，便于统一管理，卸载或清理启动器时不会遗留孤儿文件。

## 使用方法

### 1. 下载并安装 `steam-clean-env`

- **终端一键安装（推荐）**：直接运行文末 [下载并安装](#下载并安装--download--install) 中的命令，会自动从 GitHub Release 下载 `arm64 + x86_64` 通用二进制并解压到 `~/Library/Application Support/Paradox Interactive/steam-clean-env`，同时打印出需要粘贴到 Steam 的完整启动选项。
- **浏览器手动下载**：点击下载 [steam-clean-env-macos-universal.tar.gz](https://github.com/starmoor/starmoor-hoi4-mods/releases/download/macos-sip-launcher-fix-v1.0.0/steam-clean-env-macos-universal.tar.gz)，解压后将 `steam-clean-env` 移到 `~/Library/Application Support/Paradox Interactive/`（或任意固定目录）。若浏览器下载触发 macOS 隔离拦截，按文末命令执行 `xattr -d com.apple.quarantine` 解除即可。

### 2. 配置 Steam 启动选项

1. 打开 **Steam**，进入 **库 (Library)**。
2. 右键点击 **Hearts of Iron IV**（或任意其他 Paradox 游戏）→ **属性 (Properties)** → **通用 (General)**。
3. 在底部的 **启动选项 (Launch Options)** 输入框中填入（直接粘贴第一步终端输出的那一行）：
   ```text
   "/Users/<你的用户名>/Library/Application Support/Paradox Interactive/steam-clean-env" %command%
   ```
   > 必须填写 `/Users/...` 绝对路径并用双引号包裹（路径含空格，且 Steam 启动选项不会展开 `~/`）。
4. 关闭属性窗口，若此前有卡死在后台的旧进程，先结束 `Paradox Launcher`（或执行 `pkill -f "Paradox Launcher"`），再从 Steam 点击 **开始游戏** 即可正常弹出启动器。

> 如有多个 Paradox 游戏（Stellaris、EU4、CK3、Vic3 等），每个游戏填入同一行启动选项即可，无需重复下载。

如需从源码自行编译、自检或卸载，见文末 [从源码自行编译](#从源码自行编译--build-from-source) 与 [自检与卸载](#自检与卸载--verify--uninstall)。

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
  不需要。Steam 启动选项与本地 `steam-clean-env` 文件均不会被更新覆盖。
- **如何彻底卸载？**  
  **先在 Steam 中清空该游戏的启动选项**（否则删除二进制后启动游戏会报错），再运行文末 [自检与卸载](#自检与卸载--verify--uninstall) 中的 `uninstall.sh` 或删除命令即可。

---

# English

Paradox Launcher hanging in the background with no window when launching *Hearts of Iron IV* (or other Paradox games) from Steam on Apple Silicon macOS with SIP disabled? This tiny universal binary wrapper fixes it without re-enabling SIP or installing any compiler—just download the prebuilt Release and set one Steam Launch Option. It survives Steam, game, and launcher updates.

By default it installs alongside Paradox Launcher under `~/Library/Application Support/Paradox Interactive/steam-clean-env`, keeping everything in one place so it never becomes a forgotten leftover file.

## Usage

### 1. Download & Install `steam-clean-env`

- **Terminal one-liner (Recommended)**: Run the command in [Download & Install](#下载并安装--download--install) below. It downloads the `arm64 + x86_64` universal binary from GitHub Releases into `~/Library/Application Support/Paradox Interactive/steam-clean-env` and prints the exact Launch Option line to copy.
- **Manual browser download**: Download [steam-clean-env-macos-universal.tar.gz](https://github.com/starmoor/starmoor-hoi4-mods/releases/download/macos-sip-launcher-fix-v1.0.0/steam-clean-env-macos-universal.tar.gz), extract `steam-clean-env`, and move it into `~/Library/Application Support/Paradox Interactive/` (or any permanent folder). If Gatekeeper blocks a browser-downloaded binary, run `xattr -d com.apple.quarantine` as shown below.

### 2. Configure Steam Launch Options

1. Open **Steam** and go to your **Library**.
2. Right-click **Hearts of Iron IV** (or any other Paradox game) → **Properties** → **General**.
3. Paste the following into **Launch Options** (or copy the exact line printed in Step 1):
   ```text
   "/Users/<your-username>/Library/Application Support/Paradox Interactive/steam-clean-env" %command%
   ```
   > Keep the double quotes and full `/Users/...` path (the path contains spaces, and Steam does not expand `~/`).
4. Close Properties. If an older hung `Paradox Launcher` process is still running, quit it first (`pkill -f "Paradox Launcher"`), then click **Play** in Steam.

> For other Paradox games (Stellaris, EU4, CK3, Vic3, etc.), reuse the exact same Launch Option line—no need to download again.

See [Build from Source](#从源码自行编译--build-from-source) and [Verify & Uninstall](#自检与卸载--verify--uninstall) below if you prefer building locally, self-testing, or uninstalling.

## Root Cause

1. Steam launches games with `DYLD_INSERT_LIBRARIES` and `STEAM_DYLD_INSERT_LIBRARIES` set (`steamloader.dylib` and `gameoverlayrenderer.dylib`).
2. With SIP enabled, macOS strips `DYLD_*` variables when executing system `arm64e` binaries such as `/bin/sh`. With SIP disabled, it does not.
3. Paradox Launcher (native `arm64`) spawns `/bin/sh` to run `ioreg` for `machineId` during startup. Because `steamloader.dylib` has no `arm64e` slice, `dyld` aborts `/bin/sh` with `SIGABRT`, leaving the launcher stuck in the background.
4. System `/usr/bin/env` is also `arm64e`, so putting `/usr/bin/env -u ... %command%` in Steam Launch Options crashes for the same reason.

`steam-clean-env` is a non-`arm64e` universal binary (`arm64` + `x86_64`). It loads Steam's injected dylibs cleanly, unsets both `DYLD_*` variables, and `execvp`s the real command.

## FAQ

- **Does this break Workshop mods, cloud saves, or achievements?**  
  No. Unsetting `DYLD_INSERT_LIBRARIES` only disables the Steam In-Game Overlay (Shift+Tab). Steam API, Workshop mods, achievements, and cloud saves continue to work normally.
- **Will Steam, game, or launcher updates break this fix?**  
  No. Both Steam Launch Options and the local `steam-clean-env` binary persist across updates.
- **How do I uninstall cleanly?**  
  **Clear the Steam Launch Options first** (otherwise Steam will fail to find the deleted binary), then run `uninstall.sh` or the removal command in [Verify & Uninstall](#自检与卸载--verify--uninstall) below.

---

## 下载并安装 / Download & Install

```bash
# Download prebuilt universal binary (no Xcode / clang required)
TARGET_DIR="$HOME/Library/Application Support/Paradox Interactive"
mkdir -p "$TARGET_DIR" && \
curl -fsSL https://github.com/starmoor/starmoor-hoi4-mods/releases/download/macos-sip-launcher-fix-v1.0.0/steam-clean-env-macos-universal.tar.gz \
  | tar -xz -C "$TARGET_DIR" && \
echo "Launch Option: \"$TARGET_DIR/steam-clean-env\" %command%"

# Only needed if downloaded via a web browser and blocked by macOS Gatekeeper:
xattr -d com.apple.quarantine "$HOME/Library/Application Support/Paradox Interactive/steam-clean-env"
```

## 从源码自行编译 / Build from Source

```bash
# Builds locally with clang if available, or falls back to downloading the prebuilt Release.
# Override target directory with INSTALL_DIR="/custom/path".
bash tools/macos-sip-launcher-fix/install.sh
```

## 自检与卸载 / Verify & Uninstall

```bash
# Self-test: verify steam-clean-env strips Steam's DYLD_INSERT_LIBRARIES before running /bin/sh
DYLD_INSERT_LIBRARIES="$HOME/Library/Application Support/Steam/Steam.AppBundle/Steam/Contents/MacOS/steamloader.dylib" \
"$HOME/Library/Application Support/Paradox Interactive/steam-clean-env" /bin/sh -c 'echo "OK: DYLD=$DYLD_INSERT_LIBRARIES"'

# Uninstall (from a local clone; also checks if Steam Launch Options still reference steam-clean-env)
bash tools/macos-sip-launcher-fix/uninstall.sh

# Or uninstall manually (remember to clear Steam Launch Options first)
rm -f "$HOME/Library/Application Support/Paradox Interactive/steam-clean-env"
```
