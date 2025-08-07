%right '#' '@'
%left  '*' '/'
%right '+' '-'

%{
	#include <stdio.h>
	#include <string.h>
    #include<string>
    #include<bits/stdc++.h>
	#include <stdlib.h>
    using namespace std;
	void yyerror(char *);
	int yylex(void);
	extern char *yytext;
    string temp;
    map<string,int>variables;
    bool is_defined(string var)
    {
        return (variables.find(var)!=variables.end());
    }
%}

%union {
    char* variable;
    int number;
};

%token EQ PRINT
%token<variable> VARIABLE
%token<number>NUMBER;
%type<number>constant
%type<number>expression

%%
lines:lines oneline
     |
     ;
oneline:assignment|print;
print: PRINT VARIABLE {
    if(!is_defined($2))
    {
      string temp="read from undefined variable ";
      string variable_name=$2;
      temp=temp+variable_name;
      char* error=(char*)temp.c_str();
      yyerror(error);
    }
    else
    {
        cout<<variables[$2]<<endl;
    }
};
assignment : VARIABLE EQ expression{
    variables[$1]=$3;
};
expression: constant {$$=$1;} 
          | expression '-' expression{
                $$=$1-$3;
          }
          | expression '+' expression{
            $$=$1+$3;
          }
          | expression '*' expression{
            $$=$1*$3;
          }
          | expression '/' expression{
            if($3==0)
                {
                    yyerror(strdup("divide by zero not allowed"));
                }
                else
                $$=$1/$3;
          }
          | expression '@' expression{
            $$=max($1,$3);
          }
          | expression '#' expression{
            $$=min($1,$3);
          }
          ;
constant: VARIABLE {
          if(!is_defined($1))
          {
            string temp="read from undefined variable ";
            string variable_name=$1;
            temp=temp+variable_name;
            char* error=(char*)temp.c_str();
            yyerror(error);
          }
          else
          {
            $$=variables[$1];
          }
        }
        | NUMBER {
            $$=$1;
        }
        | '-' VARIABLE {
            if(!is_defined($2))
          {
            string temp="read from undefined variable ";
            string variable_name=$2;
            temp=temp+variable_name;
            char* error=(char*)temp.c_str();
            yyerror(error);
          }
          else
          {
            $$=-1*variables[$2];
          }
        }
        | '-' NUMBER{
            $$=-1*$2;
        }
        ;
%%

void yyerror(char *s) {
    fprintf(stderr, "%s\n", s);
    exit(1);
}

int main(void) {
    yyparse();
    return 0;
}