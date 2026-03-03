#!/bin/zsh

# Get the system environment variables and format them with '|'
env_variables=$(printenv | awk -F= '{print $1 "=" $2}' | tr '\n' '|')

# Remove the trailing '|'
env_variables=${env_variables%|}

# Print the result
echo "$env_variables"



