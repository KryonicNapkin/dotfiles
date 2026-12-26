#!/usr/bin/env bash

set -xe

kblayout=$(setxkbmap -query | grep layout | awk '{print $2}')
en_layout_binds="group_keybinds = \[\"1\", \"2\", \"3\", \"4\", \"5\", \"6\", \"7\", \"8\", \"9\", \"0\"\]"
sk_layout_binds="group_keybinds = \[\"+\", \"ľ\", \"š\", \"č\", \"ť\", \"ž\", \"ý\", \"á\", \"í\", \"é\"\]"

config_file="/home/oizero/.config/qtile/config.py"

if [[ $kblayout == "sk" ]]; then
    sed -i "s/$en_layout_binds/$sk_layout_binds/g" $config_file 
elif [[ $kblayout == "us" ]]; then
    sed -i "s/$sk_layout_binds/$en_layout_binds/g" $config_file
else 
    exit
fi

# qtile cmd-obj -o cmd -f reload_config
