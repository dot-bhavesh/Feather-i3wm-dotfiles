#!/bin/bash

# Path to state file created by theme switcher
THEME_STATE_FILE="$HOME/.config/i3/polybar/.current_theme"

# Read current theme, default to 'blue' if file doesn't exist yet
if [ -f "$THEME_STATE_FILE" ]; then
    current_theme=$(cat "$THEME_STATE_FILE" | tr -d ' \n\r' | tr '[:upper:]' '[:lower:]')
else
    current_theme="blue"
fi

# Set wallpaper directory dynamically based on active theme
WALLPAPER_DIR="/home/bhavesh/Desktop/Everything/Wallpaper/$current_theme"

# Fallback if theme folder doesn't exist
[ ! -d "$WALLPAPER_DIR" ] && WALLPAPER_DIR="/home/bhavesh/Desktop/Everything/Wallpaper"

# Move into the wallpaper directory to process files cleanly
cd "$WALLPAPER_DIR" || exit 1

# Feed Rofi a formatted list containing filenames and their respective image paths as thumbnails
SELECTION=$(for img in *.{jpg,jpeg,png,webp,gif}; do
    [ -f "$img" ] && echo -en "$img\0icon\x1f$WALLPAPER_DIR/$img\n"
done | rofi -dmenu -i -p "Search $current_theme wallpapers..." \
    -theme-str '
        @import "~/.config/rofi/colors.rasi"
        window {
            width: 780px;
	    height: 315px;
            border-radius: 12px;
	    location: center;
	    y-offset: 218px;
            background-color: @bg;
            border: 2px;
            border-color: @border-blue;
        }
        mainbox {
            padding: 20px;
            spacing: 16px;
            orientation: vertical;
            children: [ "inputbar", "listview" ];
        }
        inputbar {
            background-color: @surface;
            border: 1px;
            border-color: @border-blue;
            border-radius: 8px;
            padding: 5px 12px;
            children: [ "entry" ];
        }
        entry {
            text-color: @text-main;
            placeholder: "Search wallpapers...";
            placeholder-color: @text-mute;
            vertical-align: 0.5;
        }
        listview {
            columns: 3;
            lines: 1;
            spacing: 16px;
            fixed-height: true;
            fixed-columns: true;
        }
        element {
            orientation: vertical;
            padding: 12px;
            border: 1px;
            border-color: @border-blue;
            border-radius: 8px;
            background-color: @surface;
        }
        element selected.normal {
            background-color: @selected-bg;
            border-color: @border-blue;
        }
        element-icon {
            size: 130px;
            horizontal-align: 0.5;
            margin: 0px 0px 10px 0px;
        }
        element-text {
            horizontal-align: 0.5;
            vertical-align: 0.5;
            padding: 6px;
            border: 1px;
            border-color: @border-blue;
            border-radius: 6px;
            background-color: @bg;
            text-color: @text-main;
        }
    ')

# Set wallpaper if a selection was made
if [ -n "$SELECTION" ]; then
    feh --bg-fill "$WALLPAPER_DIR/$SELECTION"
fi