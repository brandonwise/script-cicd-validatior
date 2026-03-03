#!/bin/zsh 
echo "Used Memory (%)"; vm_stat | grep "Pages active" | awk '{print $3}' | sed 's/\.//g' | awk '{print $1/1024/1024*100 "%"}'