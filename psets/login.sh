#!/usr/bin/env bash
set -euo pipefail

username="admin"
password="secret"

for i in 1 2 3; do
  read -r -p "Enter your username: " u
  echo "Enter your password:"
  read -r -s  p
  echo
  if [[ "$u" == "$username" ]] && [[ "$p" == "$password" ]]; then
    echo "Access granted"
    exit 0
  else
    echo "Access denied"
    fi
done

exit 1
