# Define system-wide LibreOffice configuration path
$globalConfigPath = "C:\Program Files\LibreOffice\share\registry\main.xcd"

# Check if the configuration file exists
if (-not (Test-Path $globalConfigPath)) {
    Write-Output "LibreOffice system-wide configuration file not found."
    exit
}

# Read the file as an array of lines (to handle multi-line XML elements)
$mainXcdLines = Get-Content -Path $globalConfigPath

# Find all occurrences of MacroSecurityLevel in the file
$macroIndexes = $mainXcdLines | Select-String '<prop oor:name="MacroSecurityLevel"' | Select-Object -ExpandProperty LineNumber

if ($macroIndexes) {
    foreach ($index in $macroIndexes) {
        # Extract the next 5 lines after MacroSecurityLevel definition
        $valueLine = $mainXcdLines[$index..($index + 5)] | Select-String '<value>(\d+)</value>'
        
        if ($valueLine) {
            $securityValue = $valueLine.Matches.Groups[1].Value
            switch ($securityValue) {
                "4" { Write-Output "Macros are fully disabled (Maximum Security)." }
                "3" { Write-Output "Macros are restricted (High Security)." }
                "2" { Write-Output "Macros require confirmation before running (Medium Security)." }
                "1" { Write-Output "Macros are enabled (Low Security - Risky)." }
                default { Write-Output "Macro security setting found but unknown value: $securityValue" }
            }
            break  # Stop after finding the first valid MacroSecurityLevel setting
        }
    }
} else {
    Write-Output "Macro security setting not found in main.xcd. Default settings may apply."
}