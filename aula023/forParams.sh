#!/bin/bash

# Mostra a contagem de valores do início (primeiro parâmetro) até o fim (segundo parâmetro).

if [ $# -ne 2 ]
then
	echo "ERRO: A quantidade de parâmetros é inválida (precisa de 2)."
else
	inicio=$1
	fim=$2
	
	if [ $inicio -eq $fim ]
	then
		echo "ERRO: Valores inválidos para a contagem."
	elif [ $inicio -lt $fim ]
	then
		echo "Contagem incremental [$inicio - $fim]:"
		for (( i=$inicio; i<=$fim; i++ ))
		do
			echo $i
		done
	else
		echo "Contagem decremental [$fim - $inicio]:"
		for (( i=$inicio; i>=$fim; i-- ))
		do
			echo $i
		done
	fi
fi

