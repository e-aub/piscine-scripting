#!/bin/bash
if [ $# -lt 1 ]; then
    echo "Error: No file provided"
    exit 0
fi

FILE="$1"

if [[ -e "$FILE" ]]; then
    echo "File exists"
else
    echo "File does not exist"
    exit 0
fi



if [[ -r "$FILE" ]]; then
    echo "File is readable"
else
    echo "File is not readable"
fi

if [[ -w "$FILE" ]]; then
    echo "File is writable"
else
    echo "File is not writable"
fi

if [[ -x "$FILE" ]]; then
    echo "File is executable"
else
    echo "File is not executable"
fi
