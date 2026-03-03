# Path to the Windows Update registry key
$regPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU"

# Get the value of the 'NoAutoUpdate' key
$noAutoUpdate = Get-ItemProperty -Path $regPath -Name NoAutoUpdate -ErrorAction SilentlyContinue

# Check if the 'NoAutoUpdate' key exists and its value
if ($noAutoUpdate -and $noAutoUpdate.NoAutoUpdate -eq 1) {
    Write-Output "disabled"
} else {
    Write-Output "enabled"
}