#!/bin/zsh

# Search all system logs (no time limit) for "panic" messages
crash_line=$(log show --style syslog --predicate 'eventMessage contains[c] "panic"' 2>/dev/null | tail -1)

if [[ -n "$crash_line" ]]; then
  # Extract date and time
  crash_datetime=$(echo "$crash_line" | awk '{print $1, $2}')
  
  # Convert to YYYY-MM-DD
  date -j -f "%Y-%m-%d %H:%M:%S" "$crash_datetime" "+%Y-%m-%d" 2>/dev/null
else
  echo "No system crash found"
fi
