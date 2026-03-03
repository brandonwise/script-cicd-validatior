#!/bin/zsh
# Get the free disk space for each mounted filesystem
df -h | grep '^/dev/' | awk '{print $1 " | " $4}'