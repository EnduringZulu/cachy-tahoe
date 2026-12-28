# CachyTahoe

A modern, macOS-*inspired* global theme for **KDE Plasma 6** — made for CachyOS, **without Apple branding**.
Instead of the Apple logo it uses the **CachyOS** (and optionally **Arch Linux**) logos.

> Status: **v0.1 scaffold** — working install/apply/uninstall scripts and a starter Look-and-Feel for
> Dark & Light are in place. Colors, wallpapers, previews, panel preset and optional extras are still
> being built (see `docs/ROADMAP.md`).

## Features (target)

- **CachyTahoe Dark / Light** Look-and-Feel packages (`org.cachytahoe.dark`, `org.cachytahoe.light`)
- Custom `CachyTahoe` color schemes built around CachyOS teal/cyan accents
- Original wallpapers (no Apple wallpapers)
- CachyOS/Arch logo branding (launcher icon, previews, SDDM/plymouth later)
- Optional Klassy window-decoration presets (normal-sized buttons only)
- Optional Panel Colorizer presets for a floating "glass" panel/dock
- One-command user-level install / uninstall; all changes reversible

## Quick start

```bash
# 1. validate the repo (safe, uses a temp dir)
bash tests/smoke.sh

# 2. install user-level (to ~/.local/share)
bash scripts/install.sh

# 3. apply to your live Plasma session
bash scripts/apply-theme.sh dark     # or: light

# 4. undo only the install (does not revert the live theme)
bash scripts/uninstall.sh
```

Pre-theme backups of the original CachyOS setup live in `~/Test/kde-backup/` (see `docs/TESTING.md`).

## Repo layout

See `AGENTS.md` §3 for the full map. Highlights:
- `src/look-and-feel/org.cachytahoe.{dark,light}/` — Plasma global themes
- `src/assets/logos/` — allowed branding (CachyOS / Arch)
- `src/wallpapers/`, `src/klassy/`, `src/panel-colorizer/`, `src/sddm/`, `src/plymouth/`
- `scripts/` — `install.sh`, `uninstall.sh`, `apply-theme.sh`, `preview.sh`
- `docs/` — `VISION.md`, `ROADMAP.md`, `REFERENCES.md`, `TESTING.md`

## For AI agents

Start with **`AGENTS.md`** (project rules, environment, commands). It is written for
opencode + DeepSeek V4.1 Flash 1214, and applies to any agent.

## License & credits

- Code/config in this repo: **GPL-3.0-or-later** (`LICENSE`).
- CachyOS logo: property of the CachyOS project (used here for a personal, unofficial theme).
- Arch Linux logos: from archlinux.org (see `src/assets/logos/README.md`).
- Inspiration / optional derived assets: MacTahoe-kde, WhiteSur, Klassy, Panel Colorizer — see
  `docs/REFERENCES.md` for links, licenses and attribution requirements.
- CachyTahoe is unofficial and not affiliated with Apple, CachyOS, or Arch Linux.
