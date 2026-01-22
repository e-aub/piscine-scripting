#!/bin/bash
shopt -s extglob
echo !(*.txt) | tr ' ' '\n'  > filtered_files.txt
