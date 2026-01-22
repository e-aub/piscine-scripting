#!/bin/bash
nohup cat facts | grep "moon" && echo "The moon fact was found!" >> output.txt &

#if ["$? -eq 0"]
#	then echo "The moon fact was found!" >> output.txt
#	fi

