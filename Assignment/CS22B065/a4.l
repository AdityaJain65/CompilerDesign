%{
	#include <stdlib.h>
    #include <string.h>
	#include "a4.tab.h"
	void yyerror(char *);
    int num_lines;
%}
%%

if {return IF;}
goto {return GOTO;}
print {return PRINT;}
">=" {return COMPARE;}
"<=" {return COMPARE;}
"==" {return COMPARE;}
"!=" {return COMPARE;}
">"  {return COMPARE;}
"<"  {return COMPARE;}
[0-9]+ {return INT_NUMBER;}
[a-zA-Z][a-zA-Z0-9]* {yylval.var_name=strdup(yytext);return VARIABLE;}
[-+*/:!]  {return *yytext;}
"=" {return EQ;}
[ \n\r]	{}
[ \t\f] {}
.	{yyerror("unknown character");}
%%

int yywrap(void) {
    return 1;
}