#!/bin/bash

if dialog --title "Caixa Yes / No" --yesno "Escolha Sim ou Não" 10 25
then
	echo "Você escolheu Sim"
else
	echo "Você escolheu Não"
fi

