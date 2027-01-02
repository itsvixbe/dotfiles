#!/bin/sh

run() {
  if ! pgrep -f "$1" > /dev/null; then
    "$@" &
  fi
}

run steam &
run discord &
xrandr --output HDMI-0 --primary --mode 1920x1080 --pos 1920x0 --rotate normal --rate 180.01 --output DP-0 --off --output DP-1 --off --output DP-2 --mode 1920x1080 --pos 0x0 --rotate normal --rate 60.00 --output DP-3 --off --output DP-4 --off --output DP-5 --off &
run ~/.fehbg &
run udiskie -a -T &
#run blueman-applet &
#run flameshot &
#run nm-applet &
# run cachy-update --tray &
# picom & # Dropping frames, temporary fix is commenting
