#!/bin/bash

do_add() {
	echo "$1 + $2" | bc
}

do_sub() {
	echo "$1 - $2" | bc
}

do_mult() {
	echo "$1 * $2" | bc
}

do_divide() {
	echo "$1 / $2" | bc
}

number_regex='^-?[0-9]+([.][0-9]+)?$'
op_regex='^\+|\-|\*|/$'

if [ $# -ne 3 ]; then
	echo "Error: expect 3 arguments" >&2
	exit 1
fi

if ! [[ $1 =~ $number_regex && $3 =~ $number_regex ]]; then
	echo "Error: invalid number" >&2
	exit 4
fi

if ! [[ $2 =~ $op_regex ]]; then
	echo "Error: invalid operator" >&2
	exit 3
fi

if [[ "$2" == "/" ]] && echo "$3 == 0" | bc -l | grep -q 1; then
	echo "Error: division by 0" >&2
	exit 2
fi

case "$2" in
	"+")
		do_add "$1" "$3"
		;;
	"-")
		do_sub "$1" "$3"
		;;
	"*")
		do_mult "$1" "$3"
		;;
	"/")
		do_divide "$1" "$3"
		;;
esac
