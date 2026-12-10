#!/bin/bash

var1=121
var2=2
var3=$[$var1 * $var2]

echo $var3

# exit 6
exit $var3 # Retorna o código de saída 6 (utilizar echo $? para ver o status).

