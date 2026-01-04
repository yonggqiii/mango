#!/bin/bash

# === CONFIG ===
WALLPAPER_DIR="$HOME/Pictures/Wallpapers"
# SYMLINK_PATH="$HOME/.config/hypr/current_wallpaper"

cd "$WALLPAPER_DIR" || exit 1

# === handle spaces name
IFS=$'\n'

# === ICON-PREVIEW SELECTION WITH ROFI, SORTED BY NEWEST ===
SELECTED_WALL=$(for a in $(ls -t *.jpg *.png *.gif *.jpeg 2>/dev/null); do echo -en "$a\0icon\x1f$a\n"; done | rofi -dmenu -p "" -theme ~/.config/rofi/styles/wall.rasi)
[ -z "$SELECTED_WALL" ] && exit 1
SELECTED_PATH="$WALLPAPER_DIR/$SELECTED_WALL"

# === SET THEME ===

if [ -f ~/.local/state/mango/light ]; then
  wal -i "$SELECTED_PATH" -n -l --cols16
else
  wal -i "$SELECTED_PATH" -n --cols16 --contrast 3.5
fi


# === SET WALLPAPER ===
swww img "$SELECTED_PATH" --transition-type wipe --transition-fps 144 --transition-step 20

sleep .5

"$HOME/.config/mango/change_mango.py"

mmsg -d reload_config

walogram
