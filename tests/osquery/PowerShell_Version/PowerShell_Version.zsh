#!/bin/zsh
# Find PowerShell binary
pwsh_path=$(find /usr /opt /usr/local /Applications -type f -name "pwsh" 2>/dev/null)

# If PowerShell binary is found, print its version number only
if [[ -n "$pwsh_path" ]]; then
  "$pwsh_path" -Command '$PSVersionTable.PSVersion.ToString()'
else
  echo "PowerShell not found"
fi

