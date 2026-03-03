#!/bin/bash

model_name=$(grep -m1 "model name" /proc/cpuinfo | awk -F': ' '{print $2}')
cpu_family=$(grep -m1 "cpu family" /proc/cpuinfo | awk -F': ' '{print $2}')
family_name=$(echo "$model_name" | grep -oE 'Xeon|Core|Pentium|Celeron|Ryzen|EPYC|Athlon')

echo "$family_name | Family $cpu_family"
