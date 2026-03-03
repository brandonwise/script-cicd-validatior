# Get total physical memory in MB
$totalMemory = (Get-WmiObject -Class Win32_ComputerSystem).TotalPhysicalMemory / 1MB

# Get free physical memory in MB
$freeMemory = (Get-WmiObject -Class Win32_OperatingSystem).FreePhysicalMemory / 1KB

# Calculate used memory in MB
$usedMemory = $totalMemory - $freeMemory

# Print used memory in MB
Write-Output "$usedMemory MB"