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

### Aula 005 - Arquivos de configuração profile, bashrc e outros

O escopo de um arquivo é definido na forma como se inicializa o bash.  
Há três formas de se iniciar o bash:
1. Login padrão na inicialização;
2. Interativo (o terminal, por exemplo);
3. Não-interativo para rodar scripts.

|Arquivo|Uso|
|-----|-----|
|`/etc/profile`|Arquivo de inicialização, executado durante o login e válido para todo o sistema; contém variáveis de ambiente e programas de inicialização.|
|`/etc/bashrc` ou `etc_bash.bashrc`|Arquivo de inicialização, válido para todo o sistema executador pelo .bashrc do usuário para cada shell bash iniciado. Contém funções e aliases.|
|`~/.bash_profile`|Se existir, será executado após `/etc/profile` durante o login.|
|`~/.bash_login`|Se o `.bash_profile` não existe, será executado automaticamente durante o login.|
|`~/.profile`|Se nenhum dos dois anteriores existirem, será executado automaticamente no login.|
|`~/.bashrc`|Executado automaticamente quando o bash é iniciado interativamente.|
|`~/.inputrc`|Contém variáveis e configuração do modo de operação do bash em relação às telas (vinculação).|
|`~/.bash_logout`|Executado automaticamente no logout.|

#### Shell de Login

Quando iniciado, procura por quatro arquivos de inicialização para processar seus comandos, na seguinte ordem:
1. `/etc/profile`
2. `~/.bash_profile`
3. `~/.bash_login`
4. `~/.profile`

#### Shell Interativo

Quando o bash é iniciado, ele não processa o arquivo `/etc/profile`; em vez disso, ele tenta executar o arquivo  
`.bashrc` no diretório do usuário atual.
Aliases e funções personalizadas podem ser inseridos dentro de `.bashrc`.
Também executa o arquivo global `/etc/bashrc`ou `/etc/bash.bashrc`, o qual configura algumas variáveis de ambiente  
locais.

#### Shell Não-Interativo

Quando inicializado, ele verifica a variável de ambiente `BASH_ENV` para descobrir se há comandos de inicialização  
a executar.
Por padrão, o valor desta variável não é configurado.

#### Resumo

Quando você se loga no sistema Linux, o shell bash acessa o arquivo de inicialização `/etc/profile`, e também  
os arquivos de inicialização locais do seu usuário, presentes no diretório home:
`~/.bash_login`, `~/.profile` e `~/.bash_profile`.  
Esses arquivos locais são todos opcionais e podem ser personalizados pelo usuário para incluir variáveis de  
ambiente e scripts de inicialização.  

### Aula 006 - Criando scripts simples - comando echo

A extensão `.sh` é opcional nos scripts.  

Para dar permissão de execução a um script:
```sh
chmod a+x NOME_SCRIPT.sh
```

Após dar permissão, é possível executar o script digitando somente (sem bash, no início):
```sh
CAMINHO/NOME_SCRIPT.sh # Deve ter o cabeçalho do bash
```

Exibe uma mensagem, sem pular para a próxima linha:
```sh
echo -n "MENSAGEM"
```

### Aula 007 - Usando variáveis nos scripts

Variáveis de usuário podem conter __até 20 caracteres__ no nome, e são _case-sensitive_.
O shell __determina automaticamente__ o tipo das variáveis criadas.
As variáveis criadas pelo usuário são __desalocadas__ quando termina a execução do script.

### Aula 008 - Redirecionar comandos para variáveis com a crase

O uso da crase (backtick) permite capturar retorno de variáveis de ambiente para dentro de uma variável. Ainda  
dentro da crase, dependendo do dado que se quer mostrar, é possível adicionar um formato de saída.  

```sh
arq=`date +%d%m%y%H%M` # Data com formato
ls -la ./ > log_$arq
```

### Aula 009 - Redirecionamento de entrada e saída de dados

`COMANDO > ARQUIVO` Envia a saída de um comando para um arquivo (__sobrescreve__).  
`COMANDO >> ARQUIVO` __Acrescenta__ a saída e um comando a um arquivo.  

`wc < ARQUIVO` O comando `wc` produz contagem de texto do arquivo, mostrando:
* Número de linhas no texto;
* Número de palavras;
* Número de bytes.  

