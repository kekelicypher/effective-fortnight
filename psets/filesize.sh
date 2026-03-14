#!/usr/bin/env bash

read -r -p "Enter a filename: " filename

if [[ -f "$filename" ]]; then
  stat --format "%s" "$filename"
else
  echo "File not found"
fi
