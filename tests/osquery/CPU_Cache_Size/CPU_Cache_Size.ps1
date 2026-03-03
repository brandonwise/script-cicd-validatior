# Define the path to the cache directory
	$cachePath = "$env:LOCALAPPDATA\Microsoft\Windows\Caches"

	# Get the total size of the cache directory in bytes
	$cacheSizeBytes = (Get-ChildItem -Recurse -File -Path $cachePath | Measure-Object -Property Length -Sum).Sum

	# Convert the size to kilobytes (KB)
	$cacheSizeKB = [math]::Round($cacheSizeBytes / 1KB, 2)

	# Output the cache size in KB
	Write-Output "$cacheSizeKB KB"