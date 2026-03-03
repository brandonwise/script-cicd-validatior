#!/bin/bash

echo "Application | Version"

# Function to list installed packages
list_installed_apps() {
    if command -v dpkg &>/dev/null; then
        # Debian/Ubuntu-based systems
        dpkg-query -W -f='${binary:Package} | ${Version}\n'
    elif command -v rpm &>/dev/null; then
        # RHEL/CentOS-based systems
        rpm -qa --qf '%{NAME} | %{VERSION}\n'
    elif command -v pacman &>/dev/null; then
        # Arch-based systems
        pacman -Q | awk '{print $1" | "$2}'
    elif command -v zypper &>/dev/null; then
        # OpenSUSE-based systems
        zypper se --installed-only | awk '{if (NR>2) print $3" | "$4}'
    else
        echo "Unsupported package manager!"
        exit 1
    fi
}

# List installed applications
list_installed_apps

# Check for Parallels and list shared applications
if [ -d "/Applications (Parallels)" ]; then
    echo "Checking Parallels Shared Applications..."
    find "/Applications (Parallels)" -type l -exec basename {} \; | awk -F'.app' '{print $1" | Shared (Parallels)"}'
fi

exit 0