# Function to check the current PowerShell language mode
				function Get-LanguageMode {
				$languageMode = $ExecutionContext.SessionState.LanguageMode
				Write-Output "$languageMode"
				}
				
				# Call the function
				Get-LanguageMode