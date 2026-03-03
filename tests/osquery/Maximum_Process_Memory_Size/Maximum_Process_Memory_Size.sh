#!/bin/bash

# Get memory information using `free`
mem_info=$(free -k)

# Extract free physical memory (in KB)
free_physical_memory=$(echo "$mem_info" | awk '/^Mem:/ {print $4}')

# Extract free swap memory (in KB)
free_swap_memory=$(echo "$mem_info" | awk '/^Swap:/ {print $4}')

# Calculate total free memory (in KB)
total_free_memory_kb=$((free_physical_memory + free_swap_memory))

# Output the result in pipe-separated format
echo "TotalFreeMemory|$total_free_memory_kb"
