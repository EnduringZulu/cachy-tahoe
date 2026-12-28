#!/usr/bin/env bash
# Smoke tests for the CachyTahoe repo. Safe: does not change the live session.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FAIL=0
ok()   { echo "  ok: $*"; }
fail() { echo "  FAIL: $*" >&2; FAIL=1; }

echo "== 1. look-and-feel packages =="
shopt -s nullglob
pkgs=("$ROOT"/src/look-and-feel/*/)
[ "${#pkgs[@]}" -gt 0 ] || fail "no look-and-feel packages found"
for pkg in "${pkgs[@]}"; do
    id="$(basename "$pkg")"
    python3 - "$pkg" "$id" <<'PY' || FAIL=1
import json, sys, os
pkg, dirname = sys.argv[1], sys.argv[2]
meta = os.path.join(pkg, "metadata.json")
try:
    d = json.load(open(meta))
except Exception as e:
    print(f"  FAIL: {dirname}: invalid metadata.json: {e}"); sys.exit(1)
kp = d.get("KPlugin", {})
problems = []
if d.get("KPackageStructure") != "Plasma/LookAndFeel": problems.append("KPackageStructure != Plasma/LookAndFeel")
if kp.get("Id") != dirname: problems.append(f"Id {kp.get('Id')!r} != dirname {dirname!r}")
if not kp.get("Name"): problems.append("missing Name")
if not kp.get("License"): problems.append("missing License")
for rel in ["contents/defaults",
            "contents/layouts/org.kde.plasma.desktop-layout.js",
            "contents/previews/preview.png"]:
    if not os.path.isfile(os.path.join(pkg, rel)): problems.append(f"missing {rel}")
if problems:
    print(f"  FAIL: {dirname}: " + "; ".join(problems)); sys.exit(1)
print(f"  ok: {dirname}")
PY
done

echo "== 2. no Apple/macOS branding in file names =="
if find "$ROOT" -path "$ROOT/.git" -prune -o -type f -print | grep -iE 'apple|macos|iphone|osx' | grep -q .; then
    fail "file names containing apple/macos branding found (rename them)"
else
    ok "no apple/macos file names"
fi

echo "== 3. scripts syntax =="
for s in "$ROOT"/scripts/*.sh "$ROOT"/tests/*.sh; do
    if bash -n "$s"; then ok "bash -n $(basename "$s")"; else fail "bash -n $s"; fi
done

echo "== 4. user-level install/uninstall round-trip =="
DATA="$(mktemp -d)"
if XDG_DATA_HOME="$DATA" "$ROOT/scripts/install.sh" >/dev/null 2>&1; then
    ok "install.sh (temp XDG_DATA_HOME)"
else
    fail "install.sh failed"
fi
n=$(find "$DATA/plasma/look-and-feel" -maxdepth 1 -mindepth 1 -type d 2>/dev/null | wc -l)
[ "$n" -ge 2 ] && ok "installed $n look-and-feel packages" || fail "expected >=2 installed packages, got $n"
if XDG_DATA_HOME="$DATA" "$ROOT/scripts/uninstall.sh" >/dev/null 2>&1; then
    ok "uninstall.sh (temp XDG_DATA_HOME)"
else
    fail "uninstall.sh failed"
fi
rem=$(find "$DATA/plasma/look-and-feel" -maxdepth 1 -mindepth 1 -type d 2>/dev/null | wc -l)
[ "$rem" -eq 0 ] && ok "uninstall removed look-and-feel packages" || fail "leftover installed packages: $rem"
rm -rf "$DATA"

echo
if [ "$FAIL" -eq 0 ]; then echo "SMOKE TESTS: PASS"; else echo "SMOKE TESTS: FAILED" >&2; exit 1; fi
