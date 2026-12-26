#!/usr/bin/env bash
# set -xe

# Shows man pages
# Select a man page to view in terminal

# Code
ROFICMD="rofi -show drun -no-history -matching prefix -drun-match-fields name -no-tokenize"

BOLD_CHOICE=$(man -k . | awk '{$3="-"; print $0}' | $ROFICMD -i -dmenu -p "Man:")

if [[ -z $BOLD_CHOICE ]]; then
    exit 0
fi

CHOICE=$(echo "$BOLD_CHOICE" | awk '{printf "%s%s", $1, $2}' | tr "(" "." | cut -f1 -d')')

alacritty -e man $CHOICE
