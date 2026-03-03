#!/bin/zsh

# Define the acceptable CPU utilization threshold (in percentage)
THRESHOLD=80
 
# Get memory information from vm_stat

mem_info=$(vm_stat)
 
# Extract page size (in bytes)

page_size=$(echo $mem_info | grep "Mach Virtual Memory Statistics" | sed -n 's/.*page size of \([0-9]*\) bytes.*/\1/p')
 
# Convert page size to KB for easier calculation

page_size_kb=$((page_size / 1024))
 
# Extract free and active memory pages

free_pages=$(echo $mem_info | grep "Pages free:" | sed -n 's/.*Pages free:[ ]*\([0-9]*\).*/\1/p')

active_pages=$(echo $mem_info | grep "Pages active:" | sed -n 's/.*Pages active:[ ]*\([0-9]*\).*/\1/p')

inactive_pages=$(echo $mem_info | grep "Pages inactive:" | sed -n 's/.*Pages inactive:[ ]*\([0-9]*\).*/\1/p')

wired_pages=$(echo $mem_info | grep "Pages wired down:" | sed -n 's/.*Pages wired down:[ ]*\([0-9]*\).*/\1/p')
 
# Calculate total memory in KB

total_mem_kb=$(( (free_pages + active_pages + inactive_pages + wired_pages) * page_size_kb ))
 
# Convert to MB

total_mem_mb=$(( total_mem_kb / 1024 ))
 
# Calculate used memory (active, inactive, and wired)

used_mem_kb=$(( (active_pages + inactive_pages + wired_pages) * page_size_kb ))

used_mem_mb=$(( used_mem_kb / 1024 ))
 
# Calculate memory usage percentage

mem_usage_percentage=$(echo "scale=2; ($used_mem_mb / $total_mem_mb) * 100" | bc)

# Check if the CPU utilization is above the threshold
if (( $(echo "$mem_usage_percentage > $THRESHOLD" | bc -l) )); then
  echo "Over threshold. Current CPU utilization: ${mem_usage_percentage}%"
else
  echo "Under threshold. Current CPU utilization: ${mem_usage_percentage}%"
fi