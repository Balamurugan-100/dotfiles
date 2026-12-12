#!/usr/bin/env bash
set -euo pipefail

WALL_DIR="${HOME}/Pictures/wallpapers"
CONF="${HOME}/.config/hypr/hyprpaper.conf"

if [ ! -d "$WALL_DIR" ]; then
  notify-send -a "Wallpaper" "Wallpaper folder not found" "$WALL_DIR"
  exit 1
fi

mapfile -t files < <(find "$WALL_DIR" -maxdepth 1 -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) | sort)
if [ "${#files[@]}" -eq 0 ]; then
  notify-send -a "Wallpaper" "No wallpapers found" "$WALL_DIR"
  exit 1
fi

choice=$(printf '%s\n' "${files[@]}" | vicinae dmenu --navigation-title "Wallpapers" --placeholder "Pick a wallpaper" --no-section) || exit 0

img="$choice"
hyprctl hyprpaper wallpaper ",$img" >/dev/null 2>&1 || true

if [ -f "$CONF" ]; then
  tmp=$(mktemp)
  sed "s|^[[:space:]]*path[[:space:]]*=.*|    path = $img|" "$CONF" > "$tmp"
  mv "$tmp" "$CONF"
fi
