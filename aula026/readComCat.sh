#!/bin/bash

cont=1
cat nomes.txt | while read l
do
	echo "Linha $cont: $l"
	cont=$[ $cont + 1 ]
done

