#!/usr/bin/env bash
# Apply the CachyTahoe global theme to the CURRENT live Plasma session.
# This changes real user config (colors, icons, cursor, widget style, window decoration, wallpaper).
# A pre-theme backup exists at ~/Test/kde-backup (restore-kde.sh). Ask the user before applying live.
# Usage: scripts/apply-theme.sh [dark|light]
set -euo pipefail
DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
VARIANT="${1:-dark}"

case "$VARIANT" in
    dark)  ID="org.cachytahoe.dark" ;;
    light) ID="org.cachytahoe.light" ;;
    *) echo "Usage: scripts/apply-theme.sh [dark|light]" >&2; exit 2 ;;
esac

if [ ! -f "$DATA/plasma/look-and-feel/$ID/metadata.json" ]; then
    echo "ERROR: $ID is not installed. Run scripts/install.sh first." >&2
    exit 1
fi

echo "Applying $ID to the live session..."
plasma-apply-lookandfeel -a "$ID"

echo
echo "Applied. Notes:"
echo " - Panel layout was NOT reset (no --resetLayout)."
echo " - Already-running apps pick up new styles/fonts after restart or re-login."
echo " - KWin window decoration can be verified with:"
echo "     qdbus6 org.kde.KWin /KWin supportInformation | grep -E '^(Plugin:|decorationButtons)'"
echo " - After changing any look-and-feel defaults, run this script again or use Plasma System Settings."
