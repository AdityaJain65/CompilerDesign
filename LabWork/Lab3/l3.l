%{
	#include <stdlib.h>
    #include <string.h>
	#include "y.tab.h"
	void yyerror(char *);
%}
%%

print		{return PRINT;}
[a-zA-Z]+ {yylval.variable=strdup(yytext);return VARIABLE;}
[0-9]+(\.[0-9]+)? {yylval.number=atoi(yytext);return NUMBER;}
[-+/*@#] {return *yytext;}
\= {return EQ;}
[ \n\t]	{ }
.	{yyerror("unknown character");}
%%

int yywrap(void) {
    return 1;
}