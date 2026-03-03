#!/bin/bash

echo "Hostname: $(hostname)"

# Detect active network interfaces (excluding loopback)
interfaces=$(ip -o link show | awk -F': ' '{print $2}' | grep -Ev "lo|docker|veth|br-|virbr")

echo "Current IP Addresses:"
for iface in $interfaces; do
    # Get IPv4 address using ip command
    ip_addr=$(ip -4 -o addr show "$iface" | awk '{print $4}' | cut -d/ -f1)

    # If IP is still empty, check AWS metadata service (Amazon Linux case)
    if [[ -z "$ip_addr" && -f /sys/devices/virtual/dmi/id/product_uuid ]]; then
        ip_addr=$(curl -s http://169.254.169.254/latest/meta-data/local-ipv4)
    fi

    # Print only if an IP was found
    if [[ -n "$ip_addr" ]]; then
        echo "$iface: $ip_addr"
    fi
done