Com o redirecionamento _inline_, os dados são redirecionados __na linha de comando__ em vez de um arquivo.
```sh
wc << EOF
>COMANDO
>COMANDO
EOF
```
No comando acima, EOF (End Of File) pode ser __qualquer outra__ palavra.

### Aula 010 - Cálculos aritméticos simples no bash

O __bash__ (não o bc) só trabalha com matemática de números inteiros. Sendo assim, retornará a __parte inteira__ de  
uma conta.
Para calcular algo usamos a notação `$[ CALCULO ]`.

```sh
var1=4
var2=2

result=$[$var1 * $var2]

# retorna 8
echo $result
```

É possível, também, mudar a ordem de prioridade através do uso de parênteses.

### Aula 011 - Usando a calculadora bc em scripts

Para usar a calculadora, usamos `bc`, e para sair usamos `quit`.  
Pode ser usada diretamento no terminal ou em um arquivo.

Para fazer calculos trazendo o ponto flutuante, usamos a variável `scale` que, por padrão, vem com o valor 0.  
A variável `scale` informa quantas casas decimais é para retornar e é definida no início do cálculo/arquivo,  
normalmente.

```sh
scale=4 # 4 casas decimais após a virgula
```

Para usar a bc em um script, usa a crase (backtick \`) para rodar o comando e atriuir seu valor a uma variável:
```sh
var1=`echo "scale=2; 2/5" | bc`
echo "Resultado: $var"
```

A técnica de scripts funciona bem para cálculos simples, mas em cálculos mais complexos é recomendável usar a técnica  
do redirecionamento de entrada _inline_, que também é possível dentro do próprio script.
```sh
var1=6
var2=4
var3=2

# IDENTIFICADOR - Marcam o início e o fim.
result=`bc << IDENTIFICADOR
scale=4
a1=($var1 * $var2)
b1=($var3 + $var1)
a1+b1
IDENTIFICADOR
`

echo "Resultado: $var4"
```

### Aula 012 - Status de saída dos comandos e o comando exit

Cada comando que roda no sheel usa um valor de status de saída para indicar ao shell que o __processo terminou__.  
O status de saída é um inteiro entre __0__ e __255__.

A variável especial `$?` armazena o valor do status de saída do __último comando__ executou.  
O status de saída de um comando executado com __sucesso é 0 (zero)__; se houver algum erro, será um inteiro positivo.  

|Código|Significado|
|-----|-----|
|`0`|Comando completado com sucesso|
|`1`|Erro geral desconhecido|
|`126`|O comando não pode ser executado (permissões)|
|`127`|Comando não encontrado|
|`130`|Comando finalizado com `Ctrl` + `c`|

Para ver o código de status de um comando, digite `echo $?` logo após o término de sua execução.
É possível alterar o último status código de status.
O comando `exit` permite especificar um __status de saída__.
```sh
# Encerra com status de saída 6
exit 6
```

### Aula 013 - Estrutura de decisão condicional if then else

A "condição" do if no Shell Script é diferente das linguagem de programação, uma vez que usa o __valor do status__  
de saída do comando para executar o bloco de comandos correspente.

#### Simples

```sh
if STATUS_SAÍDA_COMANDO
then
    COMANDOS
fi
```
__OU__
```sh
if STATUS_SAÍDA_COMANDO; then
    COMANDOS
fi
```

Para casos onde há mais de uma condição a ser válido, fazendo o uso de operadores lógicos (`||` e `&&`), usamos:  
```sh 
if [ CONDIÇÃO ] OPERADOR [ CONDIÇÃO ]
then
    COMANDOS
else
    COMANDOS
fi
```

Exemplo: Verificar se um valor está dentro de um intervalo ([20,30]).
```sh
numero=23
if [ $numero -ge 20 ] && [ $numero -le 30 ]
then
    echo "Valor válido"
else
    echo "Valor inválido"
fi
```

#### Composta

```sh
if STATUS_SAÍDA_COMANDO
then
    COMANDOS
else
    COMANDOS
fi
```
__OU__
```sh
if STATUS_SAÍDA_COMANDO; then
    COMANDOS
else
    COMANDOS
fi
```

### Aula 014 - Condicional aninhado if-then com elif

#### Aninhada

Em vez de ter de escrever declarações if-then separadas, você pode usar uma versão alternativa da seção else,  
chamada `elif`.
Apenas a primeira que retornar status de saída `0` terá a seção then correspondente executada.

```sh
if STATUS_SAÍDA_COMANDO_1
then
    COMANDOS_1
elif STATUS_SAÍDA_COMANDO_2
then
    COMANDOS_2
else
    COMANDOS_3
fi
```

### Aula 015 - Comparações numéricas e de strings com comando test

O comando `test` permite avaliar uma __condição__, que pode resultadar em um código de status de saída igual a __0__  
ou igual a __1__.
O `test` pode ser substituido por `[]`, onde a __condição deve estar envolta em espaços__ (um de cada lado da condição).

```sh
if test CONDIÇÃO
then
    COMANDOS
fi
```
__OU__

```sh
if [ CONDIÇÃO ]
then
    COMANDOS
else
    COMANDOS
fi
```
O comando `test` pode avaliar três classes de condições:
* Numéricas;
* Strings;
* Arquivos.

#### Comparações numéricas

Só é possível ser feita entre __números inteiros__.

|Significado|Shell Scripting|Equivalente em LPs\*|
|-----|-----|-----|
|Equal|n1 `-eq` n2|n1 `==` n2|
|Greater than or Equal|n1 `-ge` n2|n1 `>=` n2|
|Greater Than|n1 `-gt` n2|n1 `>` n2|
|Less than or Equal|n1 `-le` n2|n1 `<=` n2|
|Less Than|n1 `-lt` n2|n1 `<` n2|
|Not Equal|n1 `-ne` n2|n1 `!=` n2|

\* LPs - Linguagens de Programação.

#### Comparações de strings

|Shell Scripting|Descrição|
|-----|-----|
|str1 `=` str2|Verifica se são __iguais__|
|str1 `!=` str2|Verifica se são __diferentes__|
|str1 `<` str2|__Na ordem alfabética__, str1 vem __antes__ de str2?|
|str1 `>` str2|__Na ordem alfabética__, str1 vem __depois__ de str2?|
|`-n` str|Verifica se a string (str) tem comprimento __maior que zero__.|
|`-z` str|Verifica se a string (str) tem comprimento __igual a zero__.|

Formas de se criar uma variável __vazia__:
```sh
var1=""
var2=''
var3=
```

### Aula 016 - Comparando os arquivos e diretórios com o comando teste

As comparações de arquivos são o tipo de comparações mais poderosa e mais usadas em Shell Scripting.

Para pergarmos as últimas linhas de um arquivo, usamos o comando `tail`.
```sh
# - é obrigatório
tail -QTD_LINHAS ARQUIVO
```

Para exibir comandos com `whoami` e `username` nas mensagens, usamos `$()`.

#### Opções de verificação

|Verificação|Descrição|
|-----|-----|
|`-e` CAMINHO|Verifica se o caminho existe.|
|`-d` CAMINHO|Verifica se o caminho existe e se pertence a um __diretório__.|
|`-f` CAMINHO|Verifica se o caminho existe e se pertence a um __arquivo__.|
|`-s` CAMINHO|Verifica se o caminho existe e não está vazio.|
|`-r` CAMINHO|Verifica se o caminho existe e se possui __permissão de leitura__ para o usuário atual.|
|`-w` CAMINHO|Verifica se o caminho existe e tem __permissão de escrita__.|
|`-x` CAMINHO|Verifica se o caminho existe e tem __permissão de execução__.|
|`-O` CAMINHO|Verifica se o caminho existe e é propriedade do usuário atual.|
|`-G` CAMINHO|Verifica se o caminho existe e seu grupo padrão é o mesmo do usuário atual.|

#### Opções de comparação

|Comparação|Descrição|Significado|
|-----|-----|-----|
|CAMINHO\_1 `-nt` CAMINHO\_2|Verifica se CAMINHO\_1 é __mais novo__ que CAMINHO\_2.|nt = Newer Than|
|CAMINHO\_1 `-ot` CAMINHO\_2|Verifica se CAMINHO\_1 é __mais antigo__ que CAMINHO\_2.|os = Older Than|

### Aula 017 - Testar condições compostas com AND e OR (operadores lógicos)

Mesmos símbolos das linguagens de programação (`&&` `||`).

#### AND

```sh

# Cada um dos STATUS é resultado de uma condição.
if [ STATUS ] && [ STATUS ]
then
    COMANDOS
fi

```

#### OR

```sh

if [ STATUS ] || [ STATUS ]
then
    COMANDOS
fi

```

### Aula 018 - Comando case - teste de múltiplas condições

O comando `case` compara o valor de uma __variável__ ou __expressão__ com os valores da lista criada.

```sh
case VAR_EXP in
    VALOR_1)
        COMANDOS_1;;
    VALOR_2)
        COMANDOS_2;;
    VALOR_3 | VALOR_4) # Um dos dois
        COMANDOS_3;;
    *) # Default
        COMANDOS_4;;
