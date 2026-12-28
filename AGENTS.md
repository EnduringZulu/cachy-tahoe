# AGENTS.md — CachyTahoe

Guidance for AI coding agents (opencode + DeepSeek V4.1 Flash 1214) working in this repo.
Read this file fully before doing anything, then read `docs/VISION.md` and `docs/ROADMAP.md`.

## 0. What this project is

**CachyTahoe** is a from-scratch, community-made global theme for **KDE Plasma 6** that looks
*inspired by modern macOS* (clean shapes, rounded windows, glass panels, soft shadows, floating dock
/ top menu-bar feel) but is **NOT an Apple clone**:

- No Apple logo, no Apple wallpapers, no SF Pro fonts, no "macOS"/"OS X" naming.
- Branding uses the **CachyOS logo** (`src/assets/logos/cachyos.svg`, also `cachyos-256.png`) and/or
  **Arch Linux logos** (`archlinux-logo-light-scalable.svg`, `archlinux-logo-dark-scalable.svg`).
- Everything must be **reversible** via install/uninstall scripts and the user's backup at
  `~/Test/kde-backup/` (see `docs/TESTING.md`).

First goal (v0.1, see `docs/ROADMAP.md`): a *working, installable, previewable* CachyTahoe Dark +
Light Look-and-Feel package with its own color scheme, CachyOS-logo branding and original wallpapers.

## 1. Environment (verified 2026-12-28, do not assume otherwise)

- **OS:** CachyOS Linux rolling. Kernel `7.4.0-6-cachyos` (LTS fallback `6.18.69-1` installed).
  Plasma **6.8.4**, KWin **6.8.4 Wayland**, Qt 6.12, KF 6.33.
- **GPU:** NVIDIA driver **580.196.11** (proprietary branch; downgraded from buggy 620.85.02 on purpose).
  RTX 4070 SUPER = display GPU, RTX 3090 = compute/idle. **Never** upgrade/downgrade NVIDIA or the kernel.
- **Display:** single DisplayPort 3440x1440 @ 200 Hz, VRR Never, **global scale 1.2** (logical 2867x1200).
  **Never** change display scale/refresh/monitor config.
- **Current live look (user-tuned baseline, as of 2026-12-28):**
  - Application style: **Klassy** (`widgetStyle=Klassy`)
  - Window decoration: **Breeze default** (`library=org.kde.breeze`, `theme=Breeze`, buttons right).
    The user previously tried Klassy "traffic-light" circles and reverted them because the buttons were
    **far too big**. Do NOT re-enable `SmallCircle` traffic lights. Treat this as a hard user preference.
  - Icons: **Papirus-Dark**; Cursor: **Bibata-Modern-Ice** (24px); UI font: **Inter** 15pt (small 13pt),
    fixed font: Hack.
  - Panel: bottom panel, widget **Panel Colorizer** (`luisbocanegra.panel.colorizer`, applet id 49,
    containment 23) with built-in preset **"Fake Floating"**.
  - Magic Lamp minimize is **not** enabled (not requested yet).
- **Installed theming packages (do not reinstall):** `klassy` (AUR, 6.7.4), `plasma6-applets-panel-colorizer`
  (AUR, 8.3.0), `papirus-icon-theme`, `bibata-cursor-theme`, `inter-font`, `python-dbus`.
- **Tools available:** `plasma-apply-{colorscheme,cursortheme,desktoptheme,lookandfeel,wallpaperimage}`,
  `kpackagetool6`, `kbuildsycoca6`, `spectacle`, ImageMagick (`magick`), `klassy-settings` (CLI options:
  `-i <preset.klpw>`, `-w <preset-name>`, `-g`), `qdbus6`, `dbus-send`, `kdialog`, `python3`, `git`.
  No PIL/Pillow — use `magick`.
- **User backup / full revert:** `~/Test/kde-backup/` contains pre-theme configs (`kdeglobals`, `kwinrc`,
  `plasmarc`, `plasma-org.kde.plasma.desktop-appletsrc`, `kcminputrc`, ...), `state.before`,
  `pacman-Qqe.before`, `installed-by-theme.txt`, screenshots, and `restore-kde.sh`.
  **Never run `restore-kde.sh` unless the user explicitly asks to revert the theme.**
- **Do not touch:** Docker (`~/Test/docker-*`), Sunshine streaming (user relies on it for remote access),
  NVIDIA driver/kernel packages, display settings, shell configs, or unrelated user files.

## 2. Hard rules

