#!/bin/bash
 
SYSTEM_TYPE=$(uname -m)
CPU_INFO=$(lscpu | awk -F: '
/Model name/ {MODEL=$2; gsub(/^ +| +$/, "", MODEL)}
/CPU MHz/ {SPEED=$2 " MHz"; gsub(/^ +| +$/, "", SPEED)}
/Socket\(s\)/ {PROCESSORS=$2; gsub(/^ +| +$/, "", PROCESSORS)}
/Core\(s\) per socket/ {CORES=$2; gsub(/^ +| +$/, "", CORES)}
/Thread\(s\) per core/ {THREADS_PER_CORE=$2; gsub(/^ +| +$/, "", THREADS_PER_CORE)}
END {
    LOGICAL_CORES=CORES * THREADS_PER_CORE * PROCESSORS
    print "'"$SYSTEM_TYPE"'" " | " MODEL " | " SPEED " | " PROCESSORS " | " CORES " | " LOGICAL_CORES
}')
 
echo "$CPU_INFO"