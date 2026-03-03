#!/bin/zsh

# Get model name
model_name=$(sysctl -n machdep.cpu.brand_string 2>/dev/null || echo "Unknown")

# Try to get cpu family (works on Intel Macs)
cpu_family=$(sysctl -n machdep.cpu.family 2>/dev/null || echo "N/A")

# Extract general family name from model
family_name=$(echo "$model_name" | grep -oE 'Xeon|Core|Pentium|Celeron|Ryzen|EPYC|Athlon|Apple')

# If Apple Silicon (model_name starts with "Apple"), set family name and override family ID
if [[ "$model_name" == Apple* ]]; then
    family_name="Apple Silicon"
    cpu_family="Apple"
fi

echo "$family_name | Family $cpu_family"
