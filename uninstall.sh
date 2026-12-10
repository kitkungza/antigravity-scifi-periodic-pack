#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLI_BIN="$REPO_ROOT/target/release/agy-theme"

echo "======================================================================"
echo "  Uninstalling Antigravity Sci-Fi + Periodic Table Pack..."
echo "======================================================================"

if [ -x "$CLI_BIN" ]; then
    "$CLI_BIN" --root "$REPO_ROOT" uninstall || true
else
    echo "[!] agy-theme binary not found; skipping daemon uninstall."
fi

TARGET_PLUGIN="$HOME/.gemini/config/plugins/antigravity-elements"
if [ -d "$TARGET_PLUGIN" ]; then
    rm -rf "$TARGET_PLUGIN"
    echo "[uninstall] Removed Elements Sidecar plugin: $TARGET_PLUGIN"
fi

if [ "$(uname -s)" = "Linux" ]; then
    for dst in "$HOME/.local/share/applications"/antigravity*.desktop; do
        [ -f "$dst" ] || continue
        if grep -q -- '--remote-debugging-port=0' "$dst"; then
            sed -i -E 's| --remote-debugging-port=0||g' "$dst"
            echo "[uninstall] Removed CDP flag from: $dst"
        fi
    done
fi

echo ""
echo "Uninstall complete! Restart Antigravity to restore the default UI."
