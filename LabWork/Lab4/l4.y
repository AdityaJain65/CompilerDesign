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
  int scope=0;
  map<int,map<string,int>>variables;
  string temp;
  bool is_defined(string var)
  {
      for(int i=scope;i>=0;i--)
      {
        if(variables[i].find(var)!=variables[i].end())
        return true;
      }
      return false;
  }
  int variable_value(string var)
  {
      for(int i=scope;i>=0;i--)
      {
        if(variables[i].find(var)!=variables[i].end())
        return variables[i][var];
      }
      return 0;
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
lines: lines oneline
     | oneline
     ;
oneline:assignment|print|'{' {scope++;} lines '}'{variables[scope].clear();scope--;};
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
        cout<<variable_value($2)<<endl;
    }
};
assignment : VARIABLE EQ expression{
    variables[scope][$1]=$3;
};
expression: constant {$$=$1;} 
          | expression '-' expression{
                $$=$1-$3;
          }
          | expression '+' expression{
            $$=$1+$3;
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
            $$=variable_value($1);
          }
        }
        | NUMBER {
            $$=$1;
        }
        ;
%%

void yyerror(char *s) {
    cerr<<s<<endl;
    exit(1);
}

int main(void) {
    yyparse();
    return 0;
}