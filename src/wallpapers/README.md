# Wallpapers

Put **original** CachyTahoe wallpapers here (PNG/JPG, 3440x1440 or 3840x2160).
`scripts/install.sh` copies all `*.png|jpg|jpeg|webp` from this folder to
`~/.local/share/wallpapers/cachytahoe/`.

Ideas: deep graphite/teal gradients, soft abstract meshes, subtle grid/noise, CachyOS logo watermark.
**Do not** use Apple wallpapers or copy Apple's shapes/logo. Generate with ImageMagick (`magick`) or SVG.

Reference from `contents/defaults` via `[Wallpaper] Image=<name>` — verify how Plasma resolves
`~/.local/share/wallpapers/<name>` after install (the folder name under `~/.local/share/wallpapers/` is
what Plasma uses as Image id; `cachytahoe` may need a `cachytahoe/` wallpaper package with `metadata.desktop`
or simply set the full path). Confirm by applying and checking `plasma-apply-wallpaperimage`.
