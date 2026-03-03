#!/bin/bash
			
			# Define the CPU utilization threshold (in percentage)
			cpu_threshold=80
			
			# Get the average CPU usage over the last minute
			cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
			
			# Check if CPU usage exceeds the threshold
			if (( $(awk "BEGIN {print ($cpu_usage > $cpu_threshold)}") )); then
			echo "Over threshold. Current CPU usage: $cpu_usage%"
			else
			echo "Under threshold. Current CPU usage: $cpu_usage%"
			fi