1. **No Apple branding.** No Apple logo, Apple wallpapers, SF Pro/SF symbols, or `macOS`/`OS X` product naming.
   "macOS-inspired" is acceptable only as descriptive prose in docs/descriptions. All logo assets must come
   from `src/assets/logos/` (CachyOS / Arch) or be original.
2. **Licensing.** Repo is GPL-3.0-or-later (`LICENSE`). If you copy or adapt code/assets from upstream
   (MacTahoe-kde = LGPL-3.0, WhiteSur = GPL-3.0, Klassy = GPL-3.0, Panel Colorizer, etc.) keep attribution,
   license headers, and list it in `docs/REFERENCES.md`. Read upstream LICENSE before copying assets.
3. **User-level only.** Install to `$XDG_DATA_HOME` (`~/.local/share`) via `scripts/install.sh`.
   No `sudo`, no system-wide `/usr/share` edits, no package installs without asking the user.
4. **Don't hand-edit live `~/.config`.** Test changes through the repo's `install.sh` + `apply-theme.sh`
   (and restore from `~/Test/kde-backup/` if something breaks). Do not use
   `plasma-apply-lookandfeel --resetLayout` (it destroys the user's panel layout) unless the user approves.
5. **Reversibility.** Every installed artifact must be removed by `scripts/uninstall.sh`.
   `tests/smoke.sh` must pass before you report done.
6. **Small, safe steps.** Prefer built-in Plasma theming (Look-and-Feel, color schemes, Klassy presets,
   Panel Colorizer presets, wallpapers) over hacks that patch system files. No `curl | sh`.
7. **No oversized buttons.** Window decoration buttons must stay normal-sized (Breeze default or a
   refined Klassy preset with `IntegratedRoundedRectangle`-class buttons). Never `SmallCircle` traffic lights.

## 3. Repo map

```
AGENTS.md                  this file
README.md                  human-facing overview + quick start
docs/VISION.md             design language: palette, typography, shapes, components
docs/ROADMAP.md            milestones / checklist (update as you finish items)
docs/REFERENCES.md         upstream projects, links, licenses, attribution
docs/TESTING.md            how to test safely, screenshot workflow, restore instructions
src/assets/logos/          CachyOS + Arch logo SVGs (allowed branding only)
src/look-and-feel/         Plasma global themes: org.cachytahoe.dark, org.cachytahoe.light
  ├─ metadata.json         KPackageStructure = Plasma/LookAndFeel, KPlugin.Id == folder name
  └─ contents/
     ├─ defaults           KConfig-style overrides applied by plasma-apply-lookandfeel
     ├─ layouts/org.kde.plasma.desktop-layout.js   starter layout (derived from CachyOS default)
     ├─ previews/          preview.png + fullscreenpreview.jpg (placeholders for now; replace!)
     └─ color-schemes/     (optional) put *.colors here; install.sh copies to ~/.local/share/color-schemes
src/wallpapers/            PNG/JPG wallpapers; install.sh copies to ~/.local/share/wallpapers/cachytahoe
src/klassy/                *.klpw Klassy windeco presets; install.sh imports them via klassy-settings
src/panel-colorizer/       Panel Colorizer preset JSON (see its README) — not auto-installed yet
src/icons/, src/cursors/   optional user-level theme folders (index.theme + assets)
src/sddm/, src/plymouth/   optional login/splash themes (docs only for now)
scripts/                   install.sh, uninstall.sh, apply-theme.sh, preview.sh
tests/smoke.sh             structure + install/uninstall round-trip tests (safe, temp dir)
previews/                  screenshots taken by scripts/preview.sh (git-ignored desktop-*.png)
```

## 4. Commands you will use

```bash
# validate repo + safe install/uninstall round-trip in a temp dir
bash tests/smoke.sh

# install to ~/.local/share (user-level; required before applying)
bash scripts/install.sh            # or: make install

# apply to the live session (changes real config; ask user first if unsure)
bash scripts/apply-theme.sh dark   # or light
plasma-apply-lookandfeel -a org.cachytahoe.dark

# verify what is live
(qdbus6 org.kde.KWin /KWin supportInformation 2>/dev/null) | grep -E '^(Plugin:|decorationButtons)'
kreadconfig6 --file kdeglobals --group KDE --key widgetStyle
kreadconfig6 --file kdeglobals --group Icons --key Theme
kreadconfig6 --file kwinrc --group org.kde.kdecoration2 --key library

# screenshot + crop for visual checks (full desktop is 3440x1440)
bash scripts/preview.sh /tmp/opencode/tahoe-test.png
magick /tmp/opencode/tahoe-test.png -crop 900x200+0+0 +repage /tmp/opencode/crop.png

# remove user-level installed copies (does NOT revert live applied theme)
bash scripts/uninstall.sh
```

Klassy notes:
- `klassy-settings -i file.klpw` imports a windeco preset, `klassy-settings -w Name` loads it
  (race with `QT_QPA_PLATFORM=offscreen` in headless shells). Presets are stored in `~/.config/klassy/klassyrc`.
- After changing `klassyrc`/`kwinrc` manually, notify KWin with
  `dbus-send --session --type=signal /KWin org.kde.KWin.reloadConfig`
  (`qdbus6 org.kde.KWin /KWin reconfigure` does NOT reload Klassy decoration settings).
- Button layout in `kwinrc [org.kde.kdecoration2]`: `ButtonsOnLeft` / `ButtonsOnRight` strings
  (M=menu, S=on-all-desktops, H=help, I=minimize, A=maximize, X=close, E=exclude-from-capture;
  CachyOS default: left `MSE`, right `HIAX`).

Panel Colorizer notes:
- Built-in presets: `/usr/share/plasma/plasmoids/luisbocanegra.panel.colorizer/contents/ui/presets/<Name>/settings.json`
  (each is `{"globalSettings": {...}}`; 35 presets incl. "Fake Floating", "Rounded Widgets Floating", "Blur Widgets", "Dock").
- Apply to the panel's applet (containment 23, applet id 49) by writing its config keys `globalSettings`
  (JSON string) and `lastPreset` via Plasma scripting:
  `qdbus6 org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript '<js>'`, then restart
  `systemctl --user restart plasma-plasmashell.service`. Prefer shipping *new presets* under
  `src/panel-colorizer/` as JSON (see `src/panel-colorizer/README.md`) and documenting how to load them,
  rather than changing the user's applet config silently.

## 5. What to do now (v0.1 — first iteration)

Follow `docs/ROADMAP.md` in order. For the first iteration:
1. Replace the placeholder previews with real previews once the Dark/Light look is defined.
2. Create **original CachyTahoe color schemes** (`CachyTahoeDark.colors`, `CachyTahoeLight.colors`)
   from the palette in `docs/VISION.md`; place them in each look-and-feel package's `color-schemes/`
   (install.sh copies them) and reference them in `contents/defaults` (`ColorScheme=CachyTahoeDark` etc.).
   Validate: `plasma-apply-colorscheme CachyTahoeDark` (after install) and check contrast in apps.
3. Brand `contents/defaults` and docs; make sure the CachyOS logo is the launcher/menu icon in the layout.
4. Add 2–4 **original** wallpapers in `src/wallpapers/` (procedural gradients/shapes + CachyOS logo;
   must not copy Apple wallpapers). Reference them via `[Wallpaper] Image=CachyTahoe-...` once installed
   (wallpapers dir must match folder name under `~/.local/share/wallpapers/` — verify how plasma resolves it).
5. Keep `tests/smoke.sh` green, commit with clear messages, update `docs/ROADMAP.md` checkboxes and
   add a short `docs/CHANGELOG.md` entry. Take a screenshot preview and report what you changed.

## 6. Known gotchas

- `kwriteconfig6 --file kdeglobals ...` etc. writes `~/.config/kdeglobals`; fonts live in
  `[General] font/menuFont/toolBarFont/smallestReadableFont` + `[WM] activeFont/inactiveFont`
  (format `Inter,15,-1,5,400,0,0,...`). Inter family names: `Inter`, `Inter Display`. Fixed font is `Hack`.
- KWin caches window-title font until next login; don't chase that as a bug.
- `plasma-apply-lookandfeel -a <id>` applies `contents/defaults` (widget style, color scheme, icons,
  cursor, decoration, wallpaper) but does NOT reset the panel layout unless `--resetLayout` is passed.
- Global theme previews: KCM reads `contents/previews/preview.png` (and `fullscreenpreview.jpg`).
- `magick` (ImageMagick 7) is installed; `convert` also exists. No PIL. To render text use
  `-font /usr/share/fonts/inter/InterVariable.ttf` (or skip text).
- Test installs use `XDG_DATA_HOME=$(mktemp -d)` to avoid polluting the real home.
- Screenshot region: full desktop is 3440x1440 physical; bottom panel lives in the last ~70 px.

## 7. Reporting format

When you finish an iteration, reply with: (a) what changed (files), (b) how you verified
(`tests/smoke.sh`, screenshot path, commands run), (c) what is left in `docs/ROADMAP.md`,
(d) any risk or open question for the user.
