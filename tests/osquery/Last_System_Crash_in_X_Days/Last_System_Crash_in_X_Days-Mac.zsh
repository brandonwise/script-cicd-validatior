#!/bin/zsh
 
# Ensure the 'log' command is being used correctly by adding explicit command paths if necessary.
last_crash_date=$(log show --predicate 'eventMessage contains "panic"' --info --last 1d 2>/dev/null | grep -m 1 "panic" | awk '{print $1, $2, $3}')
 
# If no panic is found, output a message
if [ -z "$last_crash_date" ]; then
   echo "No system crash found in logs"
else
   # Convert the date to YYYY-MM-DD format
   formatted_date=$(date -j -f "%b %d %H:%M:%S" "$last_crash_date" +"%Y-%m-%d")
   echo "$formatted_date"
fi