esac
```

`|` significa que pode ser __um dos dois__.  
Para indicar o valor _default_, usamos `*)`.

### Aula 019 - Estrutura de Repetição for (loop)

```sh
for IDENTIFICADOR in LISTA
do
    COMANDOS
done
```

LISTA - Caso seja um valor literal e tenha uma palavra composta, usamos aspas para aglutinar a palavra. Ex.: `"pão de  
queijo"`. Pode usar as simples, também.

Em palavras compostas em listas, usamos aspas devido ao IFS (_Internal Field Separator_), a qual define uma lista de  
caracteres que o shell bash usa como separadores de campos.  
São eles, por padrão: __espaço__, __tabulação__, e ___newline___. É possível alterar essa lista de separadores.  

```sh
# arq1 já deve existir.
arquivo=/home/lubuntuhugo/arq1

# Salva os valores antigos.
IFS_OLD=$IFS

# Troca os valores padrão.
IFS=$'\n'

for nome in `cat $arquivo`
do
    echo "O nome é: $nome"
done

# Restaura os valores padrão.
IFS=$IFS_OLD
```

O `./` é relativo ao diretório __de onde__ se está tentando executar o arquivo .sh e não ao local do arquivo `.sh`. Sendo 
assim, ao tentar executar um arquivo `.sh` que está dentro de uma subpasta e que usa outro arquivo que está nessa mesma 
pasta através do `./`, tal comando pegará a referência da pasta atual.

