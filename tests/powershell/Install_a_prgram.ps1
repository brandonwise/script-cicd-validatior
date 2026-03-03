param (
    [string]$exePath,
    [string]$arguments = "/S",  # Default argument
	[string]$appName,
    [switch]$delete
)

# Function to check if the file is an .exe
function Is-ExeFile {
    param (
        [string]$filePath
    )
    return $filePath -match "\.exe$"
}

function Is-AppInstalled {
    param (
        [string]$name
    )

    $installedApps = Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*,
                                      HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\* |
                      Select-Object DisplayName

    foreach ($app in $installedApps) {
        if ($app.DisplayName -like "*$name*") {
            return $true
        }
    }
    return $false
}

# Error codes
$ERROR_INVALID_PATH = 1
$ERROR_NOT_EXE = 2
$ERROR_ALREADY_INSTALLED = 3
$ERROR_INSTALLATION_FAILED = 4

# Check if the file path is valid
if (-not (Test-Path $exePath)) {
    Write-Error "Error $ERROR_INVALID_PATH : The specified file path does not exist: $exePath"
    exit $ERROR_INVALID_PATH
}

# Check if the file is an .exe
if (-not (Is-ExeFile -filePath $exePath)) {
    Write-Error "Error $ERROR_NOT_EXE : The specified file is not an .exe file: $exePath"
    exit $ERROR_NOT_EXE
}

if (Is-AppInstalled -name $appName) {
    Write-Error "Error $ERROR_ALREADY_INSTALLED : $appName is already installed. It can't be installed again"
	exit $ERROR_ALREADY_INSTALLED
}

try {
    # Start the installation process
    Start-Process -FilePath $exePath -ArgumentList $arguments -Wait
    Write-Output "Installation completed successfully."

    # Delete the .exe file if the -delete parameter is passed
    if ($delete) {
        Remove-Item $exePath -Force
        Write-Output "The .exe file has been deleted."
    }
} catch {
    Write-Error "Error $ERROR_INSTALLATION_FAILED : An error occurred during the installation: $_"
    exit $ERROR_INSTALLATION_FAILED
}