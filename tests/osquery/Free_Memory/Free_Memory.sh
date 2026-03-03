#!/bin/bash
 
# Get free memory from /proc/meminfo
free_memory=$(grep "MemAvailable" /proc/meminfo | awk '{print $2}')
 
# Convert free memory from kB to MB
free_memory_mb=$((free_memory / 1024))
 
# Output the result in pipe-separated format
echo " $free_memory_mb  MB"