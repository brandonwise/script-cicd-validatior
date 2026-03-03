#!/bin/zsh

# Get the current date in seconds since epoch
current_date=$(date +%s)

# Loop through each local user
dscl . -list /Users | while read -r username; do
    # Check if the user is a local user
    user_dir=$(dscl . -read /Users/"$username" NFSHomeDirectory 2>/dev/null | awk '{print $2}')
    if [[ "$user_dir" == /Users/* ]]; then
        # Get the last password change date in seconds since epoch
        last_password_change=$(dscl . -read /Users/"$username" accountPolicyData 2>/dev/null | grep -A1 passwordLastSetTime | tail -1 | awk '{print $2}' | xargs -I{} date -jf "%s" {} +%s 2>/dev/null)
        
        # Check if the last password change date is valid
        if [ -n "$last_password_change" ]; then
            # Calculate the number of days since the password was last changed
            days_since_password_change=$(( (current_date - last_password_change) / 86400 ))
            echo "$username|$days_since_password_change"
        else
            echo "$username|"
        fi
    fi
done