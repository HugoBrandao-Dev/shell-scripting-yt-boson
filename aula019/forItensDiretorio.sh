#!/bin/bash

caminho=/home/lubuntuhugo/*

for item in $caminho
do
  if [ -d $item ]
  then
    echo "$item é um diretório."
  else
    echo "$item é um arquivo."
  fi
done

