# Descrição
Plataforma: YouTube  
Curso: Curso de Shell Scripting - Programação em Linux  
Professor: Fábio dos Reis (Bóson Treinamentos)  
Tipo de ensino: Online  
Carga horária: N/A [31 vídeos]  

## Aulas

### Aula 002 - Variáveis de Ambiente e comandos env, unset e echo

Variáveis criadas em um shell não podem ser lidas, por padrão, por outro sell (bash <-> sh)  

Comandos usados para mostrar as variáveis ambientes:
```sh
env
```

e
```sh
printenv
```

Para exportar uma variável global
```sh
export VARIÁVEL
```

Para remover uma variável de ambiente com comando unset:
```sh
unset VARIÁVEL
```

### Aula 003 - Array - Variáveis de Ambiente com múltiplos valores

Para criar uma arrays
```sh
NOME=(VAL_1 VAL_2 VAL_3 ...)
```

Adiciona um novo item a uma array:
```sh
NOME[ÍNDICE+1] # Na posição
```

Mostra valores do array:
```sh
echo ${NOME[ÍNDICE]} # Mostra somente um valor naquela posição.
echo ${NOME[*]} # Mostra todos os valores do array.
```

Remove valores do array:
```sh
unset NOME[ÍNDICE] # Exclui um valor (daquela posição)
unset NOME[*] # Exclui todo o array.
```

### Aula 004 - Aliases e Funções no bash

Os alias não funcionam muito bem em scripts e, sim, diretamente no terminal. Já a função  
funciona bem nos dois casos.
Ao reiniciar o PC, alias e funções são apagados.

Cria um alias:
```sh
alias NOME='COMANDOS' # Caso haja mais de 1 comando, usar ; para separá-los.
```

Usa um alias:
```sh
alias NOME
```

Exclui um alias:
```sh
unalias NOME
```

Cria uma função:
```sh
NOME_FUNCAO() {
    COMANDOS
}
```

Executa uma função
```sh
NOME_FUNCAO # Não precisa de ()
```

## Informações adicionais


