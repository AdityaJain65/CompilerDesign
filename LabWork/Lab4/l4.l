%{
	#include <stdlib.h>
    #include <string.h>
	#include "l3.tab.h"
	void yyerror(char *);
%}
%%

print		{return PRINT;}
[a-zA-Z_][a-zA-Z_0-9]* {if(strlen(yytext)>31)yyerror("syntax error");yylval.variable=strdup(yytext);return VARIABLE;}
[0-9]+ {yylval.number=atoi(yytext);return NUMBER;}
[-+{}] {return *yytext;}
\= {return EQ;}
[ \n\t]	{ }
.	{yyerror("syntax error");}
%%

int yywrap(void) {
    return 1;
}