#!/bin/bash

corCaneta=vermelha

case $corCaneta in
	vermelha | verde)
		echo "Com essa cor de caneta, você não pode fazer a prova.";;
	preta | azul)
		echo "Boa prova!!";;
	*)
		echo "Que cor de caneta é essa?!";;
esac

