#!/usr/bin/env bash
set -eou pipefail

reverse=
index=-1

read -r -p "Enter a word: " original
len="${#original}"

for ((i=0; i<len; i++)); do
  reverse+="${original:$index:1}"
  ((index--))
done

if [[ "${original,,}" == "${reverse,,}" ]]; then
  echo "Palindrome"
else
  echo "Not a palindrome"
fi
