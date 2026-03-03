# Get system memory information
$memoryInfo = Get-CimInstance -ClassName Win32_OperatingSystem

# Free physical memory in KB
$freePhysicalMemory = $memoryInfo.FreePhysicalMemory

# Free virtual memory (page file space) in KB
$freeVirtualMemory = $memoryInfo.FreeVirtualMemory

# Total free memory (sum of free physical and virtual memory)
$totalFreeMemoryKB = $freePhysicalMemory + $freeVirtualMemory

# Output total free memory in pipe-separated format
$output = "TotalFreeMemory|$totalFreeMemoryKB"
Write-Output $output