### Aula 020 - Estrutura de Repetição While (loop)

```sh
while STATUS
do
    COMANDOS # Não esquecer o incremento ou decremento.
done
```

Para o __cálculo__ do incremento ou decremento, usou-se `$[]`.

### Aula 021 - Estrutura de Repetição Until (loop)

```sh
until STATUS
do
    COMANDOS # Não esquecer o incremento ou decremento.
done
```

"until" = "até"

### Aula 022 - Laço for no estilo linguagem C

```sh
for (( i=INICIO; CONDICAO; FACA ))
do
    COMANDOS
done
```

### Aula 023 - Ler dados do teclado - Parâmetros de linha de comando

É passado na linha de chamada do script.
São chamados de __parâmetros posicionais__ e são acessados através de seus __índices__. Sendo:

|Valor(es)|Descrição|
|-----|-----|
|`$0`|O próprio script.|
|`$1`...`$9`|Valores acessíveis e __menores que 10__.|
|`$(10)`...`$(n)`|Valores acessíveis e __maiores que 9__.|
|`$#`|Guarda a __quantidade__ de parâmetros da linha de comando.|

Exemplo:
`bash ./forEstiloC.sh 10`

### Aula 024 - Ler dados do teclado - Comando shift (deslocamento)

Ao usar o comando `shift`, rebaixa-se cada parâmetro em um posição, de modo que o valor da variável `$3` é movido para `$2`e `$2` é movido para `$1` e o valor `$1` é __descartado__.

```sh
i=1
while [ -n "$1" ]
do
    echo "O parâmetro $i tem o valor: $1"
    i=$[ $i + 1 ]
    shift
done
```

### Aula 025 - Ler dados do teclado - Opções de linha de comando

Opções são letras precedidas por um hífen que alteram o comportamento de um comando.
Para processar opções passadas ao script, vamos usar combinação dos comandos `case` e `shift`.

