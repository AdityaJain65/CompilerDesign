%{
	#include <stdlib.h>
    #include <string.h>
	#include "y.tab.h"
	void yyerror(char *);
%}
%%
[a-z] {yylval.variable=strdup(yytext);return VARIABLE;}
[&|~()] {return *yytext;}
[ \n\t]	{ }
.	{yyerror("syntax error");}
%%

int yywrap(void) {
    return 1;
}