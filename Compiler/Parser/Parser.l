%{
	#include <stdlib.h>
    #include <string.h>
	#include "y.tab.h"
	void yyerror(char *);
    int num_lines;
%}
%%

int {yylval.var_type=strdup("int");return TYPE;}
float {yylval.var_type=strdup("float");return TYPE;}
char {yylval.var_type=strdup("char");return TYPE;}
printf {return PRINT;}
void {return VOID;}
if {return IF;}
else {return ELSE;}
for {return FOR;}
while {return WHILE;}
return {return RETURN;}
">=" {return COMPARE;}
"<=" {return COMPARE;}
"==" {return COMPARE;}
"!=" {return COMPARE;}
">"  {return COMPARE;}
"<"  {return COMPARE;}
\[   {return *yytext;}
\]   {return *yytext;}
\/\/(.)*[\n]  {num_lines++;}
[0-9]+ {yylval.int_number=strdup(yytext);return INT_NUMBER;}
[0-9]+"\."[0-9]+ {yylval.float_number=strdup(yytext); return FLOAT_NUMBER;}
['].['] {yylval.character=strdup(yytext);return CHARACTER;}
[a-zA-Z][a-zA-Z_0-9]* {yylval.var_name=strdup(yytext);return VARIABLE;}
"=" {return EQ;}
[-+*/]  {return *yytext;}
"**"    {return EXP;}
[{]   {return *yytext;}
[}]   {return *yytext;}
[,]   {return *yytext;}
[()]  {return *yytext;}
[;]   {return *yytext;}
"%d"  {yylval.format_specifier=strdup("d");return FORMAT_SPECIFIER;}
"%f"  {yylval.format_specifier=strdup("f");return FORMAT_SPECIFIER;}
"%c"  {yylval.format_specifier=strdup("c");return FORMAT_SPECIFIER;}
\"  {return *yytext;}
[\n]	{num_lines++;}
[ \t]  {}
\"([^"])*\" {return STRING;}
.	{yyerror("unknown character");}
%%

int yywrap(void) {
    return 1;
}