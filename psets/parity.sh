#!/usr/bin/env bash
set -euo pipefail

read -r -p "Enter a number: " num

if [[ -n "$num" ]]; then
  if (( "$num" % 2 == 0 )); then
    echo "Even"
  else
    echo "Odd"
  fi
else
  echo "Empty"
fi
