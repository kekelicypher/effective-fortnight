#!/usr/bin/env bash

set -eou pipefail

sum=0

while true; do
  read -r -p "Enter number(q to quit): " number
  if [[ "$number" == 'q' ]]; then
    break 
  elif [[ "$number" =~ ^[0-9]*$ ]]; then
    ((sum+=number))
  else
    echo "Invalid number"
  fi
done

echo "$sum"
