#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Error: The script only works with two arguments!"
    exit 0
fi

num1=$1
num2=$2

if ! [[ "$num1" =~ ^-?[0-9]+$ && "$num2" =~ ^-?[0-9]+$ ]]; then
    echo "Error: Only two numeric arguments are acceptable!"
    exit 0
fi

if [ "$num1" -lt "$num2" ]; then
    echo "$num1 < $num2"
elif [ "$num1" -gt "$num2" ]; then
    echo "$num1 > $num2"
else
    echo "$num1 = $num2"
fi
