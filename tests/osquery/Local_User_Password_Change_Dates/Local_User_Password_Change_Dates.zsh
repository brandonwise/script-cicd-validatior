#!/bin/zsh

# Loop through each user in the local directory
dscl . -list /Users | while read -r username; do
    # Skip macOS system users (_*, daemon, etc.)
    if [[ "$username" == _* || "$username" == "daemon" || "$username" == "nobody" ]]; then
        continue
    fi

    # Check if the user exists
    if ! id "$username" &>/dev/null; then
        echo "User $username does not exist"
        continue
    fi

    # Get the home directory
    user_dir=$(dscl . -read /Users/"$username" NFSHomeDirectory 2>/dev/null | awk '{print $2}')

    # Get the Primary Group ID
    primary_gid=$(dscl . -read /Users/"$username" PrimaryGroupID 2>/dev/null | awk '{print $2}')

    # Get the User ID
    user_id=$(id -u "$username" 2>/dev/null)

    # Check Authentication Authority
    auth_authority=$(dscl . -read /Users/"$username" AuthenticationAuthority 2>/dev/null)

    # Check if user_id is within the range (100 <= user_id < 1000)
    if [[ "$user_id" -lt 100 || "$user_id" -ge 1000 ]]; then
        continue
    fi

    # Check if the user is a local user (does not have "Active Directory" or "Open Directory" as auth authority)
    if [[ "$auth_authority" != *"Active Directory"* && "$auth_authority" != *"Open Directory"* ]]; then
        # AuthenticationAuthority should NOT contain "Active Directory" or "Open Directory"
        if [[ "$user_dir" == /Users/* ]] && [[ "$user_id" -ge 501 ]] && [[ "$primary_gid" -ge 20 ]]; then
            # Get the last password change date
            last_password_change=$(dscl . -read /Users/"$username" accountPolicyData 2>/dev/null | \
                grep -A1 passwordLastSetTime | tail -1 | awk '{print $2}' | \
                xargs -I{} date -jf "%s" {} "+%m/%d/%Y %I:%M %p" 2>/dev/null)

            # Print result
            if [ -n "$last_password_change" ]; then
                echo "$username|$last_password_change"
            else
                echo "$username|No password set"
            fi
        fi
    fi
done
