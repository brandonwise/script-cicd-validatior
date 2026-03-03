# PowerShell script to get the country code in pipe-separated format
			# Get the current culture information
			$localeInfo = [System.Globalization.CultureInfo]::CurrentCulture.Name
			
			if ($localeInfo -match '([a-z]{2})-([A-Z]{2})') {
			$languageCode = $matches[1]
			$countryCode = $matches[2]
			Write-Output "$countryCode"
			} else {
			Write-Output "Undefined"
			}