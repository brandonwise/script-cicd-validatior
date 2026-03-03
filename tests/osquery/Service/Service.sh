#!/bin/bash

# Get the list of all services and format them with '|'
services=$(systemctl list-units --type=service --all --no-pager --plain --no-legend | awk '{print $1}' | paste -sd '|')

# Print the result
echo "$services"
