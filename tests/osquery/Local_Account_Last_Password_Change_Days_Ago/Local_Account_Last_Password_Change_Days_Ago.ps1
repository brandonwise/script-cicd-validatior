# Get the current date
$currentDate = Get-Date

# Retrieve local user accounts and their password last set date
$localUsers = Get-LocalUser | Select-Object Name, PasswordLastSet

# Output in the specified format
$localUsers | ForEach-Object {
    if ($_.PasswordLastSet -ne $null) {
        $daysSincePasswordChange = ($currentDate - $_.PasswordLastSet).Days
        Write-Output "$($_.Name)|$daysSincePasswordChange"
    } else {
        Write-Output "$($_.Name)|"
    }
}