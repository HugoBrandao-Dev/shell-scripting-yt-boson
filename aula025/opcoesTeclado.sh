#!/bin/bash

while [ -n "$1" ]
do
	case "$1" in
		-a) echo "Opção selecionada: A";;
		-b) echo "Opção selecionada: B";;
		-c) echo "Opção selecionada: C";;
		-*) echo "Erro: Opção incorreta.";;
	esac
	shift
done

