#!/bin/bash

sistema=$(dialog --menu "Escolha o sistema:" 20 35 15 \
1 "Linux" \
2 "BSD" \
3 "Solaris" \
4 "Android" --stdout)

if [ $sistema -eq 1 ]
then
	echo "Linux"
elif [ $sistema -eq 2 ]
then
	echo "FreeBSD"
elif [ $sistema -eq 3 ]
then
	echo "Solaris"
else
	echo "Android"
fi

