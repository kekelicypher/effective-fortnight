#!/usr/bin/env bash
set -eou pipefail

read -r -p "Enter a string: " string

len="${#string}"
index=-1
reverse=
for (( i=0; i<len; i++ )); do
  reverse+="${string:$index:1}"
  ((index--))
done

echo "$reverse"
