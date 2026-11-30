# Mini-linguagem Charmander

## Sintaxe

- `char: nome = expressao;` declara uma variável numérica.
- `nome = expressao;` altera uma variável já declarada.
- `charmander!(expressao);` exibe um valor.
- `char?(condicao) { ... }` executa um bloco quando a condição é verdadeira.
- `charmander? { ... }` define o bloco alternativo do `char?` imediatamente anterior.
- `char char(condicao) { ... }` repete o bloco enquanto a condição for verdadeira.
- `charmander: nome() { ... }` declara uma função sem parâmetros e sem retorno.
- `nome();` chama uma função.

As comparações aceitas são `>`, `<`, `>=`, `<=`, `==` e `!=`. Expressões aceitam números inteiros, variáveis, parênteses e os operadores `+`, `-` e `*`, além do menos unário.

## Gramática livre de contexto (EBNF)

```text
programa       = { item_principal } ;
item_principal = declaracao | atribuicao | exibicao | condicional
               | repeticao | funcao | chamada ;
item_bloco     = declaracao | atribuicao | exibicao | condicional | repeticao | chamada ;
declaracao     = "char:" , identificador , "=" , expressao , ";" ;
atribuicao     = identificador , "=" , expressao , ";" ;
exibicao       = "charmander!(" , expressao , ");" ;
condicional    = "char?(" , condicao , ")" , bloco , [ "charmander?" , bloco ] ;
repeticao      = "char char(" , condicao , ")" , bloco ;
funcao         = "charmander:" , identificador , "()" , bloco ;
chamada        = identificador , "()" , ";" ;
bloco          = "{" , { item_bloco } , "}" ;
condicao       = expressao , operador_comparacao , expressao ;
operador_comparacao = ">" | "<" | ">=" | "<=" | "==" | "!=" ;
expressao      = termo , { ("+" | "-") , termo } ;
termo          = fator , { "*" , fator } ;
fator          = numero | identificador | "(" , expressao , ")" | "-" , fator ;
```

A gramática acima descreve a forma dos programas. A prioridade dos operadores é: menos unário, multiplicação, depois soma e subtração. Parênteses podem alterar essa prioridade.

## Tabela de símbolos e regras semânticas

A tabela armazena o nome e o valor inteiro de cada variável global criada durante a execução. Blocos de condição, repetição e função criam escopos locais. Uma atribuição procura a variável no escopo atual e depois nos escopos externos. Uma declaração duplicada no mesmo escopo, o uso/atribuição de variável não declarada e a chamada de função inexistente geram erro semântico com linha e coluna.

A análise semântica percorre também os dois caminhos de cada condição e os corpos das funções, ainda que não sejam executados. As funções não recebem parâmetros e não retornam valores. Uma repetição é limitada a 10.000 ciclos.

## Exemplo

Veja `exemplo.ch`. Para executar no Windows, use `run.bat exemplo.ch`. Sem nome de arquivo, o programa lê o texto digitado até encontrar `fim` em uma linha separada.
