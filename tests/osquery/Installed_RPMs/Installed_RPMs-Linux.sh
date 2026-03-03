#!/bin/bash

# Detect OS Type
if command -v rpm &> /dev/null; then
    # RHEL-based systems (CentOS, RHEL, Amazon Linux, Rocky, AlmaLinux)
    echo "Detected RHEL-based system. Fetching RPM package list..."
    rpm -qa --qf '%{NAME}-%{VERSION}-%{RELEASE}\n'

elif command -v dpkg-query &> /dev/null; then
    # Debian-based systems (Ubuntu, Debian)
    echo "Detected Debian-based system. Fetching DEB package list..."
    dpkg-query -W -f='${Package}-${Version}\n'

else
    echo "Unsupported Linux distribution. Could not detect RPM or DPKG package manager."
    exit 1
fi