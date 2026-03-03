#!/bin/zsh
 
# Check if the built-in display exists (only laptops have one)
if ioreg -lw0 | grep -q "AppleBacklightDisplay"; then
    output="True"
else
    output="False"
fi
 
# Output result
echo "$output"