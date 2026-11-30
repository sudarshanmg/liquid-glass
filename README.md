<p align="center">
  <img src="assets/banner.jpg" alt="Not Apple, hand-lettered on the lock screen" width="100%">
</p>

<h1 align="center">Editorial Mono</h1>

<p align="center">
  A Hyprland desktop built around one idea: a single light that follows your pointer,<br>
  caught by liquid glass on every edge.
</p>

<p align="center">
  <b>Now with true liquid glass:</b> real refraction and colour dispersion, not just blur.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Hyprland-Lua_config-58E1FF?style=flat-square&labelColor=0b0b0e" alt="Hyprland">
  <img src="https://img.shields.io/badge/Quickshell-QML-ededea?style=flat-square&labelColor=0b0b0e" alt="Quickshell">
  <img src="https://img.shields.io/badge/kitty-slang_shaders-ffb37a?style=flat-square&labelColor=0b0b0e" alt="kitty">
  <img src="https://img.shields.io/badge/liquid_glass-real_refraction-c28bff?style=flat-square&labelColor=0b0b0e" alt="True liquid glass: real refraction">
  <img src="https://img.shields.io/badge/license-MIT-7ea2ff?style=flat-square&labelColor=0b0b0e" alt="MIT license">
  <a href="https://www.buymeacoffee.com/sudarshanmg"><img src="https://img.shields.io/badge/buy_me_a_coffee-support-5F7FFF?style=flat-square&labelColor=0b0b0e&logo=buymeacoffee&logoColor=white" alt="Buy me a coffee"></a>
</p>

<p align="center">
  <a href="https://www.buymeacoffee.com/sudarshanmg"><img src="assets/buy-me-a-coffee.svg" alt="Buy me a coffee" width="320"></a>
</p>

<p align="center">
  <img src="assets/desktop.jpg" alt="The desktop: kitty and btop with the capsule dock" width="100%">
</p>


---

## The tour

### True liquid glass

Most "glass" desktops are blur and a tint. Here the glass actually **refracts**: at the rim of every glass surface, whatever is behind it is pulled in from just past the edge, bent and compressed, and split into colour fringes, the way light behaves through the edge of a thick drop of water.

<p align="center"><img src="assets/refraction-closeup.gif" alt="Close-up: btop's text bending into the rim of the launcher as it rises" width="720"></p>
<p align="center"><sub>2× close-up: btop's <code>gpu-totals</code> line bending into the launcher's rim as it rises.</sub></p>

- **The dock** bends the wallpaper behind it, including a gentle magnification through the middle.
- **The launcher, the open dock panel, notifications and the volume dial** float over your windows, so they bend a live capture of the screen at their rim. The capture only runs while one of them is on screen, and it only ever samples outside the shape, so the glass never refracts its own reflection.
- **The lock screen's capsule** bends the blurred wallpaper behind it.

### The capsule

The bar is a single glass capsule at the bottom of the screen, refracting the wallpaper behind it like a drop of water. Hover and it grows to show CPU, memory and network in a marquee; click and it opens into a clear glass panel whose rim bends the windows behind it. Width and height ride one spring, so it never stretches in one direction first.

<p align="center"><img src="assets/capsule.gif" alt="The capsule peeking on hover and opening on click" width="760"></p>

<table>
  <tr>
    <td width="50%"><img src="assets/capsule-peek.png" alt="The capsule peeking"></td>
    <td width="50%"><img src="assets/dock-panel.jpg" alt="The open dock panel"></td>
  </tr>
  <tr>
    <td align="center"><sub>Peek: live stats on hover</sub></td>
    <td align="center"><sub>Open: clock, Wi-Fi throughput, system, media, sliders, missed notifications</sub></td>
  </tr>
</table>

### Spotlight

<kbd>Super</kbd> + <kbd>Space</kbd> lifts the capsule off the dock and springs it to the middle of the screen, where it opens into the launcher. <kbd>Esc</kbd> sends it back down.

<p align="center"><img src="assets/spotlight.gif" alt="The capsule rising into the launcher" width="640"></p>

### Light on every edge

Every window and panel has a thin prismatic edge (ice blue, white, warm) drawn by a fragment shader. There is one light for the whole desktop, and on the focused window it follows your pointer.

<p align="center"><img src="assets/edge-light.gif" alt="The window edge light following the pointer" width="560"></p>

### A cursor that pours

kitty runs a custom slang shader: hold a key and the block cursor stretches into a liquid bridge from where you started; let go and it springs back together.

<p align="center"><img src="assets/liquid-cursor.gif" alt="The kitty cursor stretching while a key is held" width="700"></p>

### A dial for the knob

Turn the volume knob on your keyboard and a glass dial appears in the middle of the screen, its arc springing like the real thing. Above 100% a second, accent-coloured arc runs over the ring.

<p align="center"><img src="assets/volume-knob.gif" alt="The volume dial springing up and back down" width="240"></p>

### Notifications, set like headlines

One notification at a time, top centre, in large light type on a glass slip. Anything else waits as chips underneath, so a new arrival never replaces what you're reading. Critical ones take the slip at once and turn the edge warm. Whatever times out waits under *Missed* in the dock panel.

<p align="center"><img src="assets/notifications.gif" alt="Notifications arriving as a slip with waiting chips" width="760"></p>

### A lock screen that signs itself

The lock screen is Quickshell too. A hand-drawn "Not Apple" writes itself stroke by stroke, a prism glint runs along the ink, and the password field is the dock capsule, right where the dock lives. The lettering is four hand-made SVG strokes, not a font.

