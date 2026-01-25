#!/bin/bash

if [ $# -ne 2 ] ; then
	echo "Error: expect 2 arguments" >&2 ; exit 1
fi

if [[ "$1" == '-e' ]] ; then
	result=$(getent passwd "$2")
	if [ -z $result ] ; then
		echo "no"
	else
		echo "yes"
	fi
elif [[ "$1" == '-i' ]] ; then
	getent passwd "$2";
else echo  "Error: unknown flag" >&2 ; exit 1 ; fi	
