#!/usr/bin/env bash
# set -xe

# Provides a simple menu thats lets you control created virtual machines
# Select a VM and an operation

# Code
ROFICMD="rofi -show drun -no-history -matching prefix -drun-match-fields name -no-tokenize"

VMS_NAME=$(virsh list --all | awk '{print $2}' | xargs | cut -d ' ' -f2- | \
    sort | tr ' ' "\n" | $ROFICMD -i -dmenu -p "Select VM:")

ACTIONS=(
    "Start"
    "Shutdown"
    "Force shutdown"
    "Restart"
)

ACTION=$(printf "%s\n" "${ACTIONS[@]}" | $ROFICMD -i -dmenu -p "Action:")

function start() {
	xdotool key super+0
	virsh -c qemu:///system start "$1" && virt-manager -c \
		qemu:///system --show-domain-console "$1"
	notify-send "VM Info system" "Domain "$1" started" --urgency=normal
}

function shutdown() {
	virsh shutdown "$1" --mode acpi
	notify-send "VM Info system" "Domain "$1" is being shutdown" --urgency=normal
}

function force_shutdown() {
	virsh destroy "$1"
	notify-send "VM Info system" "Initiated forced shutdown on domain "$1"" --urgency=normal
}

function restart() {
	virsh reboot "$1"
	notify-send "VM Info system" "Domain "$1" is being restarted" --urgency=normal
}

case "$ACTION" in 
	"Start")
		start $VMS_NAME
		;;
	"Shutdown")
		shutdown $VMS_NAME
		;;
	"Force shutdown")
		force_shutdown $VMS_NAME
		;;
	"Restart")
		restart $VMS_NAME
		;;
	*)
		notify-send "VM Info system" "No Action selected" --urgency=normal
		;;
esac
