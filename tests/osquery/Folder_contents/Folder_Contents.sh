#!/bin/bash

# Function to get folder contents
get_folder_contents() {
    local folder="$1"
    if [[ -d "$folder" ]]; then
        ls -1 "$folder" | paste -sd "|" -  # Lists files and directories separated by "|"
    else
        echo "Folder not found: $folder"
    fi
}

# Example usage
get_folder_contents "/home/ec2-user/chrome-extension"
