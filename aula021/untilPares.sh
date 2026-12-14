#!/bin/bash

var=20

echo "Valores pares:"
until [ $var -eq 0 ]
do
	echo $var
	var=$[ $var - 2 ]
done

