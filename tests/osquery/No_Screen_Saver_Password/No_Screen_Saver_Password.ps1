# Function to check if a user has a screen saver password set
function Check-ScreenSaverPassword {
    param (
        [string]$user
    )

    $regPath = "HKU\$((Get-WmiObject -Class Win32_UserProfile | Where-Object { $_.LocalPath -like "*\$user" }).SID)\Software\Policies\Microsoft\Windows\Control Panel\Desktop"
    $askForPassword = (Get-ItemProperty -Path $regPath -Name ScreenSaverIsSecure -ErrorAction SilentlyContinue).ScreenSaverIsSecure

    if ($askForPassword -ne 1) {
        Write-Output "$env:USERDOMAIN\$user"
    }
}

# Get the list of local users
$users = Get-WmiObject -Class Win32_UserAccount -Filter "LocalAccount=True AND Disabled=False" | Where-Object { $_.SID -like 'S-1-5-21-*' } | Select-Object -ExpandProperty Name

# Loop through each user and check their screen saver password setting
foreach ($user in $users) {
    Check-ScreenSaverPassword -user $user
}