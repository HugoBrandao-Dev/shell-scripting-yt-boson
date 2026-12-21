#!/bin/bash

nome=$(whiptail --title "Dados pessoais" --inputbox "Informe seu nome completo:" --fb 10 50 3>&1 1>&2 2>&3)
statusSaida=$?

if [ $statusSaida = 0 ]
then
	echo "O nome digitado foi: $nome"
else
	echo "Entrada cancelada pelo usuário."
fi

