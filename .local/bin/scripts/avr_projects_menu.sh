#!/usr/bin/env bash
# set -xe

# Shows all arduino projects in a list and send the compiled program to your 
# Arduino
# Select an arduino program and press ENTER

# Code
DIR="$HOME/Programming/Arduino"

PORT=$(echo $AVR_PORT)
FQBN=$(echo $AVR_FQBN)

OPTIONS=$(ls $DIR | tr -d ' ')

ROFICMD="rofi -show drun -no-history -matching prefix -drun-match-fields name -no-tokenize"
MENU_COMMAND="$ROFICMD -i -dmenu -p Select:"

SKETCH=$(printf "${OPTIONS}\\n" | sort | $MENU_COMMAND)

CMP_CMD="arduino-cli compile --fqbn $FQBN $DIR/$SKETCH/$SKETCH.ino"
RUN_CMD="arduino-cli upload -p $PORT -b $FQBN $DIR/$SKETCH"

if [[ -n "$1" && "$1" == "--debug" ]]; then
    $CMP_CMD &> "$DIR"/"$SKETCH"/debug-compile.txt
    $RUN_CMD &> "$DIR"/"$SKETCH"/debug-upload.txt
else 
    $CMP_CMD &> /dev/null
    $RUN_CMD &> /dev/null
fi
