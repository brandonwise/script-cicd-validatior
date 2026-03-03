#!/bin/bash

# Initialize the output variable
output=""

# Check if dmidecode is available and use it
if command -v dmidecode &> /dev/null; then
    if sudo dmidecode -t chassis | grep -i "laptop"; then
        output="True"
    else
        output="False"
    fi
# If dmidecode is not available, check if lshw is installed
elif command -v lshw &> /dev/null; then
    if sudo lshw -class system | grep -i "laptop"; then
        output="True"
    else
        output="False"
    fi
# Fallback to checking /sys/class/dmi/id if both dmidecode and lshw are unavailable
elif [ -d /sys/class/dmi/id ]; then
    if grep -i "laptop" /sys/class/dmi/id/sys_vendor &> /dev/null || grep -i "laptop" /sys/class/dmi/id/product_name &> /dev/null; then
        output="True"
    else
        output="False"
    fi
else
    output="Neither dmidecode, lshw, nor /sys/class/dmi/id are available"
fi

# Output result in pipe-separated format
echo "$output"