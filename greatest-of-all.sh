#!/bin/bash

largest=""
count=1

while [ $count -le 10 ]; do
    read -p "Enter a number: " num
    if ! [["$num" =~ ^[0-9]+$ ]]; then
        echo "ERROR: Invalid input only positive numerical characters are allowed"
        exit 1
    fi

    if [ $num -gt 10000 ]; then
        echo "ERROR: The number entered is too large"
        exit 1
    fi

    if [ -z "$largest" ]; then
        largest=$num
    fi

    if [ "$num" -gt "$largest" ]; then
        largest=$num
    fi

    ((count++))
done

echo "The largest number is: $largest"
