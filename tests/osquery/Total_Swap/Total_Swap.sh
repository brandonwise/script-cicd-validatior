#!/bin/bash

# Get the total swap memory
totalSwap=$(grep SwapTotal /proc/meminfo | awk '{print $2 / 1024}')

# Print the total swap memory
echo "${totalSwap} MB"