#!/bin/bash

read -p "Enter a number: " num

if [[ ! "$num" =~ ^-?[0-9]+([.][0-9]+)?$ ]]; then
	echo "Error: the input is not a valid number"
	exit 1
fi

if (( $(echo "$num > 10" | bc -l) )); then
	echo "The number is larger than ten"
elif (( $(echo "$num == 10" | bc -l) )); then
	echo "The number is equal to ten"
else
	echo "The number is smaller than ten"
fi
