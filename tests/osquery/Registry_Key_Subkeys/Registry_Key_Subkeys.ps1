function Get-RegistrySubkeys {
    param (
        [Parameter(Mandatory=$true)]
        [ValidateSet("HKLM", "HKCU", "HKEY_USERS", "HKEY_CURRENT_USER")]
        [string]$RootKey
    )

    $rootHive = switch ($RootKey) {
        "HKLM" { "Registry::HKEY_LOCAL_MACHINE" }
        "HKCU" { "Registry::HKEY_CURRENT_USER" }
        "HKEY_USERS" { "Registry::HKEY_USERS" }
        "HKEY_CURRENT_USER" { "Registry::HKEY_CURRENT_USER" }
    }

    function Get-UsernameFromSID($sid) {
        try {
            $user = New-Object System.Security.Principal.SecurityIdentifier($sid)
            $account = $user.Translate([System.Security.Principal.NTAccount])
            return $account.Value
        } catch {
            return "TBD"
        }
    }

    function Process-Subkeys($path, $baseKey, $userName = "TBD") {
        try {
            Get-ChildItem -Path $path -ErrorAction Stop | ForEach-Object {
                $subkeyName = $_.PSChildName
                $arch = "32-bit" # Can enhance with logic for 64-bit if needed
                $fullPath = "$baseKey\$($_.Name -replace '.*?Software\\', '')"
                Write-Output "$userName | $subkeyName | $arch | $fullPath"
            }
        } catch {
            # Skip inaccessible keys
        }
    }

    if ($RootKey -eq "HKEY_USERS") {
        Get-ChildItem -Path $rootHive | ForEach-Object {
            $sid = $_.PSChildName
            if ($sid -match '^S-1-5-21') {
                $username = Get-UsernameFromSID $sid
                $userHivePath = "$rootHive\$sid\Software"
                Process-Subkeys -path $userHivePath -baseKey "HKU\$sid" -userName $username
            }
        }
    } elseif ($RootKey -eq "HKCU") {
        # For all logged-on users, loop through HKEY_USERS
        $userSIDs = Get-ChildItem -Path "Registry::HKEY_USERS" | Where-Object {
            $_.PSChildName -match '^S-1-5-21'
        }

        foreach ($user in $userSIDs) {
            $sid = $user.PSChildName
            $username = Get-UsernameFromSID $sid
            $userHivePath = "Registry::HKEY_USERS\$sid\Software"
            Process-Subkeys -path $userHivePath -baseKey "HKCU" -userName $username
        }
    } else {
        $path = "$rootHive\Software"
        Process-Subkeys -path $path -baseKey $RootKey
    }
}

# Example usage:
Get-RegistrySubkeys -RootKey "HKLM"


