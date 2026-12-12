#!/bin/bash

usuario=tobias
caminho=$HOME/.bashrc

if [ $USER = $usuario ] && [ -w $caminho ]
then
	echo "$usuario tem permissão de alteração!!"
else
	echo "O usuário $usuario não tem permissão."
fi

