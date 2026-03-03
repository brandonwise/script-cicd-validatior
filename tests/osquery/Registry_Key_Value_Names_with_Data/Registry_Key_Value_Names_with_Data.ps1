function Get-RegistryValues {
    param (
        [string]$RegistryKey
    )
    

    # Function to get user name from SID
    function Get-UsernameFromSID {
        param (
            [string]$SID
        )
        try {
            $user = New-Object System.Security.Principal.SecurityIdentifier($SID).Translate([System.Security.Principal.NTAccount])
            return $user.Value
        }
        catch {
            return $SID
        }
    }

    function Print-RegValues {
        param (
            [string]$fullKey,
            [string]$userName=""
        )
        ######################
            
        $regKey = Get-Item -Path $fullKey -ErrorAction Ignore

        # Iterate through each property and display its name, type, and value
        foreach ($property in $regKey.Property) {
            $propertyValue = Get-ItemPropertyValue -Path $fullKey -Name $property
            
            try{
                $propertyType = $regKey.GetValueKind($property)  
                if ($null -eq $userName -or $userName -eq "=") {
                Write-Output "$propertyValue~~$propertyType~~yyy~~$fullKey~~$property"
                }else{
                    Write-Output "$userName~~$propertyValue~~$propertyType~~yyy~~$fullKey~~$property"
                }
            }
            catch {
                <#Do this if a terminating exception happens#>
            }
         
            
        }
         
        ######################
    }

    # Expand shorthand hives
    $RegistryKey = $RegistryKey -replace '^HKLM', 'HKEY_LOCAL_MACHINE'
    $RegistryKey = $RegistryKey -replace '^HKU', 'HKEY_USERS'
    $RegistryKey = $RegistryKey -replace '^HKCU', 'HKEY_CURRENT_USER'

    # Handle HKEY_USERS and HKEY_CURRENT_USER
    #if ($RegistryKey -like 'HKEY_USERS\*' -or $RegistryKey -like 'HKEY_CURRENT_USER\*') {
    if ($RegistryKey -like 'HKEY_USERS\*') {
        $hive = if ($RegistryKey -like 'HKEY_USERS\*') { 'HKEY_USERS' } else { 'HKEY_CURRENT_USER' }
        $firstIndex = $RegistryKey.IndexOf("\")
        $secondIndex = $RegistryKey.IndexOf("\", $firstIndex + 1)
        $strAfterSid = $RegistryKey.Substring($secondIndex + 1)

        # Get the SIDs of all logged-in users and store them in a collection
        $userProfiles = Get-WmiObject -Class Win32_UserProfile | Where-Object { $_.Special -eq $false } | ForEach-Object {
            [PSCustomObject]@{
                UserName = $_.LocalPath.Split('\')[-1]
                SID      = $_.SID
            }
        }

        foreach ($user in $userProfiles) {
            $sid = $user.SID
            $fullKey = "Registry::$hive\$sid\$strAfterSid"
            Print-RegValues -fullKey $fullKey -userName = $user.UserName
        }
    }
    else {
        # Handle other hives
        $fullKey = "Registry::$RegistryKey"
        #Write-Output $fullKey
        if (Test-Path -Path $fullKey) {
            Print-RegValues -fullKey $fullKey -userName = ""
        }
        else {
            Write-Output "Registry key not found: $RegistryKey"
        }
    }
}

# Example usage
Get-RegistryValues -RegistryKey "HKCU\Software\Microsoft\Windows\DWM"
Get-RegistryValues -RegistryKey "HKLM\SOFTWARE\Mozilla\Mozilla Firefox"
Get-RegistryValues -RegistryKey "HKU\S-1-5-21-1862002705-2257234536-3955153159-500\AppEvents\Schemes"