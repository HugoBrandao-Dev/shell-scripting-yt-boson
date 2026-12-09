#!/bin/bash

var1=100
var2=30
result=`echo "scale=4; $var1 / $var2" | bc`

echo "Resultado: $result"

