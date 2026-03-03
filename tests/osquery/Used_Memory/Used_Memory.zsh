#!/bin/zsh

# Get total physical memory in MB
total_memory=$(sysctl -n hw.memsize)
total_memory_mb=$((total_memory / 1024 / 1024))

# Get free memory in MB
free_memory=$(vm_stat | grep "free" | awk '{print $3}' | sed 's/\.//')
free_memory_mb=$((free_memory * 4096 / 1024 / 1024))

# Calculate used memory in MB
used_memory_mb=$((total_memory_mb - free_memory_mb))

# Print used memory in MB
echo "$used_memory_mb MB"