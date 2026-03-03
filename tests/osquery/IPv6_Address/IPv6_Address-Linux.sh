#!/bin/bash
 
get_ipv6() {
   # Try 'ip' command first
   if command -v ip &> /dev/null; then
       ip -6 addr show scope global | awk '/inet6/ {print $2}' | cut -d/ -f1 | head -n 1
   # Fallback to 'ifconfig'
   elif command -v ifconfig &> /dev/null; then
       ifconfig | awk '/inet6 / && !/fe80/ {print $2}' | head -n 1
   # Final fallback to 'hostname -I'
   elif command -v hostname &> /dev/null; then
       hostname -I | tr ' ' '\n' | grep ':' | head -n 1
   else
       echo "No suitable command found"
   fi
}
 
# Call the function and handle no result
IPV6=$(get_ipv6)
echo "${IPV6:-No IPv6 address found}"