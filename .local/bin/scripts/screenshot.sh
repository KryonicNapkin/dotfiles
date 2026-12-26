#!/usr/bin/env bash
set -xe

# Screenshot utility
# Select a type of screenshot and an action after taking the screenshot

# Code

ROFICMD="rofi -show drun -no-history -matching prefix -drun-match-fields name -no-tokenize"

DIR="$HOME/Pictures/Screenshots"
ACTIONS=(
    "Copy to the clipboard" 
    "Save to the file"
)
SCREENSHOT_TYPES=(
    "Area"
    "Window"
    "Desktop"
)
XCLIP="xclip -selection clip -t image/png -i"

SCREENSHOT_TYPE=$(printf "%s\n" "${SCREENSHOT_TYPES[@]}" | $ROFICMD -i -dmenu -p "Screenshot:")

if [[ -z $SCREENSHOT_TYPE ]]; then
    exit 0
fi

SELECTED_ACTION=$(printf "%s\n" "${ACTIONS[@]}" | $ROFICMD -i -dmenu -p "Action:")

if [[ -z $SELECTED_ACTION ]]; then
    exit 0
fi

if [[ $SELECTED_ACTION == "${ACTIONS[1]}" ]]; then
    FILE="$(rofi -i -dmenu -p "Filename(with .png):")"
fi

case "$SCREENSHOT_TYPE" in
    "Area")
        if [[ $SELECTED_ACTION == "${ACTIONS[0]}" ]]; then maim -s | $XCLIP; else maim -s "$DIR/$FILE"; fi
        ;;
    "Window")
        CURRENT_DESKTOP=$(xdotool get_desktop)
        WINDOW=$(wmctrl -lp | awk '{$2=$3=$4=""; print $0}' | rofi -i -dmenu -p "Select a window:")
        WIN_DESKTOP=$(wmctrl -l | grep $(echo "$WINDOW" | awk '{print $1}') | awk '{print $2}')
        WIN_ID=$(printf "%d\n" $(echo $WINDOW | awk '{print $1}'))

        xdotool set_desktop $WIN_DESKTOP
        sleep 0.1s
        if [[ $SELECTED_ACTION == "${ACTIONS[0]}" ]]; then maim -q -i $WIN_ID | $XCLIP; else maim -q -i $WIN_ID "$DIR/$FILE"; fi
        sleep 0.1s
        xdotool set_desktop $CURRENT_DESKTOP
        ;;
    "Desktop")
        if [[ $SELECTED_ACTION == "${ACTIONS[0]}" ]]; then maim -u | $XCLIP; else maim -u "$DIR/$FILE"; fi
        ;;
    *)
        exit 0
        ;;
esac
