#!/bin/bash

# Function to get the modification date and time (hours and minutes) of a file
get_modification_date() {
    local file="$1"
    if [[ -f "$file" ]]; then
        stat --format="%y" "$file" | cut -d' ' -f1,2 | cut -d':' -f1,2
    else
        echo "File not found: $file"
    fi
}

# Example usage
get_modification_date "/home/ubuntu/microsoft.gpg"
