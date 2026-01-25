#!/bin/bash
number_regex='^[0-9]+$'

if [[ "$#" -eq 1 && $1 =~ $number_regex ]]  && (( $1 >= 1 && $1 <= 100)); then
	to_guess=$1
	for (( i=5; i >= 1; i-- )); do
		echo "Enter your guess ($i tries left):"
		read guess

		if [[ "$guess" =~ $number_regex ]] && (( $guess >= 1 && $guess <= 100)) ; then
			if [[ $guess -eq $to_guess ]] ; then
				echo "Congratulations, you found the number in $(( 5 - i + 1 )) moves!"
				exit 0
			elif [[ $guess -gt $to_guess ]] ; then
				echo "Go down"
			elif [[ $guess -lt $to_guess ]] ; then
				echo "Go up"
			fi
		else
			((i++))
		fi
	done
	echo "You lost, the number was $to_guess" && exit 0
else 
	echo "Error: wrong argument" && exit 1
fi
