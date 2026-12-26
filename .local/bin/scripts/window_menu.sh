#!/usr/bin/env bash
# set -xe

# Shows a list of all currently opened windows on all workspaces
# Select an window and it will automaticaly go to the workscape

# Code
ROFICMD="rofi -show drun -no-history -matching prefix -drun-match-fields name -no-tokenize"

WIN="$(wmctrl -l | sort | $ROFICMD -i -dmenu -p "Window:" "$@" | cut -d ' ' -f 1)"

if [[ -n "$WIN" ]]; then 
    wmctrl -ia "$WIN"
fi
