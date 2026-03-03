# Get the current disk I/O statistics
$diskStats = Get-Counter -Counter "\PhysicalDisk(_Total)\Disk Transfers/sec"

# Print the total disk IOPS
$diskStats.CounterSamples | ForEach-Object {
    Write-Output "$($_.CookedValue)"
}
