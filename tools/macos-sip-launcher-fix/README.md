# macOS SIP 关闭时 Paradox 启动器修复工具

[English](#english) · [返回合集主页](../../README.md)

在 Apple Silicon Mac 上关闭 SIP 后，从 Steam 启动《钢铁雄心 IV》或其他 Paradox 游戏时，Paradox 启动器卡在后台没有窗口？本工具通过一个极简的通用二进制包装器，在不重新开启 SIP 的前提下彻底解决该问题，且不受 Steam、游戏或启动器后续更新影响。

## 为什么会这样

1. Steam 启动游戏时会注入 `DYLD_INSERT_LIBRARIES` 和 `STEAM_DYLD_INSERT_LIBRARIES`（指向 `steamloader.dylib` 与 `gameoverlayrenderer.dylib`）。
2. 开启 SIP 时，macOS 在执行系统 `arm64e` 二进制（如 `/bin/sh`）时会自动剥离 `DYLD_*`；关闭 SIP 后不会剥离。
3. Paradox 启动器（原生 `arm64`）初始化时会通过 `/bin/sh` 调用 `ioreg` 获取 `machineId`。由于 `steamloader.dylib` 缺少 `arm64e` 切片，`dyld` 会直接以 `SIGABRT` 杀掉 `/bin/sh`，导致启动器初始化卡死。
4. 系统自带的 `/usr/bin/env` 同样是 `arm64e`，直接在 Steam 启动选项里写 `/usr/bin/env -u ... %command%` 也会以同样原因崩溃。

本工具编译出一个非 `arm64e` 的通用二进制 `steam-clean-env`（`arm64` + `x86_64`），先正常承接 Steam 注入环境，再清除上述两个环境变量并 `execvp` 原启动命令。

## 使用说明

### 前置条件

- Apple Silicon Mac（M1/M2/M3/M4），且当前处于关闭 SIP 状态（可通过 `csrutil status` 确认）。
- 如果选择下载 GitHub Release 预编译版：**无需任何额外依赖**；如果选择源码编译，需要 Xcode Command Line Tools（`xcode-select --install`）。

### 第一步：安装 `steam-clean-env`

按文末 [安装命令](#安装命令--install) 任选其一安装到 `~/.local/bin/steam-clean-env`：
- **推荐（免编译）**：直接下载预编译通用二进制 [steam-clean-env-macos-universal.tar.gz](https://github.com/starmoor/starmoor-hoi4-mods/releases/download/macos-sip-launcher-fix-v1.0.0/steam-clean-env-macos-universal.tar.gz) 解压即可；若通过浏览器下载遇到 Gatekeeper 拦截，执行 `xattr -d com.apple.quarantine ~/.local/bin/steam-clean-env`。
- **源码编译**：克隆仓库后执行 `install.sh`（支持 `INSTALL_DIR` 自定义目录）或直接单命令拉取源码编译。

安装成功后，终端会输出类似下面的两行提示：

```text
Set this in Steam -> Game Properties -> General -> Launch Options:
  /Users/<你的用户名>/.local/bin/steam-clean-env %command%
```

### 第二步：配置 Steam 启动选项

1. 打开 **Steam**，进入 **库 (Library)**。
2. 右键点击 **Hearts of Iron IV**（或任意其他 Paradox 游戏）→ **属性 (Properties)** → **通用 (General)**。
3. 在底部的 **启动选项 (Launch Options)** 输入框中，粘贴第一步输出的完整命令（注意使用绝对路径 `/Users/...`，不要写成 `~/`，Steam 启动选项不会自动展开波浪号）。
4. 关闭属性窗口，直接点击 **开始游戏** 即可正常弹出 Paradox 启动器。

> 如果你有多个 Paradox 游戏（如 Stellaris、EU4、CK3、Vic3），只需为每个游戏填入同一行启动选项即可，无需重复安装。

### 第三步：验证与排查

- 若之前有卡死在后台的旧启动器进程，先在活动监视器中结束 `Paradox Launcher`，或终端执行 `pkill -f "Paradox Launcher"` 后再从 Steam 启动。
- 若仍无法打开，可查看文末 [自检与日志排查](#自检与日志排查--verify--troubleshoot) 确认环境变量是否已清空。

## 常见问题

- **会影响创意工坊、云存档或成就吗？**  
  不会。清除 `DYLD_INSERT_LIBRARIES` 仅禁用该游戏的 Steam 游戏内覆盖层（Shift+Tab），Steam API、创意工坊 Mod、成就与云存档均正常工作。
- **游戏、Steam 或启动器更新后需要重新配置吗？**  
  不需要。Steam 启动选项与 `~/.local/bin/steam-clean-env` 均不会被更新覆盖。
- **如何卸载？**  
  在 Steam 启动选项中清空该行，并执行文末的 [卸载命令](#卸载--uninstall) 即可。

---

# English

Paradox Launcher hanging in the background with no window when launching *Hearts of Iron IV* (or other Paradox games) from Steam on Apple Silicon macOS with SIP disabled? This tiny universal binary wrapper fixes it without re-enabling SIP, and survives Steam, game, and launcher updates.

## Root Cause

1. Steam launches games with `DYLD_INSERT_LIBRARIES` and `STEAM_DYLD_INSERT_LIBRARIES` set (`steamloader.dylib` and `gameoverlayrenderer.dylib`).
2. With SIP enabled, macOS strips `DYLD_*` variables when executing system `arm64e` binaries such as `/bin/sh`. With SIP disabled, it does not.
3. Paradox Launcher (native `arm64`) spawns `/bin/sh` to run `ioreg` for `machineId` during startup. Because `steamloader.dylib` has no `arm64e` slice, `dyld` aborts `/bin/sh` with `SIGABRT`, leaving the launcher stuck in the background.
4. System `/usr/bin/env` is also `arm64e`, so putting `/usr/bin/env -u ... %command%` in Steam Launch Options crashes for the same reason.

`steam-clean-env` is compiled as a non-`arm64e` universal binary (`arm64` + `x86_64`). It loads Steam's injected dylibs cleanly, unsets both `DYLD_*` variables, and `execvp`s the real command.

## Step-by-Step Usage

### Prerequisites

- Apple Silicon Mac with SIP disabled (verify with `csrutil status`).
- Prebuilt GitHub Release binary: **no extra dependencies**; building from source requires Xcode Command Line Tools (`xcode-select --install`).

### Step 1: Install `steam-clean-env`

Choose any option in [Install](#安装命令--install) below to install to `~/.local/bin/steam-clean-env`:
- **Recommended (prebuilt)**: Download [steam-clean-env-macos-universal.tar.gz](https://github.com/starmoor/starmoor-hoi4-mods/releases/download/macos-sip-launcher-fix-v1.0.0/steam-clean-env-macos-universal.tar.gz). If downloaded via a browser and blocked by Gatekeeper, run `xattr -d com.apple.quarantine ~/.local/bin/steam-clean-env`.
- **Build from source**: Run `install.sh` from a local clone (override target directory with `INSTALL_DIR`) or compile directly from raw source.

When finished, the command prints the exact line to copy:

```text
Set this in Steam -> Game Properties -> General -> Launch Options:
  /Users/<your-username>/.local/bin/steam-clean-env %command%
```

### Step 2: Configure Steam Launch Options

1. Open **Steam** and go to your **Library**.
2. Right-click **Hearts of Iron IV** (or any other Paradox game) → **Properties** → **General**.
3. Paste the exact command printed in Step 1 into **Launch Options** (use the full `/Users/...` path, not `~/`, as Steam does not expand tildes).
4. Close Properties and click **Play**. Paradox Launcher should open normally.

> For other Paradox games (Stellaris, EU4, CK3, Vic3, etc.), reuse the exact same Launch Option line—no need to reinstall.

### Step 3: Verify & Troubleshoot

- If an older hung launcher process is still running in the background, quit it first via Activity Monitor or `pkill -f "Paradox Launcher"`, then launch from Steam again.
- If issues persist, run the [self-test command](#自检与日志排查--verify--troubleshoot) below and check the launcher log.

## FAQ

- **Does this break Workshop mods, cloud saves, or achievements?**  
  No. Unsetting `DYLD_INSERT_LIBRARIES` only disables the Steam In-Game Overlay (Shift+Tab). Steam API, Workshop mods, achievements, and cloud saves continue to work normally.
- **Will Steam, game, or launcher updates break this fix?**  
  No. Both Steam Launch Options and `~/.local/bin/steam-clean-env` persist across updates.
- **How do I uninstall?**  
  Clear the Steam Launch Options field and run the [uninstall command](#卸载--uninstall) below.

---

## 安装命令 / Install

```bash
# Option A (Recommended): Prebuilt universal binary from GitHub Releases (no clang needed)
mkdir -p ~/.local/bin && \
curl -fsSL https://github.com/starmoor/starmoor-hoi4-mods/releases/download/macos-sip-launcher-fix-v1.0.0/steam-clean-env-macos-universal.tar.gz \
  | tar -xz -C ~/.local/bin && \
echo "Launch Option: $HOME/.local/bin/steam-clean-env %command%"

# Option B: Build from a local clone (override path with INSTALL_DIR=/custom/path)
bash tools/macos-sip-launcher-fix/install.sh

# Option C: Build directly from source without cloning (requires clang / xcode-select --install)
mkdir -p ~/.local/bin && \
curl -fsSL https://raw.githubusercontent.com/starmoor/starmoor-hoi4-mods/main/tools/macos-sip-launcher-fix/steam-clean-env.c \
  -o /tmp/steam-clean-env.c && \
clang -O2 -arch arm64 -arch x86_64 /tmp/steam-clean-env.c -o ~/.local/bin/steam-clean-env && \
rm -f /tmp/steam-clean-env.c && \
echo "Launch Option: $HOME/.local/bin/steam-clean-env %command%"
```

## 自检与日志排查 / Verify & Troubleshoot

```bash
# 1. Verify steam-clean-env strips Steam's DYLD_INSERT_LIBRARIES before running /bin/sh
DYLD_INSERT_LIBRARIES="$HOME/Library/Application Support/Steam/Steam.AppBundle/Steam/Contents/MacOS/steamloader.dylib" \
"$HOME/.local/bin/steam-clean-env" /bin/sh -c 'echo "OK: DYLD=$DYLD_INSERT_LIBRARIES"'

# 2. Check latest Paradox Launcher log
ls -lt "$HOME/Library/Application Support/Paradox Interactive/launcher-v2/logs/"
```

## 卸载 / Uninstall

```bash
rm -f ~/.local/bin/steam-clean-env
```
