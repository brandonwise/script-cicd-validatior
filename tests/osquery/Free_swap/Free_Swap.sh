	#!/bin/bash

	# Get free swap memory in MB
	free_swap=$(free -m | awk '/^Swap:/{print $4}')

	# Print the result
	echo "${free_swap} MB"