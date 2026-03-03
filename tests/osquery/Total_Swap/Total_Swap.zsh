#!/bin/zsh

# Get the total swap memory
totalSwap=$(sysctl -n vm.swapusage | awk '{print $3}' | sed 's/M//')

# Print the total swap memory
echo "${totalSwap} MB"