%{
	#include <stdlib.h>
    #include <string.h>
	#include "l10.tab.h"
	void yyerror(char *);
%}
%%
if {return IF;}
else {return ELSE;}
while {return WHILE;}
print {return PRINT;}
[\+\-\<\=\{\}\(\)]  {return *yytext;}
[0-9]+ {yylval.count=atoi(strdup(yytext));return INT;}
[a-z]+ {yylval.variable=strdup(yytext);return VAR;}
[ \n\t]	{ }
.	{yyerror("syntax error");}
%%

int yywrap(void) {
    return 1;
}