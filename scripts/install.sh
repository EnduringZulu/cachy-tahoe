#!/usr/bin/env bash
# Install CachyTahoe theme packages at USER level (no sudo).
# Usage: scripts/install.sh [--apply] [dark|light]
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
APPLY=0
VARIANT="dark"

for a in "$@"; do
    case "$a" in
        --apply) APPLY=1 ;;
        dark|light) VARIANT="$a" ;;
        -h|--help)
            echo "Usage: scripts/install.sh [--apply] [dark|light]"
            echo "  --apply   also apply the theme to the live session (scripts/apply-theme.sh)"
            exit 0 ;;
        *) echo "Unknown argument: $a" >&2; exit 2 ;;
    esac
done

mkdir -p "$DATA/plasma/look-and-feel" "$DATA/color-schemes" "$DATA/wallpapers"

shopt -s nullglob

# 1) Look-and-Feel global themes
for pkg in "$ROOT"/src/look-and-feel/*/; do
    id="$(basename "$pkg")"
    dest="$DATA/plasma/look-and-feel/$id"
    rm -rf "$dest"
    cp -a "$pkg" "$dest"
    echo "installed look-and-feel: $id -> $dest"
    for cs in "$pkg"/color-schemes/*.colors; do
        cp -a "$cs" "$DATA/color-schemes/"
        echo "installed color scheme: $(basename "$cs")"
    done
done

# 2) Wallpapers (optional; files under src/wallpapers/)
if ls "$ROOT"/src/wallpapers/*.{png,jpg,jpeg,webp} >/dev/null 2>&1; then
    mkdir -p "$DATA/wallpapers/cachytahoe"
    cp -a "$ROOT"/src/wallpapers/*.{png,jpg,jpeg,webp} "$DATA/wallpapers/cachytahoe/" 2>/dev/null || true
    echo "installed wallpapers -> $DATA/wallpapers/cachytahoe/"
fi

# 3) Klassy window-decoration presets (optional; needs klassy-settings, user-level)
if command -v klassy-settings >/dev/null 2>&1; then
    for pre in "$ROOT"/src/klassy/*.klpw; do
        if QT_QPA_PLATFORM=offscreen klassy-settings -i "$pre" >/dev/null 2>&1; then
            echo "imported Klassy preset: $(basename "$pre")"
        else
            echo "WARN: could not import Klassy preset $(basename "$pre")" >&2
        fi
    done
fi

# 4) Icon/cursor themes: copy any user-level dirs under src/icons or src/cursors (optional)
for kind in icons cursors; do
    for d in "$ROOT"/src/$kind/*/; do
        [ -f "$d/index.theme" ] || continue
        id="$(basename "$d")"
        rm -rf "$DATA/$kind/$id"
        cp -a "$d" "$DATA/$kind/$id"
        echo "installed $kind theme: $id"
    done
done

kbuildsycoca6 --noincremental >/dev/null 2>&1 || true

if [ "$APPLY" = 1 ]; then
    "$ROOT/scripts/apply-theme.sh" "$VARIANT"
fi
