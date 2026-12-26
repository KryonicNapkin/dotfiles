#!/usr/bin/env bash
# set -xe
#
#
label="Seagate Expansion Drive"
mount_point=$(lsblk --output=LABEL,MOUNTPOINT | grep "$label" | awk '{print $4}')

if [[ -z "$mount_point" ]]; then
    notify-send --urgency=normal "Device status" "Device \"$label\" is not mounted" -t 5000
else 
    notify-send --urgency=normal "Device status" "Device \"$label\" is mounted at $mount_point" -t 5000
fi
