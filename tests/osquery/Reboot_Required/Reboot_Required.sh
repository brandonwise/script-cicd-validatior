#!/bin/bash

# Check for reboot-required files
if [ -f /var/run/reboot-required ]; then
    echo "reboot_required|reason"
    echo "Yes|Reboot Required"
elif [ -f /var/run/reboot-required.pkgs ]; then
    echo "reboot_required|reason"
    echo "Yes|Package Update"
else
    echo "No"
fi