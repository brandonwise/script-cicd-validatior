Get-WmiObject Win32_Processor | ForEach-Object {
    [PSCustomObject]@{
        Name      = $_.Name
        FamilyID  = $_.Family
    }
}


