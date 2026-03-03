#!/bin/zsh

# Get swap usage in kilobytes
swap_used=$(sysctl vm.swapusage | awk -F' = ' '/vm.swapusage/ {print $2}' | awk '{print $1}')

# Convert to MB
swap_used_mb=$(echo "$swap_used / 1024" | bc -l)

# Print result
echo "$(printf "%.2f" $swap_used_mb) MB"
						
			