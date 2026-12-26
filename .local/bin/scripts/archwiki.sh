#!/usr/bin/env bash
# set -xe

# Provied quick access to Archwiki pages
#
# Select a desired page of interest and it will automaticaly open your default
# browser

# Code
WIKIDIR="/usr/share/doc/arch-wiki/html/en/"
WIKIDOCS="$(find "$WIKIDIR" -iname "*.html")"
ROFICMD="rofi -show drun -no-history -matching prefix -drun-match-fields name -no-tokenize"

CHOICE=$(printf '%s\n' "${WIKIDOCS[@]}" |
    cut -d '/' -f8- |
    sed -e 's/_/ /g' -e 's/.html//g' |
    sort |
    $ROFICMD -i -dmenu -p "Page:" "$@") || exit 1

if [[ -n "$CHOICE" ]]; then
    ARTICLE=$(printf '%s\n' "${WIKIDIR}${CHOICE}.html" | sed 's/ /_/g')
    xdg-open "$ARTICLE"
fi
