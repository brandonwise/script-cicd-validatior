#!/bin/zsh

# Get memory information using vm_stat
page_size=$(vm_stat | grep "page size of" | awk '{print $8}' | tr -d '.')
free_pages=$(vm_stat | grep "Pages free" | awk '{print $3}' | tr -d '.')
inactive_pages=$(vm_stat | grep "Pages inactive" | awk '{print $3}' | tr -d '.')
swap_free=$(sysctl -n vm.swapusage | awk '{print $6 * 1024}') # Convert GB to KB

# Calculate total free memory (free + inactive pages + swap free)
total_free_memory_kb=$(( (free_pages + inactive_pages) * page_size / 1024 + swap_free / 1024 ))

# Output the result in pipe-separated format
echo "TotalFreeMemory|$total_free_memory_kb"
