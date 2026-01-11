%{
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
void yyerror(const char *s);
extern int yylineno;
extern char* yytext; // allow error messages to print token from lexer
%}

%token START END INTNUM DECNUM TEXT CHECK OTHERWISE REPEAT SHOW TRUEVAL FALSEVAL
%token REL_OP ASSIGN_OP SEMI LPAREN RPAREN LBRACE RBRACE NUMBER ID

%start program

%%

program:
    START stmt_list END
    ;

stmt_list:
      /* empty */
    | stmt_list statement
    ;

statement:
      decl_stmt
    | assign_stmt
    | if_stmt
    | repeat_stmt
    | show_stmt
    ;

decl_stmt:
      INTNUM ID SEMI
    | DECNUM ID SEMI
    | TEXT ID SEMI
    ;

assign_stmt:
      ID ASSIGN_OP expr SEMI
    ;

expr:
      NUMBER
    | ID
    ;

if_stmt:
      CHECK LPAREN expr REL_OP expr RPAREN LBRACE stmt_list RBRACE
    | CHECK LPAREN expr REL_OP expr RPAREN LBRACE stmt_list RBRACE OTHERWISE LBRACE stmt_list RBRACE
    ;

repeat_stmt:
      REPEAT LPAREN expr RPAREN LBRACE stmt_list RBRACE
    ;

show_stmt:
      SHOW LPAREN expr RPAREN SEMI
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Syntax Error | Line: %d | syntax error | Found: '%s'\n", yylineno, yytext);
}

int main() {
    return yyparse();
}
