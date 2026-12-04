#!/usr/bin/env bash
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

POLYBAR_DIR="$HOME/.config/i3/polybar"
THEMES_DIR="$POLYBAR_DIR/themes"
WALLPAPER_SCRIPT="$POLYBAR_DIR/scripts/select_wallpaper.sh"
COLORS_FILE="$POLYBAR_DIR/colors.ini"

get_color() {
  local key=$1
  local val
  val=$(grep -m1 "^[[:space:]]*$key" "$COLORS_FILE" 2>/dev/null | cut -d'=' -f2 | tr -d '[:space:]')
  echo "${val:-$2}"
}

TEMP_BG=$(get_color "bg-pill" "#1e1e2e")
TEMP_BORDER=$(get_color "theme-border" "#b4befe")
TEMP_FG=$(get_color "fg-main" "#ded285")
TEMP_DIM=$(get_color "fg-dim" "#565869")

options="Blue       <span foreground='#b4befe'>●</span> <span foreground='#89b4fa'>●</span> <span foreground='#74c7ec'>●</span>
Evergreen  <span foreground='#a3be8c'>●</span> <span foreground='#8fbcbb'>●</span> <span foreground='#ebcb8b'>●</span>
Monochrome <span foreground='#d8dee9'>●</span> <span foreground='#4c566a'>●</span> <span foreground='#2e3440'>●</span>
Rose-Pine  <span foreground='#ebbcba'>●</span> <span foreground='#9ccfd8'>●</span> <span foreground='#31748f'>●</span>
Catppuccin <span foreground='#cba6f7'>●</span> <span foreground='#f5c2e7'>●</span> <span foreground='#89b4fa'>●</span>
Groovebox  <span foreground='#fabd2f'>●</span> <span foreground='#b8bb26'>●</span> <span foreground='#fe8019'>●</span>"

