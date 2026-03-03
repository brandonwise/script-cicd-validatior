# Get chassis type from Win32_SystemEnclosure
$chassis = Get-CimInstance -ClassName Win32_SystemEnclosure | Select-Object -ExpandProperty ChassisTypes
 
# Define laptop chassis types (Referencing Microsoft's list)
$laptopTypes = @(8, 9, 10, 11, 14)
 
# Check if the chassis type matches known laptop types
if ($chassis -match ($laptopTypes -join '|')) {
    $output = "True"
} else {
    $output = "False"
}
 
# Output result in pipe-separated format
Write-Output "$output"