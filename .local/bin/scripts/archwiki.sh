#!/usr/bin/env bash
# set -xe

# Provied quick access to Archwiki pages
#
# Select a desired page of interest and it will automaticaly open your default
# browser

# Code
WIKIDIR="/usr/share/doc/arch-wiki/html/en/"
WIKIDOCS="$(find "$WIKIDIR" -iname "*.html")"

CHOICE=$(printf '%s\n' "${WIKIDOCS[@]}" |
    cut -d '/' -f8- |
    sed -e 's/_/ /g' -e 's/.html//g' |
    sort |
    rofi -i -dmenu -p "Page:" "$@") || exit 1

if [[ -n "$CHOICE" ]]; then
    ARTICLE=$(printf '%s\n' "${WIKIDIR}${CHOICE}.html" | sed 's/ /_/g')
    xdg-open "$ARTICLE"
fi
