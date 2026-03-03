#!/bin/bash
# Get total used RAM in MB
used_ram=$(free -m | awk '/^Mem:/{print $3}')
# Print the result
echo "${used_ram} MB"