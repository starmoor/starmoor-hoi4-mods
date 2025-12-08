#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/steam-clean-env.c"
INSTALL_DIR="${INSTALL_DIR:-$HOME/.local/bin}"
TARGET="$INSTALL_DIR/steam-clean-env"

if [[ "$(uname -s)" != "Darwin" ]]; then
    echo "Error: this tool is only needed on macOS." >&2
    exit 1
fi

if ! command -v clang >/dev/null 2>&1; then
    echo "Error: clang not found. Install Xcode Command Line Tools first:" >&2
    echo "  xcode-select --install" >&2
    exit 1
fi

mkdir -p "$INSTALL_DIR"
clang -O2 -Wall -Wextra -arch arm64 -arch x86_64 "$SRC" -o "$TARGET"
chmod 755 "$TARGET"

echo "Installed: $TARGET"
file "$TARGET"
echo ""
echo "Set this in Steam -> Game Properties -> General -> Launch Options:"
echo "  $TARGET %command%"
