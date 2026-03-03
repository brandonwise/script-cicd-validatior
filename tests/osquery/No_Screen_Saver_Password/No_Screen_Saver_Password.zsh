#!/bin/zsh

# Function to check if a user has a screen saver password set
check_screensaver_password() {
  local user=$1
  local domain=$(dscl . -read /Users/"$user" OriginalNodeName 2>/dev/null | awk '{print $2}' | sed 's/.*\///')

  local askForPassword=$(sudo -u "$user" defaults -currentHost read com.apple.screensaver askForPassword 2>/dev/null)

  if [[ "$askForPassword" != "1" ]]; then
    echo "$domain\\$user"
  fi
}

# Get the list of local users
users=$(dscl . list /Users | grep -v '^_' | grep -v 'daemon\|nobody\|root')

# Loop through each user and check their screen saver password setting
for user in $users; do
  # Exclude system users
  if id -u "$user" >/dev/null 2>&1 && [[ $(id -u "$user") -ge 500 ]]; then
    # Check if the user has a screen saver password set
    check_screensaver_password "$user"
  fi
done
