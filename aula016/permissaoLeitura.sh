#!/bin/bash

caminho=/etc/passwd

if [ -f $caminho ]
then
	echo "É um arquivo."

	if [ -r $caminho ]
	then
		echo "Tem permissão de leitura."
		tail -5 $caminho
	else
		echo "Não tem permissão de leitura."
	fi

else
	echo "Não existe ou não é um arquivo."
fi

