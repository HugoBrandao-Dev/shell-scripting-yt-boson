#!/bin/bash

function quadrado {
	read -p "Digite um número entre 20 e 30: " numero

	if [ $numero -ge 20 ] && [ $numero -le 30 ]
	then
		echo $[  $numero * $numero ]
	else
		echo "ERRO: Valor fora do intervalo válido."
	fi
}

valor=`quadrado`

echo $valor

