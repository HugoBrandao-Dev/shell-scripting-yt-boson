#!/bin/bash

nome=$(dialog --inputbox "Digite seu nome:" 10 25 --stdout)
statusSaida=$?

if [ $statusSaida = 0 ]
then
	echo $nome
else
	echo "Opção cancelar."
fi

