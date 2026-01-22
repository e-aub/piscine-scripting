#!/bin/bash
mkdir hard-perm && cd hard-perm
mkdir 0 3 A
touch 1 2 4 5 6 7 8 9
cd hard-perm
chmod 401 0 A
chmod 402 1 9
chmod 604 2 8
chmod 777 3
chmod 510 4 7
chmod 460 5 6

ls hard-perm -l --time-style=long-iso | awk 'BEGIN{OFS=" "} NR > 1 {print $1, $6, $7, $8}'
#dr-------x 2023-02-07 15:34 0
