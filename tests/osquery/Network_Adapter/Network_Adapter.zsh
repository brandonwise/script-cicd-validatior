#!/bin/zsh
 
interfaces=$(ifconfig -l)
macs=()
 
for iface in ${(z)interfaces}; do
 mac=$(ifconfig "$iface" | awk '/ether/ {print $2}')
 [[ -n "$mac" ]] && macs+=$mac
done
 
echo "${(j:|:)macs}"