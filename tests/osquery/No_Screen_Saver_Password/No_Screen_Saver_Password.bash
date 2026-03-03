#!/bin/bash

# Function to check if a user has a screen saver password set
check_screensaver_password() {
  local user=$1
  local home_dir=$(eval echo ~$user)
  local screensaver_file="$home_dir/.xscreensaver"

  if [[ -f "$screensaver_file" ]]; then
    local ask_for_password=$(grep -i "lock:" "$screensaver_file" | awk '{print $2}')
    if [[ "$ask_for_password" != "True" ]]; then
      echo "$user"
    fi
  else
    echo "$user"
  fi
}

# Get the list of local users
users=$(getent passwd | awk -F: '$3 >= 1000 && $3 < 65534 {print $1}')

# Loop through each user and check their screen saver password setting
for user in $users; do
  check_screensaver_password "$user"
done