<p align="center"><img src="assets/lock.gif" alt="Not Apple writing itself on the lock screen" width="880"></p>

### Control Center

A bento home with live tiles: theme presets, quick controls, system, notifications. Sections slide in place.

<p align="center"><img src="assets/control-center.jpg" alt="The Control Center bento home" width="100%"></p>

---

## What's inside

| | |
|---|---|
| **Compositor** | Hyprland, Lua config, spring animations, blur |
| **Glass** | GLSL shaders: pointer-following prism edge light, droplet lighting, and real refraction with colour dispersion |
| **Shell** | [Quickshell](https://quickshell.org) (QML): dock, launcher, notifications, volume dial, Control Center, lock screen |
| **Terminal** | kitty, translucent and blurred, liquid-cursor shader, Geist Mono |
| **Prompt** | Starship, two lines, follows the theme |
| **System monitor** | btop, recoloured from the active theme: hairline boxes, ice-blue meters, graphs that run cool to warm |
| **Fonts** | [Geist and Geist Mono](https://vercel.com/font) (bundled) |
| **Icons** | [Lucide](https://lucide.dev) (bundled) |
| **Idle and lock** | hypridle → Quickshell lock, with hyprlock as an automatic fallback |
| **Wallpaper** | [awww](https://github.com/LGFae/awww) |

### Themes

Presets live in `quickshell/themes/presets/`, and one JSON restyles everything: the shell, Hyprland borders and rounding, kitty's colours and options, btop, hyprlock and the prompt. Switch from Control Center → Appearance.

- **Editorial Mono**: the one in these pictures
- **Gruvbox Material**: warm, with the classic bar and pull-down shade
- **Material You**: colours from your wallpaper

---

## Install

> [!NOTE]
> Built and tested on Arch Linux. It expects a Hyprland version with the Lua config.

**Requirements:** `hyprland` `quickshell` `kitty` `starship` `awww` `hypridle` `hyprlock` `grim` `slurp` `wl-clipboard` `wf-recorder` `jq` `brightnessctl` `btop` `python`

```sh
git clone https://github.com/sudarshanmg/liquid-glass.git
cd liquid-glass
./install.sh
```

The script backs up your existing `quickshell`, `hypr` and `kitty` configs to `~/.config/liquid-glass-backup-<date>`, copies these in, installs the bundled fonts and the recording scripts, and tells you the few things left to do (monitors, a line for `.bashrc`, a wallpaper).

---

## Keys

| Keys | Does |
|---|---|
| <kbd>Super</kbd> <kbd>Space</kbd> | Spotlight launcher (type `>` to run a command) |
| <kbd>Super</kbd> <kbd>I</kbd> | Control Center |
| <kbd>Super</kbd> <kbd>L</kbd> | Lock |
| <kbd>Super</kbd> <kbd>Q</kbd> | Terminal |
| <kbd>Super</kbd> <kbd>C</kbd> | Close window |
| <kbd>Super</kbd> <kbd>E</kbd> | File manager |
| <kbd>Super</kbd> <kbd>V</kbd> | Toggle floating |
| <kbd>Super</kbd> <kbd>P</kbd> | Screenshot a region to the clipboard (<kbd>Esc</kbd> for the whole screen) |
| <kbd>Super</kbd> <kbd>R</kbd> | Record a region (again to stop) |
| <kbd>Super</kbd> <kbd>Shift</kbd> <kbd>R</kbd> | Record the screen (again to stop) |
| <kbd>Super</kbd> <kbd>1</kbd>…<kbd>0</kbd> | Workspaces (<kbd>Shift</kbd> to move the window) |
| <kbd>Super</kbd> <kbd>S</kbd> | Scratchpad |

---

## Performance

Measured per process on Intel Iris Xe:

| | Shell GPU |
|---|---|
| Idle, everything on screen (edge light, dock refraction) | about 0.3–2% |
| Dock animating | about 1.7% |
| Launcher or dock panel open (live refraction) | about 5–6%, only while open |

The liquid cursor only renders while the cursor moves. The most expensive part of the desktop is Hyprland blurring behind the translucent terminal.

## Layout

```
quickshell/       the shell (shell.qml), Control Center, lock screen, themes
  dock/           the capsule and its panel
  launcher/       spotlight
  notifications/  the slip, chips and missed list
  lock/           lock screen and the hand-drawn lettering
  components/     shared pieces, including the chrome-edge shader
  themes/         presets, kitty shaders, starship prompts
hypr/             Hyprland (Lua modules), hypridle, hyprlock fallback
kitty/            kitty.conf
btop/             btop theme (regenerated whenever you switch presets)
bin/              screen-recording scripts
```

## Support

If liquid-glass made your desktop a little nicer, a coffee keeps the next features coming: light mode, a matching Firefox theme, and real refraction through the glass.

<p align="center">
  <a href="https://www.buymeacoffee.com/sudarshanmg"><img src="assets/buy-me-a-coffee.svg" alt="Buy me a coffee" width="320"></a>
</p>

## Credits

- Wallpaper in the screenshots: Spider-Punk artwork from *Spider-Man: Across the Spider-Verse* (© Sony Pictures / Marvel), not included
- [Quickshell](https://quickshell.org) and [Hyprland](https://hyprland.org)
- [Geist](https://github.com/vercel/geist-font) (SIL OFL 1.1) and [Lucide](https://lucide.dev) (ISC)

"Not Apple" is a joke, not an affiliation. Licensed under MIT; see [LICENSE](LICENSE).
