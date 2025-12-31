#!/bin/bash

for i in {1..20}
do
	read -p "Enter number $i: " num
	
	if [ "$i" -eq 1 ]; then
		max=$num
		min=$num
	fi	
	
	if [ "$num" -gt $max ]; then
		max=$num;
	fi
	
	if [ "$num" -lt $min ]; then
		min=$num;
	fi
done

echo "Max is $max"
echo "Min is $min"

