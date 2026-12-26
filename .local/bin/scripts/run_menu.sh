#!/usr/bin/env bash
# set -xe

# Run a program in /usr/bin
# Select a program to run

# Code
ROFICMD="rofi -show drun -no-history -matching prefix -drun-match-fields name -no-tokenize"
$ROFICMD -i
