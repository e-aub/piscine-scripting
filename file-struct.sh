#!/bin/bash

mkdir struct && cd struct

for ((i=0; i<= 9; i++)) do
    mkdir $i
done
mkdir -p A/text3.txt
mkdir 3/text.txt
mkdir 4/text2.txt



cd .. && tar -cf file-struct.tar struct/* && rm -rf struct
exit 0