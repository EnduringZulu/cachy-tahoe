# CachyTahoe — Design Vision

## One-liner
A calm, modern desktop that *feels* like modern macOS (rounded shapes, translucency, floating chrome,
soft shadows, restrained colours) while staying unmistakably **CachyOS/Arch**: CachyOS teal/cyan accents
and the CachyOS logo replace every Apple mark.

## Branding rules (hard)
- **No Apple marks**: no Apple logo, no "Think different"-style slogans, no SF Pro fonts, no Apple wallpapers.
- **Primary mark**: CachyOS logo (`src/assets/logos/cachyos.svg`, `cachyos-256.png`).
- **Secondary mark**: Arch Linux logo (`archlinux-logo-light-scalable.svg` for dark surfaces,
  `archlinux-logo-dark-scalable.svg` for light surfaces) — optional alternative for the launcher icon.
- Theme names: `CachyTahoe Dark` / `CachyTahoe Light` (package ids `org.cachytahoe.dark` / `org.cachytahoe.light`).
- Descriptions may say "macOS-inspired"; never "macOS theme" or "Apple".

## Colour palette (proposal — refine with real contrast checks)

### Dark
| Token | Hex | Use |
|---|---|---|
| Ink | `#10161C` | window background / deepest layer |
| Graphite | `#1B2229` | panels, header bars, sidebars |
| Slate | `#252F38` | elevated surfaces, cards, buttons |
| Hover | `#2E3A45` | hover state |
| Text | `#F2F6F8` | primary text |
| Muted | `#9AA7B2` | secondary text / disabled |
| Border | `#3A4753` | subtle outlines |
| Accent (Cachy Teal) | `#16E0B8` | selection, focus, highlights |
| Accent 2 (Cachy Cyan) | `#12B8E6` | gradients, links |
| Success | `#34C77B` | positive states (semantic only) |
| Warning | `#F5B544` | warnings (semantic only) |
| Danger | `#FF5F57` | destructive actions (semantic only) |

### Light
| Token | Hex | Use |
|---|---|---|
| Snow | `#F7FAFC` | window background |
| Mist | `#EDF2F6` | panels/sidebars |
| Cloud | `#E2E9EF` | elevated surfaces |
| Ink text | `#16202A` | primary text |
| Muted text | `#5A6875` | secondary text |
| Border | `#C9D4DD` | outlines |
| Accent | `#0FA88D` | selection/focus (darker teal for light bg) |
| Accent 2 | `#0C93BA` | gradients/links |

**Important:** Success/Warning/Danger colours above are for semantic UI states only. Do **not** build
oversized macOS "traffic-light" window buttons from them — the user rejected that style.

## Typography
- UI: **Inter** (already installed; 15 pt main/menu/toolbar, 13 pt small; keep user sizes by default).
- Fixed width: Hack (current) — optionally JetBrains Mono later; do not force-change without user OK.
- No SF Pro / Apple fonts.

## Shape & material language
- Rounded corners: windows 10–12 px; cards/buttons 8–10 px; pills for toggles.
- Translucency + blur for floating panels/docks and menus (KWin built-in blur + Panel Colorizer).
- Soft, low-contrast outlines (1 px) and gentle drop shadows; avoid hard black borders.
- Floating bottom panel/dock and/or top menu-bar-like panel; generous spacing; centred window titles are OK.
- Window buttons: normal size, restrained style — keep **Breeze default** decoration unless the user
  explicitly asks for Klassy presets; if Klassy is used, use compact outlined buttons (never `SmallCircle`).

## Components & where they live in Plasma
| Component | Mechanism | Location in repo |
|---|---|---|
| Global theme (Dark/Light) | Look-and-Feel package | `src/look-and-feel/org.cachytahoe.{dark,light}/` |
| Colour schemes | `.colors` file (`CachyTahoeDark`, `CachyTahoeLight`) | package `contents/color-schemes/` |
| Wallpapers | PNG/JPG, original designs | `src/wallpapers/` |
| Launcher icon | Kickoff widget `icon` setting → CachyOS logo path | layout js / `contents/defaults` |
| Panel style | Plasma panel + Panel Colorizer presets | `src/panel-colorizer/` |
| Window decoration | Breeze default (safe) or Klassy `.klpw` preset | `src/klassy/` |
| App style | Klassy (already installed) | defaults `widgetStyle=Klassy` |
| Icons | Papirus-Dark / Papirus-Light (installed); optional overlay theme later | `src/icons/` |
| Cursor | Bibata-Modern-Ice (installed) | `src/cursors/` |
| Login / boot | SDDM theme, Plymouth splash (optional, later) | `src/sddm/`, `src/plymouth/` |

## Layout ideas (optional, keep reversible)
1. **Default (safe):** keep the user's current single bottom panel (Panel Colorizer "Fake Floating").
2. **"Tahoe" layout (optional, via layout js or a script):** slim floating top bar (CachyOS launcher,
   title/global menu, tray, clock) + centred floating bottom dock with icons-only tasks.
   Only apply with explicit user consent — `plasma-apply-lookandfeel --resetLayout` resets panels.

## Tone
Minimal, airy, slightly translucent, high-quality rendering. Prefer a few consistent pieces over many
half-styled apps. When in doubt: restrained accent colour, rounded 10 px, blur on, no clutter.
