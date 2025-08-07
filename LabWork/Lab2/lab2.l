%{
	#include <stdlib.h>
    #include <string.h>
	#include "y.tab.h"
	void yyerror(char *);
	int num_lines;
%}
%%

html		{ yylval.opentype = strdup("html"); return TAG;}
table   { yylval.opentype = strdup("table"); return TAG;}
tr  { yylval.opentype = strdup("tr"); return TAG;}
td  { yylval.opentype = strdup("td"); return TAG;}
img  { yylval.opentype = strdup("img"); return TAG;}
b  { yylval.opentype = strdup("b"); return TAG;}
u  { yylval.opentype = strdup("u"); return TAG;}
i  { yylval.opentype = strdup("i"); return TAG;}
s  { yylval.opentype = strdup("s"); return TAG;}
font  { yylval.opentype = strdup("font"); return TAG;}
[/]html		{yylval.closetype = strdup("html"); return CLOSE_TAG;}
[/]table   { yylval.closetype = strdup("table"); return CLOSE_TAG;}
[/]tr  { yylval.closetype = strdup("tr");return CLOSE_TAG;}
[/]td  { yylval.closetype = strdup("td"); return CLOSE_TAG;}
[/]img  { yylval.closetype = strdup("img");; return CLOSE_TAG;}
[/]b  { yylval.closetype = strdup("b"); return CLOSE_TAG;}
[/]u  { yylval.closetype = strdup("u");; return CLOSE_TAG;}
[/]i  { yylval.closetype = strdup("i");; return CLOSE_TAG;}
[/]s  { yylval.closetype = strdup("s");; return CLOSE_TAG;}
[/]font  { yylval.closetype = strdup("font"); return CLOSE_TAG;}
[a-z]+ {yylval.attribute=strdup(yytext); return ATTRIBUTE;}
[a-zA-Z_0-9]+ {return TEXT;}
= {return EQ;}
[<]   {return *yytext;}
[>]   {return *yytext;}
[\n]	{ num_lines++;}
[ \t]  {}
\"([^"])*\" {yylval.value=strdup(yytext);return VALUE;}
.	{printf("%c",yytext);yyerror("unknown character");}
%%

int yywrap(void) {
    return 1;
}