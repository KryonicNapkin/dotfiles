#!/usr/bin/env bash
# set -xe

# Shows all available applications
# Run specified application

# Code
ROFICMD="rofi -show drun -no-history -drun-match-fields name -no-tokenize"
$ROFICMD -i -show run
