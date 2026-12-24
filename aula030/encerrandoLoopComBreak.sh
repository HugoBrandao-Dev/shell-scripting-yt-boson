#!/bin/bash

for num in 1 2 3 4 5 6 7 8 9 10
do
	# Finaliza se o valor for igual a 6
	if [ $num -eq 6 ]
	then
		echo "Laço for finalizado"
		break
	else
		echo "Número: $num"
	fi
done
