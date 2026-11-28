#!/usr/bin/env bash

export LC_ALL=C.UTF-8

## Author : Aditya Shakya (adi1090x)
## Github : @adi1090x
#
## Rofi   : Power Menu

# Current Theme
dir="$HOME/.config/rofi"
theme='powermenu'

# CMDs
lastlogin="$(last $USER | head -n 1 | awk '{print $4, $5, $6, $7}')"
uptime="$(uptime -p | sed -e 's/up //g')"
host=$(hostname)

# Options (Icons only for the vertical bar)
logout=''
reboot=''
shutdown=''
# yes=' Yes'
# no=' No'

# Pass variables to rofi dmenu
run_rofi() {
    echo -e "$shutdown\n$reboot\n$logout" | rofi_cmd
}

# Rofi CMD
rofi_cmd() {
  rofi -dmenu \
    -p "$USER@$host" \
    -mesg " Last Login: $lastlogin •  Uptime: $uptime" \
    -theme ${dir}/${theme}.rasi
}

# Confirmation CMD (Commented out for instant execution)
# confirm_cmd() {
#     rofi -theme-str 'window {location: center; anchor: center; fullscreen: false; width: 350px;}' \
#         -theme-str 'mainbox {children: [ "message", "listview" ]; padding: 20px;}' \
#         -theme-str 'listview {columns: 2; lines: 1;}' \
#         -theme-str 'element {padding: 15px 10px;}' \
#         -theme-str 'element-text {font: "JetBrainsMono Nerd Font 12"; horizontal-align: 0.5;}' \
#         -theme-str 'textbox {horizontal-align: 0.5;}' \
#         -dmenu \
#         -p 'Confirmation' \
#         -mesg 'Are you Sure?' \
#         -theme ${dir}/${theme}.rasi
# }

# Ask for confirmation (Commented out)
# confirm_exit() {
#     echo -e "$yes\n$no" | confirm_cmd
# }

# Execute Command directly
run_cmd() {
  # selected="$(confirm_exit)"
  # if [[ "$selected" == "$yes" ]]; then
  if [[ $1 == '--shutdown' ]]; then
    systemctl poweroff
  elif [[ $1 == '--reboot' ]]; then
    systemctl reboot
  elif [[ $1 == '--logout' ]]; then
    if [[ "$DESKTOP_SESSION" == 'openbox' ]]; then
      openbox --exit
    elif [[ "$DESKTOP_SESSION" == 'bspwm' ]]; then
      bspc quit
    elif [[ "$DESKTOP_SESSION" == 'i3' || "$XDG_CURRENT_DESKTOP" == 'i3' ]]; then
      i3-msg exit
    elif [[ "$DESKTOP_SESSION" == 'plasma' ]]; then
      qdbus org.kde.ksmserver /KSMServer logout 0 0 0
    fi
  fi
  # else
  #     exit 0
  # fi
}

# Actions
chosen="$(run_rofi)"
case ${chosen} in
$logout)
  run_cmd --logout
  ;;
$shutdown)
  run_cmd --shutdown
  ;;
$reboot)
  run_cmd --reboot
  ;;

esac
