# Define registry paths
				$runKeys = @(
				"HKCU:\Software\Microsoft\Windows\CurrentVersion\Run",
				"HKLM:\Software\Microsoft\Windows\CurrentVersion\Run",
				"HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Run"
				)
				
				# Loop through each key and output entries in pipe-separated format
				foreach ($key in $runKeys) {
				$system = if ($key -like "*HKCU*") { "User" } else { "System" }
				if (Test-Path $key) {
				Get-ItemProperty -Path $key | ForEach-Object {
				$_.PSObject.Properties | Where-Object { $_.Name -notlike "PS*" } | ForEach-Object {
				$programName = $_.Name
				$executablePath = $_.Value
				Write-Output "$system|$programName|`"$executablePath`""
				}
				}
				}
				}