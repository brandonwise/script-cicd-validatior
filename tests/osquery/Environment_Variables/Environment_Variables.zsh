#!/bin/zsh

# Retrieve and display environment variable names and values separated by |
printenv | awk -F= '{print $1 "|" $2}'