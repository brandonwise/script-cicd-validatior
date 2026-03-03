# Check if PowerShell v2.0 is disabled
$psV2Status = Get-WindowsOptionalFeature -Online -FeatureName MicrosoftWindowsPowerShellV2Root
if ($psV2Status.State -eq 'Disabled') {
    Write-Output "PowerShell v2.0 is disabled."
} else {
    Write-Output "PowerShell v2.0 is enabled. Consider disabling it for better security."
}

# Check if .NET Framework 3.5 is disabled
$netFx3Status = Get-WindowsOptionalFeature -Online -FeatureName NetFx3
if ($netFx3Status.State -eq 'Disabled') {
    Write-Output ".NET Framework 3.5 is disabled."
} else {
    Write-Output ".NET Framework 3.5 is enabled. Consider disabling it for better security."
}

# Check if Internet Explorer is disabled (for Windows 10 and above)
$osVersion = [System.Environment]::OSVersion.Version
if ($osVersion -ge [version]'10.0.0') {
    $ieStatus = Get-WindowsOptionalFeature -Online -FeatureName Internet-Explorer-Optional-amd64
    if ($ieStatus.State -eq 'Disabled') {
        Write-Output "Internet Explorer is disabled."
    } else {
        Write-Output "Internet Explorer is enabled. Consider disabling it for better security."
    }
} else {
    Write-Output "Operating system version is below Windows 10. Internet Explorer check is not applicable."
}

# Check if Microsoft Office is allowing OLE packages
$oleRegistryPath = "HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Excel\Security"
if (Test-Path $oleRegistryPath) {
    $oleSetting = Get-ItemProperty -Path $oleRegistryPath -Name "OLEPackage"
    if ($oleSetting.OLEPackage -eq 2) {
        Write-Output "Microsoft Office is configured to block OLE packages."
    } else {
        Write-Output "Microsoft Office is not configured to block OLE packages. Consider configuring it for better security."
    }
}