# Define the threshold percentage
$threshold = 80
 
# Get the total and available memory
$totalMemory = (Get-CimInstance Win32_OperatingSystem).TotalVisibleMemorySize
$freeMemory = (Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory
 
# Calculate the used memory percentage
$usedMemoryPercentage = (($totalMemory - $freeMemory) / $totalMemory) * 100
 
# Check if the used memory percentage is above the threshold
if ($usedMemoryPercentage -gt $threshold) {
   Write-Output "Over threshold. Current utilization: $([math]::Round($usedMemoryPercentage, 2))%"
} else {
   Write-Output "Under threshold. Current utilization: $([math]::Round($usedMemoryPercentage, 2))%"
}