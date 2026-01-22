#!/bin/bash

array=(red blue green white black)

if [[ $# -ne 1 ]]; then
    echo "Error"
    exit 1
fi

if [[ ! $1 =~ ^[0-9]+$ ]]; then
    echo "Error"
    exit 1
fi

index=$(( $1 - 1 ))
if (( index < 0 || index >= ${#array[@]} )); then
    echo "Error"
    exit 1
fi

echo "${array[index]}"
