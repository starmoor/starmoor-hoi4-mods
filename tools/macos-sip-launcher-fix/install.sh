#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/steam-clean-env.c"
DEFAULT_INSTALL_DIR="$HOME/Library/Application Support/Paradox Interactive"
INSTALL_DIR="${INSTALL_DIR:-$DEFAULT_INSTALL_DIR}"
TARGET="$INSTALL_DIR/steam-clean-env"
RELEASE_URL="https://github.com/starmoor/starmoor-hoi4-mods/releases/download/macos-sip-launcher-fix-v1.0.0/steam-clean-env-macos-universal.tar.gz"

if [[ "$(uname -s)" != "Darwin" ]]; then
    echo "Error: this tool is only needed on macOS." >&2
    exit 1
fi

mkdir -p "$INSTALL_DIR"

if command -v clang >/dev/null 2>&1 && [[ -f "$SRC" ]]; then
    clang -O2 -Wall -Wextra -arch arm64 -arch x86_64 "$SRC" -o "$TARGET"
    chmod 755 "$TARGET"
    echo "Built and installed: $TARGET"
else
    echo "clang not found (or source missing); downloading prebuilt universal binary from GitHub Releases..."
    curl -fsSL "$RELEASE_URL" | tar -xz -C "$INSTALL_DIR"
    chmod 755 "$TARGET"
    echo "Downloaded and installed: $TARGET"
fi

file "$TARGET"
echo ""
echo "Set this in Steam -> Game Properties -> General -> Launch Options:"
echo "  \"$TARGET\" %command%"
