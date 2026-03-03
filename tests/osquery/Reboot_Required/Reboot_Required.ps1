# Check for pending reboot indicators
$pendingFileRename = Test-Path "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\PendingFileRenameOperations"
$pendingComputerRename = Test-Path "HKLM:\SYSTEM\CurrentControlSet\Control\ComputerName\ComputerName\PendingComputerName"
$pendingWindowsUpdate = Test-Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired"

# Determine if a reboot is required and the reason
if ($pendingFileRename) {
    $rebootRequired = "Yes"
    $reason = "Pending File Rename Operations"
} elseif ($pendingComputerRename) {
    $rebootRequired = "Yes"
    $reason = "Pending Computer Rename"
} elseif ($pendingWindowsUpdate) {
    $rebootRequired = "Yes"
    $reason = "Pending Windows Update"
} else {
    $rebootRequired = "No"
}

# Print the output in the specified format
if ($rebootRequired -eq "Yes") {
    Write-Output "reboot_required|reason"
    Write-Output "$rebootRequired|$reason"
} else {
    Write-Output "No"
}