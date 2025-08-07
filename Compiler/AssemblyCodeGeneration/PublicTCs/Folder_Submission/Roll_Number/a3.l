%{
	#include <stdlib.h>
    #include <string.h>
	#include "a3.tab.h"
	void yyerror(char *);
    int num_lines;
%}
%%


int {return INT;}
char {return CHAR;}
main {return MAIN;}
printf {return PRINTF;}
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
[1-9][0-9]* {yylval.int_number = strdup(yytext);return INT_NUMBER;}
"0" {yylval.int_number = strdup(yytext);return INT_NUMBER;}
[a-zA-Z_][a-zA-Z_0-9]* {yylval.var_name=strdup(yytext);return VARIABLE;}
[-+*/]  {return *yytext;}
[{]   {return *yytext;}
[}]   {return *yytext;}
[,]   {return *yytext;}
[()]  {return *yytext;}
[;]   {return *yytext;}
"=" {return EQ;}
\#include[ ]*\<stdio.h\>	{return HEADER;}
"//".*\n {}
"/*"(["*"[^/]|[^*]])*"*/"  {}
\"([^\"]|\\\")*\"  {yylval.string = strdup(yytext); return STRING; }
\'([^\']|\\\'|\\0|\\\\|\\n)\'  {yylval.var_name = strdup(yytext); return CHARACTER; }
[\n\r]	{num_lines++;}
[ \t\f] {}
.	{yyerror("unknown character");}
%%

int yywrap(void) {
    return 1;
}