chosen=$(echo -e "$options" | rofi -dmenu -i -p "" -markup-rows \
  -theme-str "
        window {
            width: 680px;
            height: 190px;
            location: center;
            y-offset: 280px;
            border-radius: 12px;
            background-color: ${TEMP_BG}f2;
            border: 2px;
            border-color: ${TEMP_BORDER};
        }
        mainbox {
            padding: 24px;
            spacing: 16px;
            children: [ \"listview\" ];
        }
        listview {
            columns: 3;
            lines: 2;
            spacing: 14px;
            fixed-height: true;
            fixed-columns: true;
        }
        element {
            padding: 16px 20px;
            border: 1px;
            border-color: ${TEMP_BORDER};
            border-radius: 8px;
            background-color: ${TEMP_DIM}22;
            text-color: ${TEMP_FG};
            orientation: horizontal;
            children: [ \"element-text\" ];
        }
        element-text {
            background-color: transparent;
            text-color: inherit;
            vertical-align: 0.5;
            horizontal-align: 0.5;
        }
        element selected.normal {
            background-color: ${TEMP_BORDER}44;
            border: 1px;
            border-color: ${TEMP_BORDER};
            text-color: #ffffff;
        }
    ")

theme_name=$(echo "$chosen" | awk '{print $1}' | tr '[:upper:]' '[:lower:]')

if [ -n "$theme_name" ] && [ -d "$THEMES_DIR/$theme_name" ]; then
  # 1. Copy active theme colors.ini
  cp "$THEMES_DIR/$theme_name/colors.ini" "$COLORS_FILE"
  echo "$theme_name" >"$POLYBAR_DIR/.current_theme"

  BG_PILL=$(get_color "bg-pill" "#1e1e2e")
  FG_MAIN=$(get_color "fg-main" "#ded285")
  FG_DIM=$(get_color "fg-dim" "#565869")
  ACCENT_PINK=$(get_color "accent-pink" "#b4befe")
  ACCENT_PURPLE=$(get_color "accent-purple" "#b19cd9")
  ACCENT_ORANGE=$(get_color "accent-orange" "#fab387")
  ACCENT_GREEN=$(get_color "accent-green" "#a6e3a1")
  TRANSPARENT=$(get_color "transparent" "#00000000")
  BORDER_CLR=$(get_color "theme-border" "#b4befe")

  # 2. Update Rofi colors.rasi (95% opacity f2)
  cat <<EOF >~/.config/rofi/colors.rasi
* {
    bg:           ${BG_PILL}f2;
    surface:      ${FG_DIM}66;
    selected-bg:  ${ACCENT_PINK}88;
    border-blue:  ${BORDER_CLR};
    text-main:    ${FG_MAIN};
    text-mute:    ${FG_DIM};
}
EOF

  # 3. Update XFCE Terminal colors
  if ! pgrep -x "xfconfd" >/dev/null; then
    xfconfd &
    sleep 0.5
  fi

  xfconf-query -c xfce4-terminal -p /color-use-theme -s false --create -t bool
  xfconf-query -c xfce4-terminal -p /color-background -s "$BG_PILL" --create -t string
  xfconf-query -c xfce4-terminal -p /color-foreground -s "$FG_MAIN" --create -t string
  xfconf-query -c xfce4-terminal -p /color-cursor -s "$ACCENT_PINK" --create -t string
  xfconf-query -c xfce4-terminal -p /color-palette -s "$FG_DIM;$ACCENT_PINK;$ACCENT_GREEN;$ACCENT_ORANGE;$BORDER_CLR;$ACCENT_PURPLE;#94e2d5;$FG_MAIN;$FG_DIM;$ACCENT_PINK;$ACCENT_GREEN;$ACCENT_ORANGE;$BORDER_CLR;$ACCENT_PURPLE;#94e2d5;#ffffff" --create -t string

  # 4. Sync Cava gradient colors
  CAVA_CONFIG="$HOME/.config/cava/config"
  if [ -f "$CAVA_CONFIG" ]; then
    if [ "$theme_name" = "blue" ]; then
      sed -i "s/^gradient_color_1 = .*/gradient_color_1 = '#0077b6'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_2 = .*/gradient_color_2 = '#00b4d8'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_3 = .*/gradient_color_3 = '#48cae4'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_4 = .*/gradient_color_4 = '#f72585'/" "$CAVA_CONFIG"
    elif [ "$theme_name" = "evergreen" ]; then
      sed -i "s/^gradient_color_1 = .*/gradient_color_1 = '#2d4f3f'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_2 = .*/gradient_color_2 = '#4e8766'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_3 = .*/gradient_color_3 = '#a3be8c'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_4 = .*/gradient_color_4 = '#ebcb8b'/" "$CAVA_CONFIG"
    elif [ "$theme_name" = "monochrome" ]; then
      sed -i "s/^gradient_color_1 = .*/gradient_color_1 = '#3b4252'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_2 = .*/gradient_color_2 = '#4c566a'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_3 = .*/gradient_color_3 = '#d8dee9'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_4 = .*/gradient_color_4 = '#ffffff'/" "$CAVA_CONFIG"
    elif [ "$theme_name" = "rose-pine" ]; then
      sed -i "s/^gradient_color_1 = .*/gradient_color_1 = '#1f1d2e'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_2 = .*/gradient_color_2 = '#31748f'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_3 = .*/gradient_color_3 = '#9ccfd8'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_4 = .*/gradient_color_4 = '#ebbcba'/" "$CAVA_CONFIG"
    elif [ "$theme_name" = "catppuccin" ]; then
      sed -i "s/^gradient_color_1 = .*/gradient_color_1 = '#89b4fa'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_2 = .*/gradient_color_2 = '#74c7ec'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_3 = .*/gradient_color_3 = '#cba6f7'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_4 = .*/gradient_color_4 = '#f5c2e7'/" "$CAVA_CONFIG"
    elif [ "$theme_name" = "groovebox" ]; then
      sed -i "s/^gradient_color_1 = .*/gradient_color_1 = '#7c6f64'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_2 = .*/gradient_color_2 = '#bdae8b'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_3 = .*/gradient_color_3 = '#d5c4a1'/" "$CAVA_CONFIG"
      sed -i "s/^gradient_color_4 = .*/gradient_color_4 = '#ebdbb2'/" "$CAVA_CONFIG"
    fi
    killall -USR1 cava 2>/dev/null
  fi

  # 5. Sync Starship palette dynamically
  if [ -f "$HOME/.config/starship.toml" ]; then
    sed -i "s/^palette = .*/palette = \"$theme_name\"/" "$HOME/.config/starship.toml"
  fi

  # 6. Update i3 borders
  sed -i "s/client\.focused\s\+.*/client.focused             $BORDER_CLR $BG_PILL $BORDER_CLR $BORDER_CLR $BORDER_CLR/" ~/.config/i3/config
  sed -i "s/client\.focused_inactive\s\+.*/client.focused_inactive    $FG_DIM $BG_PILL $FG_DIM $FG_DIM $FG_DIM/" ~/.config/i3/config
  sed -i "s/client\.unfocused\s\+.*/client.unfocused           $FG_DIM $BG_PILL $FG_DIM $FG_DIM $FG_DIM/" ~/.config/i3/config

  # 7. Update Wallpaper
  if [ -x "$WALLPAPER_SCRIPT" ]; then
    "$WALLPAPER_SCRIPT" >/dev/null 2>&1 &
  elif [ -f "$WALLPAPER_SCRIPT" ]; then
    bash "$WALLPAPER_SCRIPT" >/dev/null 2>&1 &
  fi

  # 8. Reload i3 and explicitly relaunch Polybar to pick up new colors.ini
  i3-msg reload >/dev/null 2>&1
  sleep 0.3
  "$POLYBAR_DIR/launch.sh"

  # 9. Trigger prompt reload on interactive shells safely
  pkill -USR1 -f "bash$" 2>/dev/null || true
fi
