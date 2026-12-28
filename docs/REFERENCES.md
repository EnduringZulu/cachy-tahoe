# References & attribution

Use these as *inspiration/reference*. If you copy or adapt assets or code, keep the upstream license
and record it here. **Never copy Apple logos, Apple wallpapers or Apple fonts.**

| Project | URL | License (check upstream) | Notes |
|---|---|---|---|
| MacTahoe-kde (vinceliuice) | https://github.com/vinceliuice/MacTahoe-kde | LGPL-3.0 | Closest modern macOS-Tahoe-style Plasma 6 global theme; has `install.sh` + `uninstall.sh`, Kvantum, SDDM, wallpapers. Good structural reference for a Look-and-Feel package. Contains Apple-ish wallpapers/logo assets — **replace with CachyOS/Arch branding** if derived. |
| MacTahoe GTK / icon / cursor | https://github.com/vinceliuice/MacTahoe-gtk-theme , .../MacTahoe-icon-theme | see upstream | GTK side, icons, cursors |
| WhiteSur-kde | https://github.com/vinceliuice/WhiteSur-kde | GPL-3.0 | Older Big Sur style; reference for layout/defaults |
| Klassy | https://github.com/paulmcauley/klassy | GPL-3.0 | Installed (6.7.4). Window decoration + app style. Presets in `/usr/lib/qt6/plugins/org.kde.kdecoration3.kcm/klassydecoration/presets/`. CLI: `klassy-settings`. |
| Panel Colorizer | https://github.com/luisbocanegra/plasma-panel-colorizer | check upstream | Installed 8.3.0 (`luisbocanegra.panel.colorizer`). 35 presets under `/usr/share/plasma/plasmoids/luisbocanegra.panel.colorizer/contents/ui/presets/`. |
| Papirus icon theme | https://github.com/PapirusDevelopmentTeam/papirus-icon-theme | GPL-3.0 | Installed; base for icon overlay ideas |
| Bibata cursors | https://github.com/ful1e5/Bibata_Cursor | GPL-3.0 | Installed (`Bibata-Modern-Ice`) |
| Inter font | https://rsms.me/inter/ | SIL OFL 1.1 | Installed (`inter-font`) |
| KDE Look-and-Feel docs | https://develop.kde.org/docs/plasma/theme/look-and-feel/ | docs | Package structure, `contents/defaults`, `contents/layouts` |
| KDE Store (for inspiration only) | https://store.kde.org/ | varies | e.g. "MacSury", "Utterly Round", "Layan", "Colloid" |

## Local assets included
- `src/assets/logos/cachyos.svg` — copied from the system CachyOS icon theme (`/usr/share/icons/cachyos.svg`), also `cachyos-256.png` rendered from it. CachyOS logo is property of the CachyOS project; used here for a personal, unofficial theme.
- `src/assets/logos/archlinux-logo-dark-scalable.svg`, `archlinux-logo-light-scalable.svg` — downloaded from https://archlinux.org/static/logos/ (Arch Linux trademark policy applies; personal/unofficial use).
- `src/look-and-feel/*/contents/layouts/org.kde.plasma.desktop-layout.js` — starter derived from the CachyOS default layout (`/usr/share/plasma/look-and-feel/org.cachyos.desktop/...`, GPL-2.0-or-later, CachyOS Team). Replace/evolve it as needed.
