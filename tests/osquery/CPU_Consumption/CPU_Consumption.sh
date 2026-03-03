                #!/bin/bash
				
				# Get the CPU usage
				cpu_usage=$(top -bn1 | grep "Cpu(s)" | \
				sed "s/.*, *\([0-9.]*\)%* id.*/\1/" | \
				awk '{print 100 - $1"%"}')
				
				# Print the CPU usage
				echo "$cpu_usage"
