# Define the CPU utilization threshold (in percentage)
			$cpuThreshold = 80
			
			# Get the current average CPU usage
			$cpuUsage = Get-WmiObject -Query "SELECT LoadPercentage FROM Win32_Processor" |
			Measure-Object -Property LoadPercentage -Average |
			Select-Object -ExpandProperty Average
			
			# Check if CPU usage exceeds the threshold
			if ($cpuUsage -gt $cpuThreshold) {
			Write-Output "Over threshold. Current CPU usage: $cpuUsage%"
			} else {
			Write-Output "Under threshold. Current CPU usage: $cpuUsage%"
			}