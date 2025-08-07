%{
	#include <stdlib.h>
    #include <string.h>
	#include "l9.tab.h"
	void yyerror(char *);
%}
%%
[xyz\+\-\^\=\:\,]  {return *yytext;}
[0-9]+ {yylval.number=atoi(strdup(yytext));return INT;}
[p][0-9]+ {yylval.polynomial=strdup(yytext);return POLY;}
[ \n\t]	{ }
.	{yyerror(" error");}
%%

int yywrap(void) {
    return 1;
}