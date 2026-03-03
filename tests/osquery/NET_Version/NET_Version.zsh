#!/bin/zsh

# Common directories to check for .NET installations
directories=(
    /usr/local/share/dotnet
    /usr/share/dotnet
    /usr/local/lib/dotnet
)

highest_version=""

for dir in $directories; do
    if [ -d "$dir" ]; then
        # Find all version directories inside 'shared/Microsoft.NETCore.App'
        versions=$(find "$dir/shared/Microsoft.NETCore.App" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | awk -F/ '{print $NF}')
        
        # Compare versions to find the highest one
        for version in $versions; do
            if [[ "$highest_version" == "" || "$(printf "%s\n%s" "$highest_version" "$version" | sort -V | tail -n 1)" == "$version" ]]; then
                highest_version="$version"
            fi
        done
    fi
done

# If no versions found, check if dotnet CLI is available
if [[ "$highest_version" == "" ]]; then
    if command -v dotnet >/dev/null 2>&1; then
        highest_version=$(dotnet --list-sdks | awk '{print $1}' | sort -V | tail -n 1)
    fi
fi

# Output the highest version found
echo "$highest_version"

