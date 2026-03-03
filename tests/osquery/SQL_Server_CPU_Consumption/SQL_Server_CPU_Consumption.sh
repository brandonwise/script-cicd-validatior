#!/bin/bash

# Get the list of SQL Server processes
sql_processes=$(ps aux | grep sqlservr | grep -v grep)

# Loop through each SQL Server process and get the CPU utilization
while read -r process; do
    cpu_usage=$(echo $process | awk '{print $3}')
    process_name=$(echo $process | awk '{print $11}')
    echo "$cpu_usage%"
done <<< "$sql_processes"
