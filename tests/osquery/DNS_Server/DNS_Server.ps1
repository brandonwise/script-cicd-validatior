# Get all DNS server addresses from active network adapters
$dnsServers = Get-DnsClientServerAddress | Where-Object { $_.ServerAddresses } | 
ForEach-Object { $_.ServerAddresses } | 
ForEach-Object { $_.Trim() } | 
Where-Object { $_ -match "^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$" } |  # Keep only IPv4 addresses
Sort-Object -Unique
 
# Display only the valid IPv4 DNS IPs
$dnsServers -join "`n"