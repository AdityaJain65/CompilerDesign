%{
	#include <stdlib.h>
    #include <string.h>
	#include "y.tab.h"
	void yyerror(char *);
    int num_lines;
%}
%%

for {return FOR;}
int {return INT;}
char {return CHAR;}
if {return IF;}
else {return ELSE;}
while {return WHILE;}
return {return RETURN;}
"!"  {return *yytext;}
">=" {yylval.compare=strdup(yytext);return COMPARE;}
"<=" {yylval.compare=strdup(yytext);return COMPARE;}
"==" {yylval.compare=strdup(yytext);return COMPARE;}
"!=" {yylval.compare=strdup(yytext);return COMPARE;}
">"  {yylval.compare=strdup(yytext);return COMPARE;}
"<"  {yylval.compare=strdup(yytext);return COMPARE;}
"&&" {return AND;}
"||" {return OR;}
\[   {return *yytext;}
\]   {return *yytext;}
\/\/(.)*[\n]  {num_lines++;}
[0-9]+ {yylval.int_number=strdup(yytext);return INT_NUMBER;}
['].['] {yylval.var_name=strdup(yytext);return CHARACTER;}
[a-zA-Z][a-zA-Z_0-9]* {yylval.var_name=strdup(yytext);return VARIABLE;}
"=" {return EQ;}
[-+*/]  {return *yytext;}
"**"    {return EXP;}
[{]   {return *yytext;}
[}]   {return *yytext;}
[,]   {return *yytext;}
[()]  {return *yytext;}
[;]   {return *yytext;}
\"  {return *yytext;}
[\n\r]	{num_lines++;}
[ \t]  {}
\"([^"])*\" {yylval.string=strdup(yytext);return STRING;}
.	{yyerror("unknown character");}
%%

int yywrap(void) {
    return 1;
}