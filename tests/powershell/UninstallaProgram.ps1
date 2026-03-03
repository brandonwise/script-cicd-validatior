param (
    [string]$Keyword = "Firefox",  
    [string]$Switches = "",  
    [switch]$WhatIf,  
    [switch]$Force = $true
)

# Ensure script runs with administrative privileges
function Check-Admin {
    $currentUser = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($currentUser)
    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

if (-not (Check-Admin)) {
    Write-Output "[ERROR 0x80070005] This script requires administrative privileges. Please run as Administrator."
    exit 0x80070005
}

# Suppress general error output globally
$ErrorActionPreference = "SilentlyContinue"

# Validate that the program name (Keyword) is provided - moved above Microsoft validation
if (-not $Keyword) {
    Write-Output "[ERROR 0x80070003] Please provide an application name."
    exit 0x80070003
}

# Prevent searching for "Microsoft"
if ($Keyword -match "(?i)Microsoft") {
    Write-Output "[ERROR 0x80070057] Searching for 'Microsoft' is not allowed. Please use a more specific keyword."
    exit 0x80070057
}

# Stop running processes associated with the program
function Stop-RunningProcess {
    param ([string]$ProgramName)

    Write-Output "[INFO] Checking for running processes associated with '$ProgramName'..."

    $runningProcesses = Get-Process | Where-Object { $_.Name -match $ProgramName }

    if ($runningProcesses) {
        Write-Output "[INFO] Stopping the following processes:"
        $runningProcesses | ForEach-Object {
            Write-Output "[INFO] Stopping process: $($_.Name)"
            if (-not $WhatIf) {
                Stop-Process -Name $_.Name -Force -ErrorAction SilentlyContinue
            }
        }
    } else {
        Write-Output "[INFO] No running processes found for '$ProgramName'."
    }
}

# Function to retrieve installed programs (EXE/MSI)
function Get-InstalledPrograms {
    param ([string]$Keyword)

    $programs = @()
    $registryPaths = @(
        "HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\",
        "HKLM:\Software\Wow6432Node\Microsoft\Windows\CurrentVersion\Uninstall\" 
    )

    if ($env:USERNAME -and $env:USERNAME -ne "SYSTEM") {
        $registryPaths += "HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\" 
    }

    foreach ($path in $registryPaths) {
        if (Test-Path $path) {
            $installedPrograms = Get-ChildItem -Path $path | ForEach-Object {
                $program = $_ | Get-ItemProperty
                if ($program.DisplayName -and 
                    $program.DisplayName -match [regex]::Escape($Keyword) -and 
                    $program.DisplayName -notmatch "(?i)Microsoft") {

                    $isMsiExec = ($program.UninstallString -match "MsiExec.exe") -or ($program.PSChildName -match "^{.{8}-.{4}-.{4}-.{4}-.{12}}$")
                    $uninstallPath = if ($isMsiExec) { $program.PSChildName } else { $program.UninstallString }

                    [PSCustomObject]@{
                        Name = $program.DisplayName
                        UninstallPath = $uninstallPath
                        IsMsiExec = $isMsiExec
                    }
                }
            }
            $programs += $installedPrograms
        }
    }
    return $programs
}

# Function to retrieve installed UWP apps
function Get-UWPApps {
    param ([string]$Keyword)

    $uwpApps = Get-AppxPackage -AllUsers | Where-Object { $_.Name -match $Keyword }
    
    return $uwpApps
}

# Function to uninstall a program (EXE/MSI)
function Uninstall-Program {
    param (
        [string]$UninstallPath,
        [string]$ProgramName,
        [bool]$IsMsiExec,
        [string]$Switches,
        [switch]$WhatIf
    )

    try {
        $exitCode = 0

        if ($IsMsiExec) {
            $exePath = "msiexec.exe"
            $exeArgs = "/x $UninstallPath /qn /norestart"
            $cmd = "`"$exePath`" $exeArgs"

            if ($WhatIf) {
                Write-Output "[WhatIf] '$ProgramName' uses MsiExec. Would run: $cmd"
            } else {
                Write-Output "[INFO] Uninstalling '$ProgramName' using MsiExec."
                Start-Process -FilePath $exePath -ArgumentList $exeArgs -NoNewWindow -Wait
                $exitCode = $LASTEXITCODE
            }
        } else {
            if ($UninstallPath -match '^\s*\"([^\"]+)\"\s*(.*)') {
                $exePath = $matches[1]
                $exeArgs = $matches[2]
            } else {
                $parts = $UninstallPath -split "\s+", 2
                $exePath = $parts[0]
                $exeArgs = if ($parts.Count -gt 1) { $parts[1] } else { "" }
            }

            if (-not ($exeArgs -match "(?i)/S|/silent|/quiet|/norestart")) {
                $exeArgs = "$exeArgs /S /quiet /norestart"
            }

            $cmd = "cmd.exe /c `"$exePath`" $exeArgs"

            if ($WhatIf) {
                Write-Output "[WhatIf] '$ProgramName' does NOT use MsiExec. Would run: $cmd"
            } else {
                Write-Output "[INFO] Uninstalling '$ProgramName' with command: $cmd"
                Invoke-Expression $cmd 2>$null
                $exitCode = $LASTEXITCODE
            }
        }

        if ($exitCode -eq 0 -or $exitCode -eq 0x14 -or $exitCode -eq 0x13 -or $exitCode -eq 19 -or $exitCode -eq 0xF -or $exitCode -eq 0x3C) {
            Write-Output "[INFO] '$ProgramName' has been successfully uninstalled."
        } else {
            Write-Output "[ERROR 0x80004005] Uninstallation failed for: $ProgramName with error code 0x$('{0:X}' -f $exitCode)"
        }
    } catch {
        Write-Output "[ERROR 0x80004005] Unexpected failure uninstalling: $ProgramName - $_"
    }
}

# Function to uninstall UWP apps
function Uninstall-UWPApp {
    param (
        [string]$PackageFullName,
        [string]$ProgramName,
        [switch]$WhatIf
    )

    try {
        if ($WhatIf) {
            Write-Output "[WhatIf] Would remove UWP app: $ProgramName ($PackageFullName)"
        } else {
            Write-Output "[INFO] Removing UWP app: $ProgramName..."
            Remove-AppxPackage -Package $PackageFullName -AllUsers -ErrorAction SilentlyContinue
            Start-Sleep -Seconds 3
        }
    } catch {
        Write-Output "[ERROR 0x80073CFA] Failed to remove UWP app: $ProgramName - $_"
    }
}

# Fetch installed EXE/MSI programs
$installedPrograms = @(Get-InstalledPrograms -Keyword $Keyword)

# Fetch installed UWP apps
$installedUWPApps = @(Get-UWPApps -Keyword $Keyword)

if (-not $installedPrograms -and -not $installedUWPApps) {
    Write-Output "[ERROR 0x80070490] Program Not Found: '$Keyword'. Please check the program name and try again."
    exit 0x80070490
}

# Stop any running processes associated with the program
Stop-RunningProcess -ProgramName $Keyword

# Uninstall EXE/MSI programs
$installedPrograms | ForEach-Object {
    Write-Output "[INFO] Uninstalling '$($_.Name)'..."
    Uninstall-Program -UninstallPath $_.UninstallPath -ProgramName $_.Name -IsMsiExec $_.IsMsiExec -Switches $Switches -WhatIf:$WhatIf
}

# Uninstall UWP apps
$installedUWPApps | ForEach-Object {
    Write-Output "[INFO] Removing UWP app '$($_.Name)'..."
    Uninstall-UWPApp -PackageFullName $_.PackageFullName -ProgramName $_.Name -WhatIf:$WhatIf
}

Start-Sleep -Seconds 5

# Write-Output "[INFO] Uninstallation process completed."