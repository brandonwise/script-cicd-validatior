# Get memory details
$Memory = Get-CimInstance Win32_OperatingSystem
 
# Calculate used memory percentage
$TotalMemory = $Memory.TotalVisibleMemorySize
$FreeMemory = $Memory.FreePhysicalMemory
$UsedMemoryPercentage = [math]::Round((($TotalMemory - $FreeMemory) / $TotalMemory) * 100, 2)
 
# Output the result
"Used Memory Percentage: $UsedMemoryPercentage%"