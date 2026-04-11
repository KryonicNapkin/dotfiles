#!/usr/bin/env bash

# Add dir to comdirs.sh script

# set -xe

if [[ ! -d $1 || ! -e $1 ]]; then
    echo "$1 is not a valid directory"
    exit 1
fi

DIR=$(realpath $1 | cut -d/ -f4-)
echo -n "Are you sure to add $DIR to the list of common directories [yn]: "
read CHOICE
case "$CHOICE" in
    'y')
        sed -i '/^)/i \    "'$DIR'\\n"' ~/.local/bin/scripts/misc/comdirs.sh
        echo "Added $DIR to the comdirs.sh script"
        ;;

    'n')
        ;;
    *)
        exit 1
        ;;
esac
