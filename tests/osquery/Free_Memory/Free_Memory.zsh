#!/bin/zsh
 
# Get the free memory from vm_stat
free_count=$(vm_stat | grep "Pages free" | awk '{print $3}' | sed 's/[^0-9]*//g')
page_size=4096  # macOS page size in bytes
 
# Calculate free memory in MB
free_memory=$((free_count * page_size / 1024 / 1024))
 
# Output the result in pipe-separated format
echo " $free_memory  MB"