### Aula 026 - Comando read - Ler dados do teclado e de arquivos

#### Comando `reply`

A variável não precisa ser criada  antes.
Caso uma variável não seja passada, o valor será colocado na variável de ambiente `reply`.

#### Comando `printf`

`printf` também pode ser usado para exibir uma mensagem na tela, assim como o comando `echo`. Os comandos abaixo são
equivalentes:  
`printf "Olá, mundo!"`  
`echo "Olá, mundo!"`

Principais diferenças entre `printf`e `echo`:
|Característica|`echo`|`printf`|
|------|-----|-----|
|Quebra de linha|Adiciona automaticamente ao final um `\n`|Não adiciona o `\n`|
|Formatação|Apenas concatena e imprime texto|Suporta especificadores (`%s`, `%d` e `%.2f`), alinhamento e largura|
|Portabilidade|Inconsistente entre shell (Bash, Dash, Zsh) e sistemas (Linux vs. macOS|Padronizado pelo POSIX; funciona igualmente em praticamente qualquer ambiente.|
|Flags e escapes|Interpreação de `-n`, `-e` e `\t` varia conforme o shell|Interpreta escapes (`\n`, `\t`) de forma previsível na string de formato|

#### Read com texto

`read -p TEXTO` - Permite escrever um texto e já esperar uma entrada de dados do usuário.

#### Colocando o timer no read

É possível usar um timer junto com o `read`, basta utilizar a opção `-t`.  
`read -t TEMPO_SEGUNDOS`

#### Quantidade de caracteres informados

É possível ler uma quantidade fixa de caracteres, basta usar `-n`, seguido (junto) da quantidade a ser passada. Não sendo
necessário passar pressionar `Enter`.  
`read -n10 resposta` - espera 10 caracteres.

#### Esconder entrada

Para que, enquanto o usuário digita na tela, não apareça o que está sendo digitado, usamos a opção `-s` no `read`.  
`read -s VARIÁVEL`

```sh
printf "Digite sua senha: "
read -s senha
echo
echo "A senha digitada foi $senha"
```

#### `read` + `cat`

O comando read também pode ser usado para ler as linhas de um arquivo.

```sh
cont=1
cat nomes.txt | while read l # l é o representa a linha.
do
    echo "Linha $cont: $l"
    cont=$[ $cont + 1 ]
done
```

### Aula 027 - Criando caixas de diálogo TUI com whiptail no Linux

TUI - Text User Interface.
`whiptail` permite a criação de caixas de diálogo em `shell`.

Exemplo de estrutura onde as opções (descritas logo em seguida) são usadas:  
`whiptail --title "TITULO_JANELA" OPÇÃO "MENSAGEM_CORPO" --fp TAMANHO_LINHAS TAMANHO_COLUNAS`

Principais opções do `whiptail`:
|Opção|Descrição|
|-----|-----|
|`--msgbox`|Exibe uma caixa de mensagem só com o botão `OK`.|
|`--yesno`|Exibe uma caixa de mensagem com os botões `Sim` e `Não`.|
|`--infobox`|Exibe uma caixa de informação. Não tem um botão para sair, sendo necessário pressionar `Enter` até desaparecer para cima.|
|`--inputbox`|Exibe uma caixa de entrada de dados pelo teclado. Possui, também, dois botões. Sua estrutura muda consideravelmente, __ver o arquivo do script__. Ver também o subtópico dessa seção: "File Descriptors".|
|`--checklist`|Exibe uma série de itens e permite seleções múltiplas. Também se diferencia consideravelmente, __ver o script__.|

Subopções do `--yesno`:
|Subopção|Descrição|
|-----|-----|
|`--yes-button`|Renomeia o __primeiro__ botão|
|`--no-button`|Renomeia o __segundo__ botão|

Exemplo de estrutura onde as subopções são usadas:  
`whiptail --title "TITULO_JANELA" --yes-button "NOVO_YES" --no-button "NOVO_NO" --yesno "MENSAGEM" --fb TAMANHO_LINHA TAMANHO-COLUNA`

Para opções que exibam uma tela com __mais__ de um botão:
* O __primeiro__ retorna o valor `0`;
* O __segundo__ retorna o valor `1`.
Sendo possível usar esses valores dentro de uma __estrutura condicionais__.

Quando o whiptail começa a ficar grande, é possível usar a `\` para indicar continuação do comando (ver o script 
`--checklist`).

#### File Descriptors

Usados junto com o `--inpubox`.
Redirecionam o __erro padrão para a saída padrão (console)__, onde, por padrão, o whiptail direciona a saída dos dados para o erro padrão.
Servem, também, para descrever:
* Os arquivos abertos;
* Para onde vão os dados gerados dentro do arquivo.

### Aula 028 - Criando funções em scripts, parte 01

Podemos criar uma função fazendo uso, ou não, da palavra reservada `function`.

Sintaxe básica:
```sh
function NOME {
    COMANDOS
}

# Outra forma

NOME() {
    COMANDOS
}

```

### Aula 029 - Criando caixas de dialog TUI com `dialog`

Também permite a criação de caixas de diálogo. São usados na instalação de distros linux, software/aplicativos e pacotes.  
Ele __não__ vem instalado por padrão. Para instalá-lo:
```sh
sudo apt install dialog
```

As maiores diferenças, com relação ao `whiptail` estão no nome da chamada e no dimensionamento da janela.  

Os _widgets_ são as caixas de diálogo (serve tanto para o `whiptail` quanto para o `dialog`). Suas saídas são:
* `stderr` - __padrão__;
* `stdout` - código de status (mesmo sistema do `whiptail`).

Mesmas opções do `whiptail` e acrescentando as seguintes:
|Opção|Descrição|
|-----|-----|
|`--textbox`|Permite mostrar uma grande quantidade de informações dentro de uma janela.|
|`--menu`|Exibe um menu de seleção de item, que retorna a posição na qual o item selecionado está.|
|`--calendar`|Exibe um calendário para seleção de data|

Subopções do `dialog`:
|Subopção|Descrição|
|-----|-----|
|`--stdout`|Colocado no __final__ do comando e serve para __modificar a saída padrão__. Nem todos os comandos o usam.|

Ao colocar o comando `sleep` no final do dialog, sinalizamos que a caixa de diálogo deve durar um determinado tempo - em 
segundos-. Já o `clear` vai limpar a tela. Ex.:
```sh
dialog \
    --title "Sucesso" \
    --infobox "Operação Concluída" 5 35; sleep 4; clear
```

### Aula 030 - Declaração break - encerrando loops prematuramente

Uma outra forma de utilizar o comando for é:
```sh
for num in 1 2 3 4 5 6 7 8 9 10
do
    echo "Número: $num"
done
```

### Aula 031 - Comando printf - exibir saída formatada em scripts do Shell no Linux

Exemplo com saída formatada:
```sh
# Sábado vai para o primeiro %s e 11:00 vai para o segundo %s.
printf "Dia da semana: %s\nHorário %s\n" Sábado 11:00
```

Principais __especificadores__:
|Especificador|Uso|
|-----|-----|
|`%d`|Inteiro decimal __com__ sinal.|
|`%u`|Inteiro decimal __sem__ sinal.|
|`%f`|Ponto flutuante, já com __arredondamento__.|
|`%c`|Caractere único.|
|`%s`|Argumento como string.|
|`%%`|Escopo para `%`.|

Especificador com ponto flutuante que exibe somente __4 casas decimais__:
```sh
# Usa-se a , para o casas decimais.
printf "O valor de pi é %.4f\n" 3,14159265359

# O comando abaixo é equivalente ao de cima, mas permite com que a precisão possa estar em uma variável.
printf "O valor de pi é %.*f\n" 4 3,14159265359
```

Diretivas de largura:
|Diretiva/Exemplo|Descrição|
|-----|-----|
|`%15s`|String com 15 posições, contando com a string. __Preenche com espaço__ o que restou, alinhado o texto à __direta__.|
|`%-15s`|Mesma que a de cima, mas alinha à __esquerda__.|

Sintaxe básica:  
`%<<FLAG>><<LARGURA>><<.PRECISÃO>><<ESPECIFICADOR>>`
Da sintaxe acima, somente `%` e ESPECIFICADOR são __obrigatórios__.

## Informações adicionais

