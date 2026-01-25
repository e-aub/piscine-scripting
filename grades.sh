#!/bin/bash

if [ $# -ne 1 ] ;then
	echo "Error: expect 1 argument only!" >&2 && exit 1;
fi

declare -a names grades

for (( i = 1; i <= $1; i++ )); do
	read -p "Student Name #$i: " name
       	read -p "Student Grade #$i: " grade

	if ! [[ $grade =~ ^[0-9]+$ ]] || (( grade < 0 || grade > 100 )); then
        	echo "Error: The grade '$grade' is not a valid input. Only numerical grades between 0 and 100 are accepted." >&2 ; exit 1
    	fi
	
	names+=("$name")
    	grades+=("$grade")	
done

for (( i=0; i < $1; i++ )); do
    g=${grades[i]}
    n=${names[i]}

    if (( g >= 90 )); then
        echo "$n: You did an excellent job!"
    elif (( g >= 70 )); then
        echo "$n: You did a good job!"
    elif (( g >= 50 )); then
        echo "$n: You need a bit more effort!"
    else
        echo "$n: You had a poor performance!"
    fi
done
