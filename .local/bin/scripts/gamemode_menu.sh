#!/usr/bin/env bash
set -xe

# Displays avaible resolutions to choose from
# Select a specified resolution

# Code

ROFICMD="rofi -show drun -no-history -matching prefix -drun-match-fields name -no-tokenize"

MONITOR=$(xrandr | grep "primary" | awk '{print $1}')
CHOICE=$(xrandr | tail --lines=+3 | grep -E "[0-9]x[0-9]" \
    | awk '{print $1}' | $ROFICMD -i -dmenu -p "Select a mode: ")

if [[ -z $CHOICE ]]; then
    exit 0
fi

RATE=$(xrandr | tail --lines=+3 | grep -E "$CHOICE" \
    | awk '{for (i=2; i<=NF; i++) print $i}' | cut -f1 -d'.' | grep -E "[0-9]" \
    | $ROFICMD -i -dmenu -p "Select a refresh rate: ")

if [[ -z $RATE ]]; then
    exit 0
fi

xrandr --output $MONITOR --mode $CHOICE --rate $RATE
~/.fehbg
