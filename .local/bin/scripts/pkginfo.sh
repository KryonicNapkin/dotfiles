#!/usr/bin/env bash
# set -xe

# Displays information about a selected package
# Select a package

# Code
ROFICMD="rofi -show drun -no-history -matching prefix -drun-match-fields name -no-tokenize"

FILEPATH="/tmp/pkg_info_tmp.txt"
PACKAGE=$(pacman -Qq | $ROFICMD -i -dmenu -p "Package:")

if [[ -z $PACKAGE ]]; then
    exit 0
fi

pacman -Qi $PACKAGE > $FILEPATH

alacritty -e less $FILEPATH &
PID=$!

WINID=$(xdotool sleep 0.25 && xdotool getactivewindow)
xdotool key --window $WINID super+ctrl+f

wait $PID
rm -f $FILEPATH
