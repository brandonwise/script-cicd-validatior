# Define the file name inside the script
			$fileName = "notepad.exe"  # Change this to the file you want to search for (e.g., "testfile.txt")
			
			function Find-File {
			param ([string]$FileName)
			
			# Search in common directories
			$commonDirs = @(
			"$Env:SystemRoot\System32",
			"$Env:SystemRoot",
			"$Env:ProgramFiles",
			"$Env:ProgramFiles(x86)",
			"$Home",
			"C:\Users\Public"
			)
			
			foreach ($dir in $commonDirs) {
			$candidate = Join-Path -Path $dir -ChildPath $FileName
			if (Test-Path -Path $candidate) {
			Write-Output "$candidate"
			return
			}
			}
			
			# Full system search
			try {
			$searchResult = Get-ChildItem -Path $Env:SystemDrive\ -Recurse -Filter $FileName -ErrorAction SilentlyContinue | Select-Object -First 1
			if ($searchResult) {
			Write-Output "$($searchResult.FullName)"
			} else {
			Write-Output "Not found."
			}
			} catch {
			Write-Output "Directory|Error|An error occurred during the search: $_"
			}
			}
			
			# Call the function with the file name
			Find-File -FileName $fileName