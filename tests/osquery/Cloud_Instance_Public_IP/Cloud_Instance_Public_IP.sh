#!/bin/bash

# Function to fetch public IP from different sources
fetch_public_ip() {
    local urls=(
        "http://169.254.169.254/latest/meta-data/public-ipv4"
        "http://169.254.169.254/latest/meta-data/network/interfaces/macs/$(curl -s --max-time 2 http://169.254.169.254/latest/meta-data/network/interfaces/macs/ | head -n 1)/public-ipv4"
        "https://api64.ipify.org"
        "https://ifconfig.me"
        "https://ipinfo.io/ip"
    )

    for url in "${urls[@]}"; do
        ip=$(curl -s --max-time 2 "$url")
        if [[ "$ip" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
            echo "$ip"
            return
        fi
    done

    echo ""
}

# Fetch public IP once
public_ip=$(fetch_public_ip)

# Display result
if [[ -n "$public_ip" ]]; then
    echo "$public_ip"

fi
