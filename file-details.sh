#!/bin/bash
ls hard-perm -l --time-style=long-iso | awk 'BEGIN{OFS=" "} NR > 1 {print $1, $6, $7, $8}'
#dr-------x 2023-02-07 15:34 0
