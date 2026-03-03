# Get the current total CPU consumption in percentage
				$cpuUsage = Get-Counter '\Processor(_Total)\% Processor Time'
				$cpuUsageValue = $cpuUsage.CounterSamples.CookedValue
				Write-Output "$cpuUsageValue%"
