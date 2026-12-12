#!/bin/bash
# Verifica se existe a pasta $HOME e escreve na tela seu conteúdo

if [ -d $HOME ]
then
	echo "Seu diretório home existe e o conteúdo é:"
	ls -l $HOME
else
	echo "Diretório não encontrado."
fi

