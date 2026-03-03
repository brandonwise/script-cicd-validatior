# Get the Build Number
$buildNumber = (Get-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion' -Name 'CurrentBuild').CurrentBuild

# Get the UBR (Update Build Revision)
$ubr = (Get-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion' -Name 'UBR').UBR

# Output the results
Write-Output "Build Number: $buildNumber"
Write-Output "UBR: $ubr"