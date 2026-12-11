#!/bin/bash

fruta=abacate
var1=''

if [ -n $fruta ]
then
	echo "Variável não está vazia, contém o valor $fruta."
else
	echo "Variável está vazia."
fi

if [ -z $var1 ]
then
	echo "Variável está vazia."
else
	echo "Variável não está vazia."
fi

