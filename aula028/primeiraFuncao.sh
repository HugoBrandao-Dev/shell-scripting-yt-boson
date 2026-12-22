#!/bin/bash

function mensagem {
	echo "Hugo Brandão"
}

for (( i=1; i<=10; i++ ))
do
	echo $i
	mensagem
	echo
done

echo "Função executada com sucesso!"

