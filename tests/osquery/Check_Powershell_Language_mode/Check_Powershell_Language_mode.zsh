                       #!/bin/zsh
				
				# Check if PowerShell is installed
				if ! command -v pwsh &> /dev/null; then
				echo "PowerShell is not installed. Please install it to proceed."
				exit 1
				fi
				
				# Run PowerShell command to check language mode
				LANGUAGE_MODE=$(pwsh -Command '$ExecutionContext.SessionState.LanguageMode')
				
				# Display the language mode
				if [[ -n "$LANGUAGE_MODE" ]]; then
				echo " $LANGUAGE_MODE"
				else
				echo "Failed to retrieve the PowerShell Language Mode."
				fi