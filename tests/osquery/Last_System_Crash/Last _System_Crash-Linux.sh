#!/bin/bash

# Attempt to find the last kernel panic in the system logs
last_crash=$(journalctl -k | grep -i "panic" | tail -1)

if [ -z "$last_crash" ]; then
    echo "No system crash found in logs"
else
    # Extract the timestamp from the journal entry
    last_crash_date=$(echo "$last_crash" | awk '{print $1, $2, $3}')
    
    # Format the date to YYYY-MM-DD
    formatted_date=$(date -d "$last_crash_date" +"%Y-%m-%d" 2>/dev/null)
    
    if [ $? -eq 0 ]; then
        echo "Last system crash occurred on: $formatted_date"
    else
        echo "Crash detected, but date parsing failed."
    fi
fi
