#!/bin/bash

if whiptail --title "Tipo de instalação" --yes-button "Completa" --no-button "Personalizada" --yesno "Escolha o tipo de instalação que você deseja fazer." --fb 10 50
then
	echo "Instalação completa..."
else
	echo "Instalação personalizada..."
fi

