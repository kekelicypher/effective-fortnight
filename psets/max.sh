#!/usr/bin/env bash
set -eou pipefail

read -r -p "Enter #1: " num1
read -r -p "Enter #2: " num2

if (( "$num1" > "$num2" )); then
  echo "$num1"
elif (( "$num2" > "$num1" )); then
  echo "$num2"
else
  echo "Equal"
fi


