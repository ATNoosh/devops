#!/bin/bash

read -p "Enter a number: " num

if [ "$num" -gt 10 ]; then
	echo "The number is larger than ten"
elif [ "$num" -eq 10 ]; then
	echo "The number is equal to ten"
else
	echo "The number is smaller than ten"
fi
