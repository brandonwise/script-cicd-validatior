# Get the total swap memory
$totalSwap = (Get-WmiObject -Class Win32_PageFileUsage).AllocatedBaseSize

# Print the total swap memory
Write-Output "$totalSwap MB"