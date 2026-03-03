# Get the list of SQL Server instances
$sqlInstances = Get-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Microsoft SQL Server" -Name InstalledInstances

# Loop through each instance and get the product level
foreach ($instance in $sqlInstances.InstalledInstances) {
    $instanceName = $instance -replace "MSSQL\.", ""
    $serverInstance = ".\$instanceName"
    
    # Connect to the SQL Server instance
    $connectionString = "Server=$serverInstance;Integrated Security=True;"
    $sqlQuery = "SELECT SERVERPROPERTY('ProductLevel') AS ProductLevel"
    
    # Execute the query and get the product level
    $productLevel = Invoke-Sqlcmd -ConnectionString $connectionString -Query $sqlQuery
    
    # Output the product level in a cleaner format
    Write-Output " $($productLevel.ProductLevel)"
}
