#!/usr/bin/env bash
# set -xe

# Shows a list of emojis
# Enter:       Automatically paste the emoji
# Enter+Shift: Shows menu to choose an action
# Alt+1:       Copy the selected emoji in clipboard

# Code
ROFICMD="rofi -no-history -matching prefix -drun-match-fields name -no-tokenize"
$ROFICMD -i -modi emoji -show emoji
