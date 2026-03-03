#!/bin/bash

# Get the current date in seconds since epoch
current_date=$(date +%s)

# Loop through each local user
while IFS=: read -r username _; do
    # Get the last password change date in seconds since epoch
    last_password_change=$(chage -l "$username" | grep "Last password change" | awk -F: '{print $2}' | xargs -I{} date -d {} +%s 2>/dev/null)
    
    # Check if the last password change date is valid
    if [ -n "$last_password_change" ]; then
        # Calculate the number of days since the password was last changed
        days_since_password_change=$(( (current_date - last_password_change) / 86400 ))
        echo "$username|$days_since_password_change"
    else
        echo "$username|"
    fi
done < <(getent passwd | awk -F: '$3 >= 1000 && $3 < 65534 {print $1}')