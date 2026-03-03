#!/bin/zsh

# Get the current date in seconds since epoch
current_date=$(date +%s)

# Print the header
echo "AccountName|DaysUntilExpiration"

# Loop through each user listed in dscl
dscl . -list /Users | while read -r username; do
    # Check if the user is a local user by verifying the home directory
    user_dir=$(dscl . -read /Users/"$username" NFSHomeDirectory 2>/dev/null | awk '{print $2}')
    if [[ "$user_dir" == /Users/* ]]; then
        # Get account expiration date in seconds since epoch
        expiration_date=$(dscl . -read /Users/"$username" accountPolicyData 2>/dev/null | grep -A1 expirationDate | tail -1 | awk '{print $2}' | xargs -I{} date -jf "%s" {} +%s 2>/dev/null)

        # Check if expiration date is valid
        if [ -n "$expiration_date" ] && [ "$expiration_date" -gt 0 ]; then
            # Calculate the number of days until expiration
            days_until_expiration=$(( (expiration_date - current_date) / 86400 ))
            echo "$username|$days_until_expiration"
        else
            # If no expiration date, mark as TBD
            echo "$username|TBD"
        fi
    fi
done
