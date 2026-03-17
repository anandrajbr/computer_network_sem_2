#!/bin/bash

read -p "Enter a number: " n

reverse=0

while [ "$n" -ne 0 ]
do
    remainder=$(( n % 10 ))
    reverse=$(( reverse * 10 + remainder ))
    n=$(( n / 10 ))
done

echo "Reverse of the number is: $reverse"
