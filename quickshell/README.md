# Quickshell desktop shell

A Hyprland desktop shell written in QML on [Quickshell](https://quickshell.org):
bar, pull-down shade, app launcher, notifications, volume OSD and a Control
Center for settings. Colors, shape and type come from swappable theme presets.

## Requirements

- Hyprland (Lua config) and Quickshell 0.3+
- Python 3 (helper scripts)
- Fonts: Material Symbols Rounded, plus whatever the active preset names
  (JetBrainsMono Nerd Font, Iosevka Nerd Font, Roboto)
- Optional: `awww` for wallpapers, kitty, hyprlock

## Install

```sh
git clone <this repo> ~/.config/quickshell
```

In your Hyprland config:

```lua
hl.on("hyprland.start", function()
	hl.exec_cmd("qs -p " .. os.getenv("HOME") .. "/.config/quickshell/shell.qml")
end)
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("qs ipc call launcher toggle"))
hl.bind("SUPER + I", hl.dsp.exec_cmd("qs -p " .. os.getenv("HOME") .. "/.config/quickshell/ControlCenter.qml"))
```

Wallpapers are read from `~/.config/backgrounds/`.

## Themes

Pick one in **Control Center → Appearance → Theme**. Bundled presets:

| Preset | Look |
|---|---|
| `editorial-mono` | Near-black and off-white with one cool accent, hairlines, small corners |
| `gruvbox-material` | Warm amber on near-black, hard edges, neon glow |
| `material-you` | Tinted surfaces, large rounded shapes, accent from the wallpaper |

Your tweaks on top of a preset (accent, light/dark, font, roundness) are
saved to `theme.json`, which is not tracked by git.

### Making a theme

Copy a file in `themes/presets/`, rename it, and edit it. It appears in the
picker immediately. A preset defines:

- `name`, `description`
- `font`: default interface font
- `shape`: corner radii `[xs, sm, md, lg, xl]` in px
- `glow`: `{ enabled, spread, strength }`
- `surfaceTint`: 0–1, how much of the accent washes into the surfaces
- `dynamicColor`: start with the accent taken from the wallpaper
- `accents`, `defaultAccent`: the swatches offered in Appearance
- `dark`, `light`: every Material 3 color role, with `on` colors nested under `on`
- `terminal.dark` (and optionally `terminal.light`): kitty's 16 colors
- `kitty`: kitty options the theme owns, such as `font_family`, `background_opacity`,
  `background_image` and `tab_bar_style`
- `effects.chromeEdges`: glass edges that catch the light, on shell panels and
  controls (`components/ChromeEdge.qml`) and on app windows through a
  click-through overlay (`effects/EdgeLight.qml`). Both use
  `components/chromeedge.frag`; after editing it, rebuild with
  `/usr/lib/qt6/bin/qsb --glsl "100es,120,150" --hlsl 50 --msl 12 -o components/chromeedge.frag.qsb components/chromeedge.frag`

### Matching the rest of the desktop

Whenever the theme changes, `scripts/apply-theme.py` writes the resolved
palette to files other programs can include. It only writes into directories
that exist, and never over a file it didn't create.

| Program | Generated file | Hook it up |
|---|---|---|
| Hyprland | `~/.config/hypr/modules/theme_colors.lua` | `local ok, t = pcall(require, "modules.theme_colors")`, then read `t.primary`, `t.surface_variant`, `t.rounding`… Border colors and rounding are also applied live. |
| hyprlock | `~/.config/hypr/theme-colors.conf` | `source = ~/.config/hypr/theme-colors.conf`, then use `$primary`, `$on_surface`, `$outline`… |
| kitty | `~/.config/kitty/theme-colors.conf` | `include theme-colors.conf` as the **last** line of `kitty.conf`, so the theme's options win (reloaded live) |
