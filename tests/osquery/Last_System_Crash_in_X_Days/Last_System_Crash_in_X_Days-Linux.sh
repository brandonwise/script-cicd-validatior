#!/bin/bash
 
# Get the last kernel panic or crash message from the system logs
last_crash_date=$(journalctl -k | grep -i "panic" | head -1 | awk '{print $1, $2, $3}')
 
# If no panic is found, output a message
if [ -z "$last_crash_date" ]; then
   echo "No system crash found in logs"
else
   # Convert the date to YYYY-MM-DD format
   formatted_date=$(date -d "$last_crash_date" +"%Y-%m-%d")
   echo "$formatted_date"
fi