#!/usr/bin/env bash
set -eou pipefail

fact=1

while true; do
  read -r -p "Enter a number: " number

  if [[ "$number" -lt 0 ]]; then
    echo "Invalid number"
    unset number
  else
    break 
  fi
done

for ((i=number; i>=1; i--)); do
  ((fact*=i))
done

echo "$fact"
