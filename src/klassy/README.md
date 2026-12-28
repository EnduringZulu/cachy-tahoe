# Klassy window decoration presets (optional)

`.klpw` files here are imported by `scripts/install.sh` via
`QT_QPA_PLATFORM=offscreen klassy-settings -i <file>.klpw` (they then live in `~/.config/klassy/klassyrc`).
Load one with `klassy-settings -w <PresetName>`.

Rules for this project:
- **Normal-sized buttons only.** The user rejected `ButtonShape=SmallCircle` traffic lights (too big).
  Prefer Breeze default decoration or a refined compact preset (`ButtonShape=IntegratedRoundedRectangle`,
  right-side buttons `HIAX` etc.).
- Reference format: see built-in presets at
  `/usr/lib/qt6/plugins/org.kde.kdecoration3.kcm/klassydecoration/presets/` (e.g. `Breeze_Original.klpw`).
- After manual `klassyrc` edits: `dbus-send --session --type=signal /KWin org.kde.KWin.reloadConfig`
  (NOT `qdbus6 ... reconfigure`).
- The default decoration remains **Breeze** (`kwinrc [org.kde.kdecoration2] library=org.kde.breeze`).
  Only switch if the user explicitly asks.
