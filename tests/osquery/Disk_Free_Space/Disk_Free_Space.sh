#!/bin/bash
# Get the free disk space for each mounted filesystem
df -h --output=source,avail | grep '^/dev/' | awk '{print $1 " | " $2}'