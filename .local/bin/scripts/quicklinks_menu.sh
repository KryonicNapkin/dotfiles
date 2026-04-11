#!/usr/bin/env bash
# set -xe

# Displays avaible quicklinks to choose from to open in default browser
# Select a quicklink

# Code
FILENAME="$HOME/.local/bin/scripts/quicklinks.txt"
NAME=$(cat $FILENAME | awk -F '-' '{print $1}' | rofi -i -dmenu -p "Open in ${BROWSER}:")

if [[ -z $NAME ]]; then
    exit 0
fi

LINK=$(grep "${NAME}" $FILENAME | awk -F '-' '{print $2}')

xdg-open $LINK
