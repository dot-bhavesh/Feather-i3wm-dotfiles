#!/usr/bin/env bash
POLYBAR_DIR="$HOME/.config/i3/polybar"
CURRENT_THEME_FILE="$POLYBAR_DIR/.current_theme"
if [ -d "$HOME/Wallpaper" ]; then WALLPAPER_DIR="$HOME/Wallpaper"; elif [ -d "$HOME/i3wm-setup/Wallpaper" ]; then WALLPAPER_DIR="$HOME/i3wm-setup/Wallpaper"; else WALLPAPER_DIR="$HOME/Feather-i3wm-dotfiles/Wallpaper"; fi
if [ -f "$CURRENT_THEME_FILE" ]; then THEME=$(tr -d " \n\r" < "$CURRENT_THEME_FILE" | tr "[:upper:]" "[:lower:]"); else THEME="blue"; fi
THEME_FOLDER="$WALLPAPER_DIR/$THEME"
[ ! -d "$THEME_FOLDER" ] && THEME_FOLDER="$WALLPAPER_DIR"
RANDOM_WALLPAPER=$(find "$THEME_FOLDER" -maxdepth 2 -type f \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.jpeg" -o -iname "*.webp" \) | shuf -n 1)
[ -n "$RANDOM_WALLPAPER" ] && feh --bg-fill "$RANDOM_WALLPAPER"
