# PowerShell script to get free memory on Windows (pipe-separated)
$freeMemory = (Get-WmiObject -Class Win32_OperatingSystem).FreePhysicalMemory
$freeMemoryMB = [math]::round($freeMemory / 1MB, 2)
Write-Output " $freeMemoryMB MB "