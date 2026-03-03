#!/bin/bash

# Get the swap space in use in MB
swap_used=$(free -m | awk '/Swap/ {print $3}')

echo "${swap_used} MB"
