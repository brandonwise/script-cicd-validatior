#!/bin/bash
# bad_script.sh -- triggers ShellCheck and shfmt
VAR1=unused
if [ "$VAR1" = "something" ]; then echo "bad format";fi
