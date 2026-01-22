#!/bin/bash

array=(red blue green white black)

if [[ $# -ne 1 ]]; then
    echo "Error"
    exit 0
fi

if [[ ! $1 =~ ^[0-9]+$ ]]; then
    echo "Error"
    exit 0
fi

index=$(( $1 - 1 ))
if (( index < 0 || index >= ${#array[@]} )); then
    echo "Error"
    exit 0
fi

echo "${array[index]}"
