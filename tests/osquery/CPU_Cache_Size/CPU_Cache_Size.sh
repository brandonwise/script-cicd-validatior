#!/bin/bash
# Get L1, L2, and L3 cache sizes in KB
l1_cache_size=$(lscpu | grep "L1d cache" | awk '{print $3}')
l2_cache_size=$(lscpu | grep "L2 cache" | awk '{print $3}')
l3_cache_size=$(lscpu | grep "L3 cache" | awk '{print $3}')
# Convert cache sizes to KB if they are in different units
l1_cache_size_kb=$(echo $l1_cache_size | sed 's/K//')
l2_cache_size_kb=$(echo $l2_cache_size | sed 's/K//')
l3_cache_size_kb=$(echo $l3_cache_size | sed 's/K//')
# Calculate total cache size
total_cache_size=$((l1_cache_size_kb + l2_cache_size_kb + l3_cache_size_kb))
# Print the result
echo "${total_cache_size} KB"