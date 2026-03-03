#!/bin/bash

# Try getting the default gateway using ip command
if command -v ip &>/dev/null; then
    gateways=$(ip route | awk '/default/ {print $3}')
fi

# Fallback to route command if ip command fails
if [[ -z "$gateways" ]] && command -v route &>/dev/null; then
    gateways=$(route -n | awk '/^0.0.0.0/ {print $2}')
fi

# Fallback to netstat if available
if [[ -z "$gateways" ]] && command -v netstat &>/dev/null; then
    gateways=$(netstat -rn | awk '/^0.0.0.0/ {print $2}')
fi

# Special case for RHEL 9: Use nmcli if other methods fail
if [[ -z "$gateways" ]] && [[ -f /etc/redhat-release ]] && grep -q "release 9" /etc/redhat-release; then
    gateways=$(nmcli -t -f IP4.GATEWAY device show | awk -F: '{print $2}' | grep -v '^$')
fi

# Check if any gateway was found
if [[ -z "$gateways" ]]; then
    echo "No default gateway found."
    exit 1
fi

# Print the default gateways
echo "Default Gateway(s):"
echo "$gateways"