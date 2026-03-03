#!/bin/bash
# Define the file name inside the script
			file_name="test_file.txt"  # Change this to the file you want to search for (e.g., "notepad.exe")
			
			# Function to search for a file
			find_file() {
			
			# Search in common directories
			local common_dirs=("/bin" "/usr/bin" "/usr/local/bin" "/etc" "$HOME" "/opt")
			for dir in "${common_dirs[@]}"; do
			if [[ -f "$dir/$file_name" ]]; then
			echo "$(realpath "$dir/$file_name")"
			return 0
			fi
			done
			
			# Perform a full system search
			local found_file=$(find / -name "$file_name" 2>/dev/null | head -n 1)
			if [[ -n "$found_file" ]]; then
			echo "$found_file"
			return 0
			fi
			
			# If no file is found
			echo "Not found."
			return 1
			}
			
			# Call the function
			find_file