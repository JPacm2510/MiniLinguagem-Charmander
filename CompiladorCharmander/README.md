# Compilador Front-End: Mini-linguagem Charmander

Projeto didático de análise léxica, sintática e semântica com JFlex e Java CUP. A linguagem permite declarar e alterar variáveis inteiras, calcular expressões, exibir valores, usar condições, repetir blocos e declarar/chamar funções sem parâmetros.

## Requisitos

- JDK instalado, com `java` e `javac`.
- Os arquivos do JFlex e do Java CUP já estão incluídos na pasta `lib`.
- No Windows, `run.bat` tenta localizar o JDK usado neste computador. Em outro computador, configure `JAVA_HOME` ou inclua o JDK no `PATH`.

## Como executar no Windows

Abra um terminal nesta pasta e rode:

```bat
run.bat exemplo.ch
```

O script gera o analisador léxico e o sintático, compila os arquivos Java e analisa `exemplo.ch`. Para analisar outro arquivo, troque o nome depois de `run.bat`.

Para digitar ou colar um programa no terminal, rode `run.bat` sem nome de arquivo. Quando aparecer o pedido de entrada, cole o código da linguagem Charmander e digite `fim` em uma linha separada. Você também pode abrir o arquivo `exemplo.ch` para copiar o exemplo.

## Como executar no Linux/macOS

Com o JDK no `PATH`, abra um terminal nesta pasta e rode:

```sh
chmod +x run.sh
./run.sh exemplo.ch
```

## Exemplo da linguagem

```text
char: fogo = 0;
char: limite = 3;

charmander: mostrarFogo() {
    charmander!(fogo);
}

char char(fogo < limite) {
    mostrarFogo();
    fogo = fogo + 1;
}

char?(fogo == limite) {
    charmander!(fogo);
} charmander? {
    charmander!(0);
}
```

Esse programa está salvo em `exemplo.ch`. Sua execução deve exibir `0`, `1`, `2` e `3`, além da árvore sintática e da tabela de símbolos.

## Comandos disponíveis

| Forma | Função |
|---|---|
| `char: nome = expressao;` | Declara uma variável inteira. |
| `nome = expressao;` | Atualiza uma variável já declarada. |
| `charmander!(expressao);` | Exibe o resultado da expressão. |
| `char?(condicao) { ... }` | Executa o bloco quando a condição é verdadeira. |
| `charmander? { ... }` | Bloco alternativo opcional do `char?` imediatamente anterior. |
| `char char(condicao) { ... }` | Repete o bloco enquanto a condição for verdadeira. |
| `charmander: nome() { ... }` | Declara uma função sem parâmetros nem retorno. |
| `nome();` | Chama uma função. |

Comparações aceitas: `>`, `<`, `>=`, `<=`, `==` e `!=`. Expressões aritméticas aceitam `+`, `-`, `*`, parênteses e menos unário. Funções são declaradas no nível principal e podem ser chamadas antes ou depois de sua declaração.

## Regras semânticas

- Variáveis precisam ser declaradas antes do uso ou da atribuição.
- Não se pode declarar uma variável duas vezes no mesmo escopo.
- Blocos de condição, repetição e função têm escopo local; atribuições podem alterar variáveis de escopos externos.
- Chamadas a funções não declaradas são reportadas.
- Os dois caminhos de uma condição e todos os corpos de função são verificados, mesmo que não sejam executados.
- A repetição é interrompida após 10.000 ciclos para evitar travamento acidental.
- A versão atual trabalha apenas com números inteiros. Funções não recebem argumentos nem retornam valores.

## Arquivos principais

- `calc.flex`: regras do analisador léxico JFlex.
- `calc.cup`: gramática, árvore sintática e verificações semânticas Java CUP.
- `Main.java`: leitura de arquivo/terminal e execução.
- `LINGUAGEM.md`: especificação formal da gramática e das regras da mini-linguagem.
- `exemplo.ch`: programa de demonstração.
## Testes incluídos

Os programas de demonstração estão em `testes/validos` e `testes/invalidos`. Para executar um caso, passe o arquivo ao script, por exemplo:

```bat
run.bat testes\validos\programa_completo.ch
run.bat testes\invalidos\variavel_nao_declarada.ch
```

Os casos válidos demonstram aritmética, prioridade de operadores, condição, função, repetição e tabela de símbolos. Os casos inválidos demonstram caractere ilegal, falta de ponto e vírgula, variável não declarada (inclusive em bloco que não será executado e em função), variável duplicada e função não declarada. Para os casos inválidos, o resultado esperado é a mensagem correspondente de erro e a interrupção da execução do programa.


