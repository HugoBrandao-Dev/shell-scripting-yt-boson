#!/bin/bash

printf "%s" "Qual é o seu nome? "
read nome

printf "%s" "Qual é a sua idade? "
read idade

echo

printf "Nome: %s\nIdade: %s\n" $nome $idade


