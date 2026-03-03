# Get the total and free space of the paging file
	$pagingFile = Get-WmiObject -Class Win32_PageFileUsage

	# Display the total and free space
	foreach ($file in $pagingFile) {
		$totalSpace = $file.AllocatedBaseSize
		$usedSpace = $file.CurrentUsage
		$freeSpace = $totalSpace - $usedSpace

		Write-Output "$freeSpace MB"
	}