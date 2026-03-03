#!/bin/bash

# Function to extract Java version details
get_java_version() {
    local java_bin="$1"
    local version_output

    if [[ -x "$java_bin" ]]; then
        version_output=$("$java_bin" -version 2>&1 | head -n 1)
        if [[ "$version_output" =~ \"([0-9]+\.[0-9]+).*\" ]]; then
            echo "Java(TM) ${BASH_REMATCH[1]}"
        else
            echo "Unknown Java version at $java_bin"
        fi
    fi
}

# Check if `java` command is available
if command -v java &>/dev/null; then
    get_java_version "$(command -v java)"
fi

# Check installed packages based on package manager
if command -v dpkg &>/dev/null; then
    dpkg-query -W -f='${binary:Package} | ${Version}\n' | grep -i "java" | awk -F' | ' '{print "Java(TM) " $2}'
elif command -v rpm &>/dev/null; then
    rpm -qa | grep -i "java" | awk -F'-' '{print "Java(TM) " $2}'
elif command -v pacman &>/dev/null; then
    pacman -Q | grep -i "java" | awk '{print "Java(TM) " $2}'
elif command -v zypper &>/dev/null; then
    zypper se --installed-only | grep -i "java" | awk '{print "Java(TM) " $3}'
fi

# Check common Java installation paths
for java_bin in $(find /usr/lib/jvm /opt /usr/java -name "java" -type f 2>/dev/null); do
    get_java_version "$java_bin"
done

exit 0