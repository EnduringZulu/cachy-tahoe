# Panel Colorizer presets (optional)

Widget: `luisbocanegra.panel.colorizer` (already added to the user's bottom panel: containment 23, applet id 49;
current preset "Fake Floating").

- Built-in presets (35): `/usr/share/plasma/plasmoids/luisbocanegra.panel.colorizer/contents/ui/presets/<Name>/settings.json`
- Preset file shape: `{"globalSettings": { ... }}` (full Panel Colorizer config JSON).
- To create a custom "CachyTahoe Glass" preset: copy a built-in `settings.json`, tweak colours
  (CachyTahoe teal `#16E0B8`, dark graphite `#1B2229`, alpha/blur, radius), save it here as
  `CachyTahoe-Glass/settings.json`.
- Applying to the live panel: write the applet's config keys `globalSettings` (JSON string) and `lastPreset`
  via Plasma scripting:
  `qdbus6 org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript '<js>'`
  (find widget id 49, call `writeConfig("globalSettings", ...)`), then
  `systemctl --user restart plasma-plasmashell.service`.
- Do not edit the user's applet config silently; ship presets + instructions and ask before changing the live panel.
