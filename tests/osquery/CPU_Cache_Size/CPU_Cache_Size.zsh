	#!/bin/zsh

	# Get the L1 data cache size in bytes
	l1_cache_size=$(sysctl -n hw.l1dcachesize)

	# Get the L2 cache size in bytes
	l2_cache_size=$(sysctl -n hw.l2cachesize)

	# Get the L3 cache size in bytes
	l3_cache_size=$(sysctl -n hw.l3cachesize)

	# Calculate the total cache size in KB
	total_cache_size_kb=$(( (l1_cache_size + l2_cache_size + l3_cache_size) / 1024 ))

	# Print the total cache size in KB
	echo "${total_cache_size_kb} KB"