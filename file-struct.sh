#!/bin/bash

mkdir struct && cd struct

for ((i=0; i<= 9; i++)) do
    mkdir $i
done
mkdir A && touch A/text3.txt
touch 3/text.txt
touch 4/text2.txt



cd .. && tar -cf file-struct.tar -C struct . && rm -rf struct
exit 0