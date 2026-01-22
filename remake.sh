#!/bin/bash
if [[ "$#" -ne 1 || ! -d $1 ]] then echo "Error"; exit 1 ; fi

cd $1
touch ciao
chmod 442 ciao
touch -t 01010001 ciao

mkdir mamma
chmod 777 mamma
touch -t 01020001 mamma

touch guarda
chmod 400 guarda
touch -t 01030001 guarda

touch come
chmod 642 come
touch -t 01040001 come

mkdir mi
chmod 452 mi         # dr--r-x-w-
touch -t 01050001 mi

touch diverto
chmod 421 diverto    # -r---w---x
touch -t 01060001 diverto
