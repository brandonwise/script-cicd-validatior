# Get the total and free swap memory
$totalSwap = (Get-WmiObject -Class Win32_PageFileUsage).AllocatedBaseSize
$freeSwap = (Get-WmiObject -Class Win32_PageFileUsage).CurrentUsage

# Calculate the used swap memory
$usedSwap = $totalSwap - $freeSwap

# Print the used swap memory
Write-Output "$usedSwap MB"