#!/usr/bin/env bash
# set -xe

# Powermenu
# Select an operation

# Code

ROFICMD="rofi -show drun -no-history -matching prefix -drun-match-fields name -no-tokenize"
OPTION=$(printf "Shutdown\\nReboot\\nLock\\nSuspend\\nLogout\\n" | $ROFICMD -i -dmenu -p "Operation:")

case "$OPTION" in
"Shutdown")
    systemctl poweroff
    ;;
"Reboot")
    systemctl reboot
    ;;
"Lock")
    betterlockscreen -l
    ;;
"Suspend")
    systemctl suspend
    ;;
"Logout")
    loginctl terminate-session ${XDG_SESSION_ID-}
    ;;
*)
    echo "Invalid option"
    ;;
esac
