#!/bin/bash
# set -xe
ls /usr/bin/ | sort | dmenu -p "Run:" | xargs alacritty -e &
