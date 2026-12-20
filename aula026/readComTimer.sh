#!/bin/bash

echo "Digite seu nome:"

if read -t 5 nome
then
	echo "Olá, $nome, tudo bem?"
else
	echo "Você demorou mais de 5 segundos para responder!"
fi

