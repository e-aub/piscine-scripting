#!/bin/bash
is_number() {
  [ "$1" -eq "$1" ] 2>/dev/null
}

if [ "$#" -ne 2 ]; then
  echo "Error: two numbers must be provided"
  exit 1
fi

if ! is_number "$1" || ! is_number "$2"; then
  echo "Error: both arguments must be integers"
  exit 1
fi

if [ "$2" -eq 0 ]; then
  echo "Error: division by zero is not allowed"
  exit 1
fi

echo "$1 / $2" | bc
