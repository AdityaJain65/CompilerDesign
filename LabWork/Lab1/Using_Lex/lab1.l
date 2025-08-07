%{
	#include <stdlib.h>
    #include <string.h>
	#include "y.tab.h"
	void yyerror(char *);
	// extern string mytext;
%}
%%

int		{ yylval.vtype = "int"; return TYPE;}
float   { yylval.vtype = "float"; return TYPE;}
print   {return PRINT;}
[a-zA-Z_][a-zA-Z_0-9]*	{ yylval.name = strdup(yytext); return VARIABLE; }
[-+*/]  {yylval.op = strdup(yytext); return OP;}
=		{return EQ; }

([0-9])+		{ yylval.num = atoi(yytext); return POS_NUMBER; }
([0-9])+(\.[0-9]+) {yylval.fnum = atof(yytext); return POS_FLOAT;}
[-]([0-9])+		{ yylval.num = atoi(yytext); return NEG_NUMBER; }
[-]([0-9])+(\.[0-9]+) {yylval.fnum = atof(yytext); return NEG_FLOAT;}
;	{ return SEMI; }
[ \n\t]	{ }

.	{yyerror("unknown character");}
%%

int yywrap(void) {
    return 1;
}