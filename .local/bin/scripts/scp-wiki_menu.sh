#!/usr/bin/env bash
# set -xe

# Shows a list of all SCP entities and will open your default web browser
# with a appropriate document on the selected SCP entity
# Select a SCP 

# Code
FILENAME="$HOME/.local/bin/scripts/scp_entries.txt"
CHOICE=$(cat $FILENAME | rofi -i -dmenu -p "Select a SCP: " | grep -Eo "[0-9]{3,}")

if [[ -z $CHOICE ]]; then
    exit 0
fi

xdg-open https://scp-wiki.wikidot.com/scp-$CHOICE
