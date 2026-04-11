#!/bin/bash

# Debugging
# set -xe

# Imports
. ~/.local/share/univ/vars

# Variables

# Start of Code
win="$(wmctrl -l | sort | $dmdpy "Window list:" "$@" | cut -d ' ' -f 1)"

if [[ -n "$win" ]]; then 
    wmctrl -ia "$win"
fi

# End of Code
