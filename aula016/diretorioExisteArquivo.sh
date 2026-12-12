#!/bin/bash

dir=$HOME

if [ -e $dir ]
then

	echo "Objeto existe."

	if [ -f $dir ]
	then
		echo "É um arquivo!"
	else
		echo "É um diretório!"
	fi

else

	echo "Objecto não existe."

fi

