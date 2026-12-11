#!/bin/bash

nome="lubuntuhugo"

if test $USER = $nome
then
	echo "Olá, $nome."
else
	echo "Nome inválido."
fi

