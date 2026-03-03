#!/bin/zsh

# List only the short names of running services
launchctl list | awk 'NR>1 {print $3}'
