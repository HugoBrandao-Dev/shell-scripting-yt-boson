#!/bin/bash

cidade=$(whiptail --title "Listagem de capitais" --checklist --fb \
"Quais cidades deseja visitar?" 15 50 5 \
"Rio de Janeiro" "Rio de Janeiro" ON \
"São Paulo" "São Paulo" OFF \
"Porto Alegre" "Rio Grande do Sul" OFF \
"Manaus" "Amazonas" ON \
"Belém" "Pará" OFF 3>&1 1>&2 2>&3)

status=$?

if [ $status = 0 ]
then
	echo "As cidades escolhidas foram: $cidade"
else
	echo "Entrada cancelada pelo usuário"
fi

