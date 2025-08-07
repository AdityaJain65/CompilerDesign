%{
	#include <stdlib.h>
    #include <string.h>
	#include "l6.tab.h"
	void yyerror(char *);
%}
%%

[A-Z] {yylval.variable=strdup(yytext);return NONTERMINAL;}
[a-z\*\+\/\-] {yylval.variable=strdup(yytext);return TERMINAL;}
"->" {return ARROW;}
[|] {return *yytext;}
[;] {return EOP;}
[ \n\t]	{ }
.	{yyerror("syntax error");}
%%

int yywrap(void) {
    return 1;
}
