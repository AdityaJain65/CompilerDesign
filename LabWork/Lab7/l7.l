%{
	#include <stdlib.h>
    #include <string.h>
	#include "l7.tab.h"
	void yyerror(char *);
%}
%%
"GRAMMAR" {return GRAMMAR;}
"QUERY" {return QUERY;}
"FIRST" {return FIRST;}
"FOLLOW" {return FOLLOW;}
"PROD" {return PROD;}
"eps" {return EPS;}
[A-Z] {yylval.variable=strdup(yytext);return NONTERMINAL;}
[A-Z]['] {yylval.variable=strdup(yytext);return NONTERMINAL;}
[a-z\*\+\/\-] {yylval.variable=strdup(yytext);return TERMINAL;}
[()] {yylval.variable=strdup(yytext);return TERMINAL;}
"->" {return ARROW;}
[|] {return *yytext;}
[;] {return EOP;}
[ \n\t]	{ }
.	{yyerror("syntax error");}
%%

int yywrap(void) {
    return 1;
}