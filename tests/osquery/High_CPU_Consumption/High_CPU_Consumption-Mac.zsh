#!/bin/zsh

# Define the acceptable CPU utilization threshold (in percentage)
THRESHOLD=80

# Get CPU utilization from 'top' command (user + system usage)
CPU_UTILIZATION=$(top -l 2 | grep "CPU usage" | tail -1 | awk '{print $3 + $5}' | tr -d '%')

# Format CPU_UTILIZATION to 2 decimal places
CPU_UTILIZATION=$(printf "%.2f" $CPU_UTILIZATION)

# Check if the CPU utilization is above the threshold
if (( $(echo "$CPU_UTILIZATION > $THRESHOLD" | bc -l) )); then
  echo "Over threshold. Current CPU usage: ${CPU_UTILIZATION}%"
else
  echo "Under threshold. Current CPU usage: ${CPU_UTILIZATION}%"
fi
