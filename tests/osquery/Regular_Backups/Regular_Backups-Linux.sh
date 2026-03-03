#!/bin/bash

# Check the status of rsync.service
status_rsync=$(systemctl is-active rsync.service 2>/dev/null)
id_rsync=$(systemctl show -p Id rsync.service 2>/dev/null | cut -d'=' -f2)

# Check the status of rsyncd.service
status_rsyncd=$(systemctl is-active rsyncd.service 2>/dev/null)
id_rsyncd=$(systemctl show -p Id rsyncd.service 2>/dev/null | cut -d'=' -f2)

# Determine the health status
if [ -z "$id_rsync" ] && [ -z "$id_rsyncd" ]; then
    health_status="NOT Installed"
elif [ "$status_rsync" != "active" ] && [ "$status_rsyncd" != "active" ]; then
    health_status="Service inactive"
else
    health_status="Service running"
fi

# Output the health status
echo "Health Status: $health_status"