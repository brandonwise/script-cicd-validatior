#!/bin/bash

# Check if running as root, as some processes require elevated privileges
if [[ $EUID -ne 0 ]]; then
    echo "Please run as root to get complete process information."
    exit 1
fi

# Use netstat to get network-aware processes and ports
netstat -tulnp | awk 'NR>2 {print $4, $7}' | while read -r address_port process_info; do
    # Extract port number
    port=$(echo "$address_port" | awk -F: '{print $NF}')
    
    # Extract process name and PID
    process_name=$(echo "$process_info" | awk -F'/' '{print $2}')
    
    # Only print valid results
    if [[ -n "$process_name" && -n "$port" ]]; then
        echo "$process_name :$port"
    fi
done