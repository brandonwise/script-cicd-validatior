#!/bin/zsh

# Function to show total CPU usage in %
cpu_usage() {
  top -l 1 | awk '/CPU usage/ {print $3}'
}

# Call the function
cpu_usage
