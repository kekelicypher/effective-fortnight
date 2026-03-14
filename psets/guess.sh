#!/usr/bin/env bash
set -eou pipefail

randomInt="$RANDOM"

randomInt=$((randomInt % 10))
attempts=1

while true; do
  read -r -p "Enter your guess: " guess
  if ! [[ "$guess" =~ ^[0-9]*$ ]]; then
    echo "Invalid"
  elif [[ "$guess" -eq "$randomInt" ]]; then
    echo "Correct"
    echo "Attempts: ${attempts}"
    break ``
  else
    echo "Incorrect"
    ((attempts++))
  fi  
done

