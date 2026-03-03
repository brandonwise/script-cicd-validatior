#!/bin/bash

# Get the country code from the system locale settings using localectl
country_code=$(localectl status | grep "System Locale" | awk -F'[_.]' '{print $2}')

# Check if the country code was retrieved successfully and is not 'UTF-8'
if [[ -n "$country_code" && "$country_code" != "UTF-8" ]]; then
    echo "$country_code"
else
    echo "Undefined"
fi