#!/bin/bash

# === CONFIGURATION ===
TARGET_HASH="$1"  # Hash to match (e.g., SHA256)
HASH_CMD="sha256sum"  # Or "md5sum", "sha1sum", etc.

if [ -z "$TARGET_HASH" ]; then
  echo "Usage: $0 <target_hash>"
  exit 1
fi

echo "Searching for processes matching hash: $TARGET_HASH"
echo "Using hash command: $HASH_CMD"
echo ""

# Iterate over all PIDs
for pid in $(ls /proc | grep -E '^[0-9]+$'); do
  exe_path="/proc/$pid/exe"
  cmdline_path="/proc/$pid/cmdline"
  maps_path="/proc/$pid/maps"

  # Skip if the executable path is invalid
  if [ ! -e "$exe_path" ]; then
    continue
  fi

  # Get hash of the executable
  exe_real_path=$(readlink -f "$exe_path")
  if [ ! -f "$exe_real_path" ]; then
    continue
  fi

  calc_hash=$($HASH_CMD "$exe_real_path" | awk '{print $1}')
  if [ "$calc_hash" == "$TARGET_HASH" ]; then
    echo "== Match Found =="
    echo "PID: $pid"
    echo "Process: $(basename "$exe_real_path")"
    echo "Executable Path: $exe_real_path"

    # Command line arguments
    if [ -r "$cmdline_path" ]; then
      cmdline=$(tr '\0' ' ' < "$cmdline_path")
      echo "Command Line: $cmdline"
    else
      echo "Command Line: [Access Denied]"
    fi

    # Shared libraries (modules)
    if [ -r "$maps_path" ]; then
      echo "Modules:"
      awk '/\.so/ && /r.x/ { print $NF }' "$maps_path" | sort | uniq
    else
      echo "Modules: [Access Denied]"
    fi

    echo ""
  fi
done