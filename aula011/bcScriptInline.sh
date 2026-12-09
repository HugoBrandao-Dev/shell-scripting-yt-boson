#!/bin/bash

var1=6
var2=5
var3=4

# 1º EOF = INÍCIO
# 2º EOF = FIM

result=`bc << EOF
scale=4
a1=($var1 * $var2)
b1=($var3 + $var1)
a1+b1
EOF
`

echo "Resultado: $result"
