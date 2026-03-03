#!/bin/zsh

# Get the country code from system preferences
country_code=$(defaults read /Library/Preferences/.GlobalPreferences.plist Country)

# Check if the country code was retrieved successfully
if [[ -n "$country_code" ]]; then
    echo "$country_code"
else
    echo "Undefined"
fi