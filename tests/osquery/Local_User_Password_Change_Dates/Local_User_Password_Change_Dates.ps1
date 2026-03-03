# Retrieve all local user accounts and their password last set dates
$localUsers = Get-LocalUser | Select-Object Name, PasswordLastSet

# Output the password last set date for each user account
$localUsers | ForEach-Object {
    if ($_.PasswordLastSet -ne $null) {
        # If PasswordLastSet is available, format the output with username and date
        Write-Output "$($_.Name)|$($_.PasswordLastSet.ToString('MM/dd/yyyy hh:mm tt'))"
    } else {
        # If PasswordLastSet is null, indicate no password has been set
        Write-Output "$($_.Name)|No password set"
    }
}
