#!/usr/bin/env bash
set -eou pipefail

read -r -p "Enter a number: " count

if [[ -z "$count" ]]; then
  echo "Empty"
  exit 1
elif [[ "$count" == *[^0-9]* ]]; then
  echo "Not a valid digit"
  exit 2
fi

for((i=count; i>=0; i--))
do
  echo $i
done
exit 0
