#!/usr/bin/env bash
# set -xe

DIRS=(
    ".local/bin\n"
    ".local/share\n"
    ".local/state\n"
    ".config/dunst\n"
    ".config/dmenu\n"
    ".config/dwm\n"
    ".config/feh\n"
    ".config/picom\n"
    ".config/rofi\n"
    ".config/st\n"
    ".config/suckless\n"
    ".config/zsh\n"
    "Videos\n"
    "Games\n"
    ".dotfiles\n"
    "Drawings\n"
    "gits\n"
    ".dotfiles/.config/nvim\n"
    ".dotfiles/.local/bin/scripts\n"
)

CHOICE=$(echo -e "${DIRS[@]}" | tr -d ' ' | fzf)
if [[ -z $CHOICE ]]; then
    exit 0
fi

cd $HOME/$CHOICE

$SHELL
