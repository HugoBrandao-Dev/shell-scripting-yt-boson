#!/bin/bash

usuario1="doralice"
usuario2="lubuntuhugo"

if ls /home/$usuario1
then
	echo "Diretório do usuário $usuario1 encontrado!"
elif ls /home/$usuario2
then
	echo "Diretório do usuário $usuario2 é que foi encontrado"
else
	echo "Nenhum dos dois diretórios foi encontrado!"
fi

