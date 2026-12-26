#!/usr/bin/env bash
# set -xe

# This program will show you an example sentence of the word that you've typed
# Type an english word

# Code

ROFICMD="rofi -show drun -no-history -matching prefix -drun-match-fields name -no-tokenize"
WORD=$(:| $ROFICMD -i -dmenu -p "Enter english word:")

xdg-open "https://sentence.yourdictionary.com/$WORD"
