#!/usr/bin/env bash

read -r -p "Enter your name: " username

if [[ -z "$username" ]]; then
	echo "You didn't enter a name"
else
	echo Hello, "$username"
fi

