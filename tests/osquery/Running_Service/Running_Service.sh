#!/bin/bash

# List all running services and format output with | separator
services=$(systemctl list-units --type=service --state=running --no-pager --no-legend | awk '{print $1}' | paste -sd '|')

# Print the result
echo "$services"