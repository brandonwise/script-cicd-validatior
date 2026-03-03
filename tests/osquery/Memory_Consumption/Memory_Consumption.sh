#!/bin/bash
 
# Get memory usage details
memory_info=$(free | grep Mem)
 
# Extract total and used memory
total_memory=$(echo $memory_info | awk '{print $2}')
used_memory=$(echo $memory_info | awk '{print $3}')
 
# Calculate the percentage of used memory using awk
used_percentage=$(awk "BEGIN {printf \"%.2f\", ($used_memory / $total_memory) * 100}")
 
# Print the result
echo "Used memory: $used_percentage%"