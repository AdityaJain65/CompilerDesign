%{
	#include <stdlib.h>
    #include <string.h>
	#include "y.tab.h"
	void yyerror(char *);
    int num_lines;
%}
%%

[ab|*()] {return *yytext;}
[\n]	{}
[ \t]  {}
\"([^"])*\" {}
.	{yyerror("unknown character");}
%%

int yywrap(void) {
    return 1;
}