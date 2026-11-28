#!/bin/sh

# Force-terminate existing bar instances cleanly
killall -q polybar
sleep 0.2
killall -9 -q polybar 2>/dev/null

# Launch active Polybar pills detached and silenced
CONFIG="$HOME/.config/i3/polybar/config.ini"

nohup polybar -c "$CONFIG" left-pill >/dev/null 2>&1 &
nohup polybar -c "$CONFIG" center-pill >/dev/null 2>&1 &
# nohup polybar -c "$CONFIG" sys-pill >/dev/null 2>&1 &
nohup polybar -c "$CONFIG" right-pill >/dev/null 2>&1 &