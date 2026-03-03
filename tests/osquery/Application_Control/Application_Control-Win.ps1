# Get Device Guard status
$deviceGuard = Get-CimInstance -ClassName Win32_DeviceGuard -Namespace root\Microsoft\Windows\DeviceGuard

# Check Code Integrity Policy Enforcement Status
if ($deviceGuard.CodeIntegrityPolicyEnforcementStatus -eq 1) 
{
    Write-Output "WDAC (Code Integrity Policy) is in AUDIT MODE"
} 
elseif ($deviceGuard.CodeIntegrityPolicyEnforcementStatus -eq 2) 
{
    Write-Output "WDAC (Code Integrity Policy) is ENFORCED"
}
else 
{
    Write-Output "WDAC (Code Integrity Policy) is DISABLED or NOT CONFIGURED"
}