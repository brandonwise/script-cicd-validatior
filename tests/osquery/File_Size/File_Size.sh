#!/bin/bash
 
# Function to get the file size in MB
get_file_size_mb() {
   local file="$1"
   if [[ -f "$file" ]]; then
      size_bytes=$(stat --format="%s" "$file")
       size_mb=$(awk "BEGIN {print $size_bytes / (1024*1024)}")
       echo "${size_mb} MB"
   else
       echo "File not found: $file"
   fi
}
 
# Example usage
get_file_size_mb "/home/ubuntu/microsoft.gpg"