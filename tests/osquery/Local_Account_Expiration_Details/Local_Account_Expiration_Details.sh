#!/bin/bash

# Get the current date in seconds since epoch
current_date=$(date +%s)

# Print the header
echo "AccountName|DaysUntilExpiration"

# Loop through each local user
while IFS=: read -r username uid _; do
    # Check if the UID is within the range for local accounts (1000–65534)
    if [[ $uid -ge 1000 && $uid -lt 65534 ]]; then
        # Get account expiration date in seconds since epoch
        expiration_date=$(chage -l "$username" | grep "Account expires" | awk -F: '{print $2}' | xargs -I{} date -d {} +%s 2>/dev/null)
        
        # Check if the expiration date is valid
        if [ -n "$expiration_date" ] && [ "$expiration_date" -gt 0 ]; then
            # Calculate the number of days until expiration
            days_until_expiration=$(( (expiration_date - current_date) / 86400 ))
            echo "$username|$days_until_expiration"
        else
            # Account does not have an expiration date set
            echo "$username|TBD"
        fi
    fi
done < <(getent passwd | awk -F: '{print $1 ":" $3}')
