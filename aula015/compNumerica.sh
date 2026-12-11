#!/bin/bash

var1=10
var2=15

if [ $var1 -gt 8 ]
then
	echo "A variável de valor $var1 é maior que 8."
fi

if [ $var1 -eq $var2 ]
then
	echo "Os valores $var1 e $var2 são iguais."
else
	echo "Os valores $var1 e $var2 são diferentes."
fi

