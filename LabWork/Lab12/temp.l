%{
	#include <stdlib.h>
    #include <string.h>
	#include "y.tab.h"
	void yyerror(char *);
    int num_lines;
%}
%%


int {return INT;}
main {return MAIN;}
if {return IF;}
else {return ELSE;}
return {return RETURN;}
void  {return VOID;}
DEAD {return DEAD;}
REACHABLE {return REACHABLE;}
SELF {return SELF;}
RECURSIVE {return RECURSIVE;}
EVENTUALLY {return EVENTUALLY;}
CO {return CO;}
DEPTH {return DEPTH;}
"==" {yylval.compare=strdup(yytext);return COMPARE;}
">"  {yylval.compare=strdup(yytext);return COMPARE;}
"<"  {yylval.compare=strdup(yytext);return COMPARE;}
"&&" {return AND;}
"||" {return OR;}
"%%" {return DERMARCATOR;}

[0-9]+ {yylval.int_number = strdup(yytext);return INT_NUMBER;}
[a-zA-Z_][a-zA-Z_0-9]* {yylval.var_name=strdup(yytext);return VARIABLE;}
[-+]  {return *yytext;}
[{]   {return *yytext;}
[}]   {return *yytext;}
[,]   {return *yytext;}
[()]  {return *yytext;}
[;]   {return *yytext;}
"=" {return EQ;}
[\n\r]	{num_lines++;}
[ \t\f] {}
.	{yyerror("unknown character");}
%%

int yywrap(void) {
    return 1;
}
