#!/bin/bash		
mkdir change-struct && cd change-struct		
for ((i=0; i<= 9; i++)) do		
    mkdir $i		
done		
mkdir A && touch A/text3.txt 3/text.txt 4/text2.txt

mkdir 0_to_3 6_to_9
cp -r ./1 ./8
mv 0 1 2 3 0_to_3/
mv 6 7 8 9 6_to_9/

mv A new_folder
rmdir 5

tar -cf change-struct.tar * && mv change-struct.tar ../	 && cd .. && rm -r change-struct
exit 0