# Get all local user accounts
$localUsers = Get-LocalUser | Where-Object { $_.SID -like "S-1-5-21-*" }
 
# Write header row
Write-Output "AccountName|DaysUntilExpiration"
 
# Loop through each local user account
foreach ($user in $localUsers) {
    $accountName = $user.Name
    $expirationDate = $user.AccountExpires
 
    # Check expiration date
    if ($expirationDate -eq $null -or $expirationDate -eq [datetime]::MaxValue) {
        $daysUntilExpiration = "TBD"
    } else {
        $daysUntilExpiration = ($expirationDate - (Get-Date)).Days
    }
 
    # Output account details in pipe-separated format
    Write-Output "$accountName|$daysUntilExpiration"
}