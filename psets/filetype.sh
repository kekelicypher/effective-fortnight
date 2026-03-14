#!/usr/bin/env bash
set -eou pipefail

read -r -p "Enter a path: " filepath

if [[ -f "$filepath" ]]; then
  echo "File"
elif [[ -d "$filepath" ]]; then
  echo "Directory"
else
  echo "Neither" 
fi
