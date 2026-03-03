#!/bin/bash

if command -v pwsh >/dev/null 2>&1; then
  pwsh --version
else
  echo "PowerShell is not installed"
fi


