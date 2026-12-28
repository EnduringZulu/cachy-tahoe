#!/usr/bin/env bash
# Remove CachyTahoe user-level installed files. Does NOT revert a theme already applied to the live session.
set -euo pipefail
DATA="${XDG_DATA_HOME:-$HOME/.local/share}"

rm -rf "$DATA"/plasma/look-and-feel/org.cachytahoe.*
rm -rf "$DATA/wallpapers/cachytahoe"
rm -f  "$DATA"/color-schemes/CachyTahoe*.colors "$DATA"/color-schemes/org.cachytahoe*.colors
rm -rf "$DATA/icons/org.cachytahoe."* "$DATA/cursors/org.cachytahoe."* 2>/dev/null || true

kbuildsycoca6 --noincremental >/dev/null 2>&1 || true
echo "Removed CachyTahoe user-level files from $DATA."
echo "Note: the currently applied live theme is unchanged. To restore the pre-theme state, see docs/TESTING.md."
