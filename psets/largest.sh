#!/usr/bin/env bash
set -eou pipefail

directory=$1

if [[ -d "$directory" ]]; then
  largestfile=0
  filename=
  for item in "${directory}"/*; do
    size=$(stat --format "%s" "$item")
    if [[ "$size" -gt "$largestfile" ]]; then
      largestfile="$size"
      filename=$(stat --format "%n" "$item")
    fi
  done
fi

echo "$filename" "$size"
