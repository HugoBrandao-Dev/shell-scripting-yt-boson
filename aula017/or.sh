#!/bin/bash
# Subtitui um arquivo se o mesmo estiver vazio ou se forma mais recente (cria um backup).

corCaneta=azul

if [ $corCaneta = preta ] || [ $corCaneta = azul ]
then
	echo "Você pode fazer a prova."
else
	echo "Você NÃO pode fazer a prova. Sua caneta é $corCaneta"
fi

