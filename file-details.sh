#!/bin/bash
mkdir hard-perm && cd hard-perm
mkdir 0 3 A
touch 1 2 4 5 6 7 8 9
mkdir hard-perm
ls -l --time-style=long-iso | awk 'BEGIN{OFS=" "} NR > 1 {print $1, $6, $7, $8}'
#dr-------x 2023-02-07 15:34 0
