$regPath = "HKLM:\SOFTWARE\Microsoft\Microsoft SQL Server"

# Check if SQL Server is installed
if (Test-Path $regPath) {
    # Get installed instances
    $instances = Get-ItemProperty -Path "$regPath\Instance Names\SQL"

    foreach ($instance in $instances.PSObject.Properties) {
        # Retrieve edition information
        $editionKeyPath = "HKLM:\SOFTWARE\Microsoft\Microsoft SQL Server\$($instance.Value)\Setup"
        if (Test-Path $editionKeyPath) {
            $edition = (Get-ItemProperty -Path $editionKeyPath).Edition
            $bitVersion = if ((Get-ItemProperty -Path $editionKeyPath).SQLBinRoot -match "Program Files \(x86\)") { "32-bit" } else { "64-bit" }

            # Output the result in the required format
            Write-Output "$edition ($bitVersion)"
        }
    }
}
