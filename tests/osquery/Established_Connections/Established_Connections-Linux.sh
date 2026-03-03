#!/bin/bash
 
# === Configuration ===
EXCLUDED_PROCESSES=("sshd" "curl")
EXCLUDED_IP_PREFIXES=("127." "10." "192.168.")
 
# Friendly process names
declare -A DISPLAY_NAMES=(
  ["chrome"]="Google Chrome"
  ["firefox"]="Mozilla Firefox"
  ["wget"]="Wget"
  ["curl"]="cURL"
  ["sqlservr"]="SQL Server"
  ["falcon-sensor"]="CrowdStrike Falcon"
)
 
# === Determine tool ===
if command -v ss &>/dev/null; then
    CONN_CMD="ss -tnp state established"
elif command -v netstat &>/dev/null; then
    CONN_CMD="netstat -tunp 2>/dev/null | grep ESTABLISHED"
elif command -v lsof &>/dev/null; then
    CONN_CMD="lsof -i -n -P | grep ESTABLISHED"
else
    echo "No suitable connection tool found."
    exit 1
fi
 
# === Parse and filter connections ===
eval "$CONN_CMD" | while read -r line; do
    case $CONN_CMD in
        *ss*)
            remote_ip_port=$(echo "$line" | awk '{print $5}')
            pid=$(echo "$line" | grep -oP 'pid=\K[0-9]+')
            ;;
        *netstat*)
            remote_ip_port=$(echo "$line" | awk '{print $5}')
            pid=$(echo "$line" | awk '{print $7}' | cut -d'/' -f1)
            ;;
        *lsof*)
            remote_ip_port=$(echo "$line" | awk '{print $(NF-2)}')
            pid=$(echo "$line" | awk '{print $2}')
            ;;
    esac
 
    [[ -z "$pid" || -z "$remote_ip_port" ]] && continue
 
    exe_path=$(readlink -f "/proc/$pid/exe" 2>/dev/null)
    proc_name=$(basename "$exe_path")
    [[ -z "$proc_name" ]] && continue
 
    for ex_proc in "${EXCLUDED_PROCESSES[@]}"; do
        [[ "$proc_name" == "$ex_proc" ]] && continue 2
    done
 
    ip_part="${remote_ip_port%:*}"
    for prefix in "${EXCLUDED_IP_PREFIXES[@]}"; do
        [[ "$ip_part" == "$prefix"* ]] && continue 2
    done
 
    display_name="${DISPLAY_NAMES[$proc_name]}"
    [[ -z "$display_name" ]] && display_name="$proc_name"
 
    echo "$proc_name | $display_name | $remote_ip_port"
    # To print just IP and port separately, use:
    # echo "$ip_part | ${remote_ip_port##*:}"
done