#!/bin/zsh
# Calculate the free swap space
	free_swap=$(sysctl -n vm.swapusage | awk '{print $9}')

	# Display the free swap space
	echo "$free_swap"