#!/bin/bash

# Define possible Chrome config directories
CHROME_CONFIG_DIRS=("/home/ec2-user/.config/google-chrome" "/home/ubuntu/.config/google-chrome")
EXTENSION_DIR="Extensions"

# Iterate over possible Chrome config directories
for CHROME_CONFIG_DIR in "${CHROME_CONFIG_DIRS[@]}"; do
    if [ -d "$CHROME_CONFIG_DIR" ]; then
        # Loop through user profiles (Default, Profile 1, Profile 2, etc.)
        for profile in "$CHROME_CONFIG_DIR"/*; do
            if [ -d "$profile/$EXTENSION_DIR" ]; then
                echo "Profile: $(basename "$profile")"
                
                # Enumerate all installed extensions
                for extension in "$profile/$EXTENSION_DIR"/*; do
                    if [ -d "$extension" ]; then
                        EXT_ID=$(basename "$extension")

                        # Find version folder
                        VERSION=$(ls "$extension" | sort -V | tail -n 1)

                        echo "  - Extension ID: $EXT_ID"
                        echo "    Version: $VERSION"
                    fi
                done
            fi
        done
    else
        echo "Chrome configuration directory not found: $CHROME_CONFIG_DIR"
    fi
done