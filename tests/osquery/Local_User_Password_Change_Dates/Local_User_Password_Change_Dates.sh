#!/bin/bash

# Function to check if a user exists
user_exists() {
    id "$1" &>/dev/null
}

# Function to identify local users
identify_local_users() {
    # Using awk to identify local users based on UID >= 1000, valid home directory, and shell
    awk -F: '{
        if ($3 >= 1000 && $3 < 65534 && $6 ~ /^\/home\// && $7 !~ /nologin|false/) {
            print $1
        }
    }' /etc/passwd
}

# Loop through identified local users
identify_local_users | while read -r username; do
    # Check if the user exists on the system
    if user_exists "$username"; then
        # Get the last password change date
        last_password_change=$(chage -l "$username" 2>/dev/null | grep "Last password change" | awk -F: '{print $2}' | xargs)

        # Check if the last password change date is valid
        if [ -n "$last_password_change" ] && [ "$last_password_change" != "never" ]; then
            # Format the last password change date
            formatted_date=$(date -d "$last_password_change" +"%m/%d/%Y %I:%M %p" 2>/dev/null)
            echo "$username|$formatted_date"
        else
            echo "$username|No password set"
        fi
    else
        echo "$username|User does not exist"
    fi
done
