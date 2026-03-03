#!/bin/bash

# Check if lsblk supports SERIAL field
if ! lsblk -dno NAME,SERIAL &>/dev/null; then
    echo "Your system's lsblk command does not support the SERIAL field."
    exit 1
fi

# Get disk names and serial numbers
disks=$(lsblk -dno NAME,SERIAL)

# Check if any serial numbers were found
if [[ -z "$disks" ]]; then
    echo "No disks found or no serial numbers available."
    exit 1
fi

# Display results
echo "Disk Serial Numbers:"
echo "$disks" | awk '{print "/dev/" $1 " | Serial: " ($2 ? $2 : "Unknown")}'