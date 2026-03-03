#!/bin/bash

# Read the disk statistics from /proc/diskstats
disk_stats=$(cat /proc/diskstats)

# Initialize total IOPS counter
total_iops=0

# Calculate total IOPS
while read -r line; do
    # Extract read and write IOPS from the line
    read_iops=$(echo $line | awk '{print $4}')
    write_iops=$(echo $line | awk '{print $8}')
    
    # Sum the read and write IOPS
    total_iops=$((total_iops + read_iops + write_iops))
done <<< "$disk_stats"

# Print the total Disk IOPS
echo "$total_iops"