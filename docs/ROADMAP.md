# CachyTahoe — Roadmap

Tick items as they are completed and verified (`tests/smoke.sh` + screenshot). Keep PR/commit messages small.

## M0 — Scaffold (done)
- [x] Repo structure, AGENTS.md, docs, assets (CachyOS + Arch logos)
- [x] Look-and-Feel starter packages `org.cachytahoe.dark` / `org.cachytahoe.light`
- [x] `install.sh` / `uninstall.sh` / `apply-theme.sh` / `preview.sh`
- [x] `tests/smoke.sh`

## M1 — v0.1: identity & colour (next)
- [ ] Create `CachyTahoeDark.colors` and `CachyTahoeLight.colors` from `docs/VISION.md` palette
      (KDE `.colors` format; verify with `plasma-apply-colorscheme CachyTahoeDark` after install)
- [ ] Put color schemes in each package's `contents/color-schemes/` and reference them in `contents/defaults`
      (`[kdeglobals][General] ColorScheme=CachyTahoeDark` / `CachyTahoeLight`)
- [ ] Replace placeholder previews (`contents/previews/preview.png`, `fullscreenpreview.jpg`) with real ones
- [ ] Kickoff icon in layout = CachyOS logo; document path (`/usr/share/icons/cachyos.svg` or installed logo)
- [ ] `docs/CHANGELOG.md` with v0.1 entry

## M2 — Wallpapers (original, no Apple wallpapers)
- [ ] 2–4 original wallpapers in `src/wallpapers/` (3440x1440 or 3840x2160; abstract gradients/shapes + CachyOS logo)
- [ ] Verify `[Wallpaper] Image=...` resolves after `scripts/install.sh` (wallpapers installed to `~/.local/share/wallpapers/cachytahoe/`)
- [ ] Add light + dark variants

## M3 — Window decoration polish (only if user asks; respect "not big buttons")
- [ ] Optional Klassy windeco presets under `src/klassy/` (compact, normal-size buttons; right side preferred)
- [ ] Never use `SmallCircle` traffic-light buttons as default
- [ ] Document how to preview and revert (klassy-settings + `org.kde.KWin.reloadConfig` signal)

## M4 — Panel / dock presets
- [ ] Design 1–2 `CachyTahoe Glass` Panel Colorizer presets (JSON in `src/panel-colorizer/`)
- [ ] Document how to load them into widget `luisbocanegra.panel.colorizer` (applet 49) without overwriting user config
- [ ] Optional: layout js for top bar + bottom dock (only with explicit user approval; `--resetLayout` is destructive)

## M5 — Login / boot (optional, needs user approval for system-level steps)
- [ ] SDDM theme (CachyOS logo, dark/light variants) under `src/sddm/`
- [ ] Plymouth splash under `src/plymouth/`
- [ ] Instructions only — do not install system files without user approval

## M6 — Icons / cursor / terminal extras (optional)
- [ ] Icon overlay theme inheriting `Papirus-Dark` (folders, app icons) under `src/icons/`
- [ ] Konsole colour scheme `CachyTahoe.colorscheme` (optional)
- [ ] GTK theme mapping notes (for Flatpak/GTK apps) — docs only

## M7 — Packaging & polish
- [ ] `makepkg`/PKGBUILD? (optional; ask user first)
- [ ] README screenshots
- [ ] Final smoke tests + full cycle test (install → apply → screenshot → uninstall → restore)
