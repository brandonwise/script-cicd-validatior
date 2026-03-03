# Usage: .\Create-FileIndex.ps1 -DirectoryToScan "C:\" -OutputFile "C:\file_index.csv" -HashAlgorithm "SHA256" -ExcludedDirectories "Windows,System32,Temp" -ExcludedExtensions "log,tmp"

param (
    [string]$DirectoryToScan,
    [string]$OutputFile,
    [string]$HashAlgorithm,
    [string]$ExcludedDirectories,
    [string]$ExcludedExtensions
)

# Convert comma-separated exclusions into arrays
$excludedDirs = $ExcludedDirectories -split ","
$excludedExts = $ExcludedExtensions -split ","

# Function to check if a file should be excluded
function Should-Exclude($file) {
    # Check for excluded directories
    foreach ($dir in $excludedDirs) {
        if ($file -like "$DirectoryToScan\$dir*") {
            return $true  # Exclude
        }
    }

    # Check for excluded extensions
    foreach ($ext in $excludedExts) {
        if ($file -match "\.$ext$") {
            return $true  # Exclude
        }
    }

    return $false  # Do not exclude
}

# Select hashing algorithm
$hashAlgo = switch ($HashAlgorithm) {
    "MD5" { "MD5" }
    "SHA1" { "SHA1" }
    "SHA256" { "SHA256" }
    "SHA512" { "SHA512" }
    default {
        Write-output "Error Code 1 : Unsupported hash algorithm: $HashAlgorithm"
        exit 1
    }
}

# Ensure output file is empty before writing
try {
 Set-Content -Path $OutputFile -Value "" -Force -ErrorAction "Stop"
}catch { 
	Write-Output "Error Code 2: $($_.Exception.Message)"
 exit 1
}

# Scan files and compute hashes

Get-ChildItem -Path $DirectoryToScan -Recurse -File -ErrorAction SilentlyContinue | ForEach-Object {
    $filePath = $_.FullName

    if (!(Should-Exclude $filePath)) {
        try {
            $hash = Get-FileHash -Path $filePath -Algorithm $hashAlgo | Select-Object -ExpandProperty Hash
            if ($hash) {		
              #  "$filePath,$hash" | Out-File -Append -FilePath $OutputFile
				
				# Properly format output to prevent spacing issues
                $formattedOutput = "$filePath,$hash"
                [System.Text.Encoding]::UTF8.GetString([System.Text.Encoding]::UTF8.GetBytes($formattedOutput)) | Out-File -Append -FilePath $OutputFile -Encoding utf8	
            }
        } catch {
            write-output " Error Code 3: $($_.Exception.Message)"
			
			exit 1
        }
    }
}

Write-output "File indexing completed. Results saved in $OutputFile"

exit 0;