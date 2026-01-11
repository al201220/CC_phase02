%option noyywrap yylineno

%{
#include "parser.tab.h"
#include <stdio.h>
%}

%%

"start"      { printf("%-4d | %-17s | %s\n", yylineno,"KEYWORD",yytext); return START; }
"end"        { printf("%-4d | %-17s | %s\n", yylineno,"KEYWORD",yytext); return END; }

"intnum"     { printf("%-4d | %-17s | %s\n", yylineno,"KEYWORD",yytext); return INTNUM; }
"decnum"     { printf("%-4d | %-17s | %s\n", yylineno,"KEYWORD",yytext); return DECNUM; }
"text"       { printf("%-4d | %-17s | %s\n", yylineno,"KEYWORD",yytext); return TEXT; }

"check"      { printf("%-4d | %-17s | %s\n", yylineno,"KEYWORD",yytext); return CHECK; }
"otherwise"  { printf("%-4d | %-17s | %s\n", yylineno,"KEYWORD",yytext); return OTHERWISE; }
"repeat"     { printf("%-4d | %-17s | %s\n", yylineno,"KEYWORD",yytext); return REPEAT; }

"show"       { printf("%-4d | %-17s | %s\n", yylineno,"KEYWORD",yytext); return SHOW; }

"trueval"    { printf("%-4d | %-17s | %s\n", yylineno,"KEYWORD",yytext); return TRUEVAL; }
"falseval"   { printf("%-4d | %-17s | %s\n", yylineno,"KEYWORD",yytext); return FALSEVAL; }

"=="         { printf("%-4d | %-17s | %s\n", yylineno,"REL_OP",yytext); return REL_OP; }
"!="         { printf("%-4d | %-17s | %s\n", yylineno,"REL_OP",yytext); return REL_OP; }
"<="         { printf("%-4d | %-17s | %s\n", yylineno,"REL_OP",yytext); return REL_OP; }
">="         { printf("%-4d | %-17s | %s\n", yylineno,"REL_OP",yytext); return REL_OP; }
"<"          { printf("%-4d | %-17s | %s\n", yylineno,"REL_OP",yytext); return REL_OP; }
">"          { printf("%-4d | %-17s | %s\n", yylineno,"REL_OP",yytext); return REL_OP; }

"="          { printf("%-4d | %-17s | %s\n", yylineno,"ASSIGN_OP",yytext); return ASSIGN_OP; }

";"          { return SEMI; }
"("          { return LPAREN; }
")"          { return RPAREN; }
"{"          { return LBRACE; }
"}"          { return RBRACE; }

[0-9]+(\.[0-9]+)? { printf("%-4d | %-17s | %s\n", yylineno,"NUMBER",yytext); return NUMBER; }
[a-zA-Z_][a-zA-Z0-9_]* { printf("%-4d | %-17s | %s\n", yylineno,"ID",yytext); return ID; }

[ \t\r\n]+ ;  

. { fprintf(stderr, "Unknown character '%s' at line %d\n", yytext, yylineno); }

%%
