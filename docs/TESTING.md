# Testing & reverting safely

## Backups
The user's pre-theme state is in `~/Test/kde-backup/`:
- config copies: `kdeglobals`, `kwinrc`, `plasmarc`, `plasma-org.kde.plasma.desktop-appletsrc`, `kcminputrc`, `kscreenlockerrc`, `kwinoutputconfig.json`, `kglobalshortcutsrc`, `plasma-localerc`
- `state.before`, `state.after`, `pacman-Qqe.before`, `installed-by-theme.txt`
- `restore-kde.sh` — restores all configs, removes theme packages, restarts plasmashell. **Ask the user before running it.**
- screenshots: `applied-look.png`, `applied-look-trafficlights.png`, `applied-look-decoration-reverted.png`

Current tuned live state (2026-12-28): Klassy app style, Breeze default window decoration, Panel Colorizer
"Fake Floating" on bottom panel (applet 49), Papirus-Dark, Bibata-Modern-Ice, Inter 15/13, Hack fixed,
display scale 1.2, 3440x1440@200Hz.

## Safe workflow
1. `bash tests/smoke.sh` — validates packages + runs install/uninstall in a temp `XDG_DATA_HOME`. No live changes.
2. `bash scripts/install.sh` — copies into `~/.local/share/...` (reversible with `scripts/uninstall.sh`).
3. Apply to the live session only when needed:
   `bash scripts/apply-theme.sh dark` (or `light`), or test directly:
   `plasma-apply-lookandfeel -a org.cachytahoe.dark`.
   Do **not** pass `--resetLayout` unless the user agrees (it recreates panels from the layout file).
4. Visual check: `bash scripts/preview.sh /tmp/opencode/test.png` then inspect the PNG; crop with
   `magick /tmp/opencode/test.png -crop WxH+X+Y +repage /tmp/opencode/crop.png`.
5. Restore previous look if needed: re-apply the saved config or ask the user to run
   `bash ~/Test/kde-backup/restore-kde.sh`.

## Verifying live settings
```bash
kreadconfig6 --file kdeglobals --group KDE --key widgetStyle
kreadconfig6 --file kdeglobals --group Icons --key Theme
kreadconfig6 --file kdeglobals --group General --key ColorScheme
kreadconfig6 --file kcminputrc --group Mouse --key cursorTheme
(qdbus6 org.kde.KWin /KWin supportInformation 2>/dev/null) | grep -E '^(Plugin:|decorationButtons)'
plasma-apply-lookandfeel -l | grep -i cachytahoe
kpackagetool6 --type Plasma/LookAndFeel --list | grep -i cachytahoe
```

## Colour scheme validation
After installing, `plasma-apply-colorscheme --list | grep CachyTahoe`, then
`plasma-apply-colorscheme CachyTahoeDark`. Check readability in Dolphin/Konsole/System Settings with a
screenshot. Note: applying a color scheme live changes `~/.config/kdeglobals` — restore afterwards if
you want to keep the user's baseline (colors will be part of CachyTahoe anyway once v0.1 defaults reference them).

## Do not
- Do not change display scale/refresh, NVIDIA driver, kernel, Docker, or Sunshine.
- Do not install system packages with `sudo`.
- Do not overwrite `~/Test/kde-backup/`.
