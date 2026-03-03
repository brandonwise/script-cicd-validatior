#!/bin/sh

# Define the acceptable memory utilization threshold (in percentage)
THRESHOLD=80

# Get the current memory utilization
MEMORY_UTILIZATION=$(free | awk '/Mem/ {printf "%.2f", $3/$2 * 100.0}')

# Check if the memory utilization is above the threshold
if awk "BEGIN {exit !($MEMORY_UTILIZATION > $THRESHOLD)}"; then
  echo "Over threshold. Current utilization: ${MEMORY_UTILIZATION}%"
else
  echo "Under threshold. Current utilization: ${MEMORY_UTILIZATION}%"
fi