# Icons (optional)

Base icon theme is **Papirus-Dark** (dark) / **Papirus-Light** (light), already installed.
If you want custom CachyTahoe icons, create an **overlay** theme here:
`src/icons/org.cachytahoe.icons/` with `index.theme` (`Inherits=Papirus-Dark`) plus only the changed icons
(e.g. `places/folder.svg`, `apps/` extras). `scripts/install.sh` copies any folder here that contains
`index.theme` into `~/.local/share/icons/`.

Do not copy Apple icons. Keep icon work optional/minimal (folder accent colours are a good start).
