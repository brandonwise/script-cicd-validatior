#!/bin/zsh

# Run csrutil status and capture output
sip_status=$(csrutil status 2>&1)

# Check if the command executed successfully
if [[ $? -eq 0 ]]; then
    echo $sip_status
else
    echo "Error: Unable to determine SIP status. Are you running this on macOS?"
fi