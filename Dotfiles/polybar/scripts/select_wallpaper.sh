#!/usr/bin/env bash
POLYBAR_DIR="$HOME/.config/i3/polybar"
WALLPAPER_DIR="$HOME/Desktop/Everything/Wallpaper"
CURRENT_THEME_FILE="$POLYBAR_DIR/.current_theme"

if [ -f "$CURRENT_THEME_FILE" ]; then
  THEME=$(cat "$CURRENT_THEME_FILE" | tr -d ' \n\r' | tr '[:upper:]' '[:lower:]')
else
  THEME="blue"
fi

THEME_FOLDER="$WALLPAPER_DIR/$THEME"
[ ! -d "$THEME_FOLDER" ] && THEME_FOLDER="$WALLPAPER_DIR"

RANDOM_WALLPAPER=$(find "$THEME_FOLDER" -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.jpeg" \) | shuf -n 1)

if [ -n "$RANDOM_WALLPAPER" ]; then
  feh --bg-fill "$RANDOM_WALLPAPER"
fi
