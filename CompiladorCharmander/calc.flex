import java_cup.runtime.*;

%%

%class scanner
%unicode
%cup
%line
%column
%{
    private boolean lexicalError = false;
    public boolean hasLexicalErrors() { return lexicalError; }
    public int currentLine() { return yyline + 1; }
    public int currentColumn() { return yycolumn + 1; }
%}

WHITESPACE = [ \t\n\r]+
DIGIT = [0-9]+
IDENT = [a-zA-Z_][a-zA-Z0-9_]*
WHILE_WORDS = "char"[ \t]+"char"

%%

<YYINITIAL> {
    {WHITESPACE}  { /* ignora espacos */ }
    "charmander:" { return new Symbol(sym.FUNCTION, yyline + 1, yycolumn + 1); }
    "charmander?" { return new Symbol(sym.ELSE, yyline + 1, yycolumn + 1); }
    "charmander!" { return new Symbol(sym.PRINT, yyline + 1, yycolumn + 1); }
    {WHILE_WORDS} { return new Symbol(sym.WHILE, yyline + 1, yycolumn + 1, yyline + 1); }
    "char:"       { return new Symbol(sym.CHAR_DECL, yyline + 1, yycolumn + 1); }
    "char?"       { return new Symbol(sym.IF, yyline + 1, yycolumn + 1); }
    ">="          { return new Symbol(sym.GE, yyline + 1, yycolumn + 1); }
    "<="          { return new Symbol(sym.LE, yyline + 1, yycolumn + 1); }
    "=="          { return new Symbol(sym.EQ, yyline + 1, yycolumn + 1); }
    "!="          { return new Symbol(sym.NE, yyline + 1, yycolumn + 1); }
    ">"           { return new Symbol(sym.GT, yyline + 1, yycolumn + 1); }
    "<"           { return new Symbol(sym.LT, yyline + 1, yycolumn + 1); }
    ";"           { return new Symbol(sym.SEMI, yyline + 1, yycolumn + 1); }
    "="           { return new Symbol(sym.ASSIGN, yyline + 1, yycolumn + 1); }
    "{"           { return new Symbol(sym.LBRACE, yyline + 1, yycolumn + 1); }
    "}"           { return new Symbol(sym.RBRACE, yyline + 1, yycolumn + 1); }
    "+"           { return new Symbol(sym.PLUS, yyline + 1, yycolumn + 1); }
    "-"           { return new Symbol(sym.MINUS, yyline + 1, yycolumn + 1); }
    "*"           { return new Symbol(sym.TIMES, yyline + 1, yycolumn + 1); }
    "("           { return new Symbol(sym.LPAREN, yyline + 1, yycolumn + 1); }
    ")"           { return new Symbol(sym.RPAREN, yyline + 1, yycolumn + 1); }
    {DIGIT}       { return new Symbol(sym.NUMBER, yyline + 1, yycolumn + 1, Integer.parseInt(yytext())); }
    {IDENT}       { return new Symbol(sym.ID, yyline + 1, yycolumn + 1, new parser.IdToken(yytext(), yyline + 1, yycolumn + 1)); }
    .             { lexicalError = true; System.err.println("Erro lexico na linha " + (yyline + 1) + ", coluna " + (yycolumn + 1) + ": caractere '" + yytext() + "' invalido."); }
}


