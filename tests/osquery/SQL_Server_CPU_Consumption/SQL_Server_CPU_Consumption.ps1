# Get the list of SQL Server processes
$sqlProcesses = Get-Process | Where-Object { $_.ProcessName -like "sqlservr*" }

# Loop through each SQL Server process and get the CPU utilization
foreach ($process in $sqlProcesses) {
    $cpuUsage = ($process.CPU / (Get-WmiObject Win32_OperatingSystem).TotalVisibleMemorySize) * 100
    Write-Output " $cpuUsage%"
}
