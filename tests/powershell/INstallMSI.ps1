param(
    [string]$MSIFile,
   [string]$Service,
   [string]$Arguments
)


$ErrorActionPreference = "Stop"

function Log-Message {
    param (
        [string]$Message,
        [string]$Type = "INFO"
    )
    Write-Output "[$Type] $Message"
}

function Error-Message {
    param (
        [string]$Message, 
		[int]$errorcode		
    )
    Write-error " $Message"
	exit $errorcode
}

if (-not $MSIFile) {
    Error-Message "Error code 40012: one or more missing mandatory parameters: FilePath." 40012
}

if (-not $Service) {
    Error-Message "Error 40012: one or more missing mandatory parameters: Service." 40012
}
    
   # Validate file existence
$currentPath = (Get-Location).Path
$MSIfilePath = Join-Path -Path $currentPath -ChildPath $MSIFile

if (-not (Test-Path $MSIfilePath)) {
    Error-Message "Error Code 2: File '$MSIFile' does not exist." 2
}
    # Validate file extension
    $Extension = (Get-Item $MSIfile).Extension
    if ($Extension -ne ".msi") {
    Error-Message "Error Code 2: The specified file '$MSIFile' is not a .msi file." 2
    }

    # Check if the service is already running
    if (Get-Service  | Where-Object { ($_.Name -eq $Service -or $_.DisplayName -eq $Service) -and $_.Status -eq 'Running' }) {
        Error-Message "Error Code 10: $Service is already running" 10
    }

    # Check if the program is already installed
    function Is-ProgramInstalled {
        param (
            [string]$ProgramName
        )
    
        $uninstallPaths = @(
            "HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*",
            "HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*"
        )
    
        foreach ($path in $uninstallPaths) {
            $installedPrograms = Get-ItemProperty -Path $path -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -match $Service
             }
            if ($installedPrograms) {
                return $true  # Program is already installed
            }
        }
    
        return $false  # Program is not installed
    }
    
        if (Is-ProgramInstalled -ProgramName $Service) {
            Error-Message "Error Code 3: $Service already installed" 3  
        }

    # Begin installation
    $MsiName = Split-Path -Path $MSIfilePath -Leaf
    $ArgumentList = "/i `"$MSIfilePath`" /qn /norestart"

    if ($Arguments) {
    $ArgumentList += " $Arguments"
    }

    Log-Message "Starting MSI installation for $MsiName"

    try{
        
        $process = New-Object System.Diagnostics.Process
        $process.StartInfo.FileName = "msiexec.exe"
        $process.StartInfo.Arguments = "$ArgumentList"
        $process.StartInfo.UseShellExecute = $false
        $process.StartInfo.RedirectStandardOutput = $true
        $process.StartInfo.RedirectStandardError = $true
        $process.StartInfo.CreateNoWindow = $true
    
        $process.Start()
        $process.WaitForExit()
    
        $exitCode = $process.ExitCode
    
        if ($exitCode -eq 0) {
            Log-Message "Installation Completed successfully for $MsiName file"
        } else {
            Error-Message "Error Code $exitCode : Installation Failed" $exitCode
			exit 1
        }

    } catch {
        Error-Message " $($_.Exception.Message)" 
        exit 1
    }    