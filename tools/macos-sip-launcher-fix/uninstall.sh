#!/usr/bin/env bash
set -euo pipefail

DEFAULT_INSTALL_DIR="$HOME/Library/Application Support/Paradox Interactive"
INSTALL_DIR="${INSTALL_DIR:-$DEFAULT_INSTALL_DIR}"
LEGACY_TARGET="$HOME/.local/bin/steam-clean-env"
TARGET="$INSTALL_DIR/steam-clean-env"

if [[ "$(uname -s)" != "Darwin" ]]; then
    echo "Error: this tool is only for macOS." >&2
    exit 1
fi

removed=0
for path in "$TARGET" "$LEGACY_TARGET"; do
    if [[ -e "$path" ]]; then
        rm -f "$path"
        echo "Removed: $path"
        removed=1
    fi
done

if [[ "$removed" -eq 0 ]]; then
    echo "Nothing to remove (checked \"$TARGET\" and \"$LEGACY_TARGET\")."
fi

# Read-only check: warn if any Steam Launch Options still reference steam-clean-env
STEAM_USERDATA="$HOME/Library/Application Support/Steam/userdata"
if [[ -d "$STEAM_USERDATA" ]]; then
    matches="$(grep -rl "steam-clean-env" "$STEAM_USERDATA"/*/config/localconfig.vdf 2>/dev/null || true)"
    if [[ -n "$matches" ]]; then
        echo ""
        echo "WARNING: Steam Launch Options still reference 'steam-clean-env' in:"
        echo "$matches"
        echo "Remember to clear Launch Options in Steam -> Game Properties -> General,"
        echo "otherwise the game will fail to launch."
    fi
fi
