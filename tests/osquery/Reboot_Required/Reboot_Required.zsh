#!/bin/zsh

# Check for pending software updates
updates=$(softwareupdate -l 2>&1)

# Determine if a reboot is required
if echo "$updates" | grep -q "*"; then
    echo "reboot_required|reason"
    echo "Yes|Pending Software Updates"
else
    echo "No"
fi