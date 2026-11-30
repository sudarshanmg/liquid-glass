#!/usr/bin/env bash
# Install liquid-glass (the Editorial Mono desktop): copies the configs into ~/.config (backing up
# anything already there), installs the bundled fonts and helper scripts,
# and points paths at your home directory.
set -euo pipefail

REPO="$(cd "$(dirname "$0")" && pwd)"
CFG="${XDG_CONFIG_HOME:-$HOME/.config}"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$CFG/liquid-glass-backup-$STAMP"

say()  { printf '\033[1m%s\033[0m\n' "$*"; }
warn() { printf '\033[33m%s\033[0m\n' "$*"; }

# ── Dependencies ────────────────────────────────────────────────────
say "Checking dependencies"
missing=()
for bin in Hyprland qs kitty starship awww hypridle hyprlock grim slurp wl-copy \
           wf-recorder jq wpctl brightnessctl btop python3 fc-cache; do
    command -v "$bin" >/dev/null 2>&1 || missing+=("$bin")
done
if ((${#missing[@]})); then
    warn "Not found: ${missing[*]}"
    warn "The shell runs without some of these, but the matching features won't."
fi

# ── Configs ─────────────────────────────────────────────────────────
say "Installing configs (existing ones go to $BACKUP)"
for dir in quickshell hypr kitty; do
    if [ -e "$CFG/$dir" ]; then
        mkdir -p "$BACKUP"
        mv "$CFG/$dir" "$BACKUP/$dir"
    fi
    cp -r "$REPO/$dir" "$CFG/$dir"
done

# kitty can't expand ~ in custom_shaders
sed -i "s#custom_shaders ~/#custom_shaders $HOME/#" "$CFG/kitty/theme-colors.conf"
chmod +x "$CFG/quickshell/scripts/"*.sh "$CFG/quickshell/scripts/"*.py 2>/dev/null || true

# ── Starship prompt (follows the active theme) ──────────────────────
mkdir -p "$CFG/starship"
cp "$REPO/quickshell/themes/starship/editorial-mono.toml" "$CFG/starship/theme.toml"

# ── btop theme ──────────────────────────────────────────────────────
mkdir -p "$CFG/btop/themes"
cp "$REPO/btop/themes/quickshell.theme" "$CFG/btop/themes/"
if [ -f "$CFG/btop/btop.conf" ]; then
    sed -i 's/^color_theme = .*/color_theme = "quickshell"/' "$CFG/btop/btop.conf"
else
    printf 'color_theme = "quickshell"\ntheme_background = false\ntruecolor = true\n' > "$CFG/btop/btop.conf"
fi

# ── Fonts and helper scripts ────────────────────────────────────────
say "Installing fonts and scripts"
mkdir -p "$HOME/.local/share/fonts/quickshell" "$HOME/.local/bin"
cp "$REPO"/quickshell/assets/fonts/*.ttf "$HOME/.local/share/fonts/quickshell/"
fc-cache -f "$HOME/.local/share/fonts/quickshell" >/dev/null 2>&1 || true
install -m 755 "$REPO"/bin/*.sh "$HOME/.local/bin/"

say "Done."
cat <<MSG

Next:
  1. Edit $CFG/hypr/modules/monitors.lua for your displays.
  2. Add this to ~/.bashrc, before 'eval "\$(starship init bash)"':
       [ -f "\$HOME/.config/starship/theme.toml" ] && export STARSHIP_CONFIG="\$HOME/.config/starship/theme.toml"
  3. Set a wallpaper:  awww img /path/to/wallpaper.jpg
  4. Log out and back in to Hyprland.

Your previous configs are in: $BACKUP
MSG
