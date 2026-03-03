# Define the logs to search
			$logs = @(
			"Microsoft-Windows-TerminalServices-RemoteConnectionManager/Operational",
			"Microsoft-Windows-TerminalServices-LocalSessionManager/Operational"
			)
			
			# Loop through each log and get the events
			foreach ($log in $logs) {
			try {
			Write-Host "Fetching RDP events from $log..."
			
			# Retrieve the events without filtering by Event ID
			$events = Get-WinEvent -LogName $log -MaxEvents 10
			
			# Output the events in a pipe-separated format
			foreach ($event in $events) {
			$eventData = "$($event.TimeCreated)|$($event.EventID)|$($event.Message)"
			Write-Output $eventData
			}
			}
			catch {
			Write-Host "Error accessing log ${log}: $_"
			}
			}