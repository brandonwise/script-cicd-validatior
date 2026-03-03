#!/bin/bash

# Print header with pipe delimiter
echo "Service Name: | Display Name: | Status: | Startup Mode: |"

# Loop through each service
systemctl list-units --type=service --all --no-pager --plain --no-legend | while read -r line; do
    service_name=$(echo "$line" | awk '{print $1}')
    display_name=$(systemctl show "$service_name" --property=Description --no-pager | cut -d= -f2)
    status=$(systemctl is-active "$service_name")
    startup_mode=$(systemctl show "$service_name" --property=UnitFileState --no-pager | cut -d= -f2)
    
    echo "Service Name: $service_name | Display Name: $display_name | Status: $status | Startup Mode: $startup_mode |"
done
