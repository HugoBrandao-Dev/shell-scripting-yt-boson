#!/bin/bash

nome=$(whiptail \
	--title "Entrada de nome do usuário" \
	--inputbox "Digite seu nome:" \
	--fb 10 60 3>&1 1>&2 2>&3)
statusSaida=$?

if [ $statusSaida = 0 ]
then
	echo "Nome digitado: $nome"
else
	echo "Entrada cancelada..."
fi

