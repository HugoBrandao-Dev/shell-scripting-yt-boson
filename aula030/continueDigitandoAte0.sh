#!/bin/bash

valores=()

read -p "Digite um número entre 1 e 10 [0 - Sair]: " num

until [ $num -eq 0 ]
do
	if [ $num -le 10 ]
	then
		# Adiciona o novo valor na posição vazia do array (depois da última).
		valores[ ${#valores[@]} ]=$num
	else
		echo "ERRO: O valor digitado é maior que 10."
		break
	fi

	read -p "Digite um número entre 1 e 10 [0 - Sair]: " num
done
echo
echo "Valores válidos informados: ${valores[*]}"

soma=0

for n in "${valores[@]}"
do
	soma=$((soma + n))
done

echo "Somatório dos valores: $soma"

