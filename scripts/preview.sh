#!/usr/bin/env bash
# Take a full-screen screenshot of the live session for visual verification.
# Usage: scripts/preview.sh [output.png]
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="${1:-$ROOT/previews/desktop-$(date +%Y%m%d-%H%M%S).png}"
mkdir -p "$(dirname "$OUT")"

if ! command -v spectacle >/dev/null 2>&1; then
    echo "ERROR: spectacle not found" >&2; exit 1
fi

spectacle -b -n -f -o "$OUT" >/dev/null 2>&1 || true
sleep 1
if [ -s "$OUT" ]; then
    echo "$OUT"
else
    echo "ERROR: screenshot was not written to $OUT" >&2; exit 1
fi
