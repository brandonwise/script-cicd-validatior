#!/bin/bash
 
# Get IPv4 address of the primary network interface
ip=$(hostname -I | awk '{print $1}')
 
# Print IPv4 address
echo "$ip"