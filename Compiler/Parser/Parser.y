%left '+' '-' 
%left '*' '/'
%right EXP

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
    extern int num_lines;
    map<string,int>dimension;
    bool check=false;
    bool is_declared(string variable)
    {
        return (dimension.find(variable)!=dimension.end());
    }
%}

%union {
    char* var_type;
    char* var_name;
    char* int_number;
    char* format_specifier;
    char* float_number;
    char* character;
    int dimension;
    int operands;
};

%token EQ PRINT STRING VOID IF ELSE COMPARE FOR WHILE RETURN EXP
%token<var_type> TYPE
%token<var_name> VARIABLE
%token<int_number> INT_NUMBER
%token<float_number> FLOAT_NUMBER
%token<character> CHARACTER
%token<format_specifier> FORMAT_SPECIFIER
%type<var_name>initial
%type<dimension>is_array
%type<dimension>is_array_fun
%type<dimension>is_array_fun_1
%type<dimension>pos_constant
%type<dimension>expression
%type<dimension>general_expression
%type<dimension>expression2
%type<dimension>general_expression2
%type<dimension>expression_bracket

%%
program : section;

section : declaration section 
        | function_declaration section
        |
        ;

function_declaration : VOID VARIABLE '(' declaration_parameters ')' '{' gen_lines '}'
                     | initial '(' declaration_parameters ')' '{' gen_lines '}';

initial : TYPE VARIABLE{$$=$2;};

declaration_parameters : 
                       | multiple_parameters;

multiple_parameters : one_parameter | one_parameter ',' multiple_parameters;

one_parameter : TYPE VARIABLE is_array_fun{dimension[$2]=$3;};

is_array_fun : '[' expression_exist ']' is_array_fun_1{$$=$4+1;}
         | {$$=0;}
         ;

is_array_fun_1 : '[' general_expression ']' is_array_fun_1 {$$=$4+1;}
               | {$$=0;}
               ;

expression_exist : general_expression
                 |
                 ;

return_line : RETURN general_expression ';' | RETURN ';';

gen_lines : lines
          |
          ;

lines : lines oneline
      | oneline;

oneline : declaration|assignment|print|call_function|conditionals|for_loop|while_loop|empty_line|return_line;

empty_line : ';';

declaration : initial is_array {dimension[$1]=$2;} multiple_declaration
            | initial EQ general_expression {dimension[$1]=0;} multiple_declaration;

multiple_declaration : ';'
                     | ',' VARIABLE is_array multiple_declaration {dimension[$2]=$3;}
                     | ',' VARIABLE EQ general_expression multiple_declaration{dimension[$2]=0;};


assignment : initial_assign ';';

initial_assign : VARIABLE is_array EQ general_expression ;

is_array : '[' expression ']' is_array{$$=$4+1;}
         | {$$=0;}
         ;

general_expression : '-' expression {$$=$2;}
                   | expression {$$=$1;};

// expression -> arr[expression] -> done
// support int x,y,z; -> done
// check conditionals -> grammar done
// to change -> learning from lab3 -> done
// get clarification about negative expressions -> optional
// check loops without curly braces -> done
// support comments -> done
// comparison in conditionals -> done
// passing array as parameter to a function -> done
// check at every place, wherever you declare a variable, store it's dimension
// if-else tcs -> done, make a few more later

expression : expression '+' expression {$$=$1+$3;}
           | expression '-' expression {$$=$1+$3;}
           | expression '*' expression {$$=$1+$3;}
           | expression '/' expression {$$=$1+$3;}
           | expression EXP expression {$$=$1+$3;}
           | VARIABLE {$$=1;check=(dimension[$1]!=0);}
           | pos_constant {check=$1;$$=1;}
           | function_call {$$=1;}
           | expression_bracket{$$=1;};

expression_bracket : '(' general_expression ')'{$$=$2;};

pos_constant : INT_NUMBER {$$=0;}
         | FLOAT_NUMBER {$$=0;}
         | CHARACTER {$$=0;}
         | VARIABLE '[' expression ']' is_array{
            $$=(dimension[$1]!=$5+1);
         }

print: PRINT '(' STRING print_parameters ')' ';';

print_parameters : ',' function_parameters
                 |
                 ;
function_parameters : general_expression1
                    | STRING
                    | general_expression1 ',' function_parameters
                    | STRING ',' function_parameters;

general_expression1 : '-' expression1
                    | expression1;

expression1 : expression1 '+' expression1
           | expression1 '-' expression1
           | expression1 '*' expression1
           | expression1 '/' expression1
           | expression1 EXP expression1
           | VARIABLE
           | pos_constant
           | function_call
           | expression_bracket1;

expression_bracket1 : '(' general_expression1 ')';

function_call : VARIABLE '(' ')'  | VARIABLE '(' function_parameters ')' ;

call_function : function_call ';' ;

conditionals : paired_conditionals_1
             | unpaired_conditional;

if_statement : initial_if '{' gen_lines '}'
             | initial_if if_line;

unpaired_conditional : initial_if '{' gen_lines '}' | initial_if oneline;

initial_if : IF '(' condition ')';

if_line : paired_conditionals|declaration|assignment|print|call_function|for_loop_paired|while_loop_paired|empty_line|return_line;

paired_conditionals_1 : if_statement else_statement_1;

paired_conditionals : if_statement else_statement;

else_statement : ELSE '{' gen_lines '}' 
               | ELSE if_line;
        
else_statement_1 : ELSE '{' gen_lines '}' 
               | ELSE oneline;
               
general_expression2 : '-' expression2 {$$=$2;}
                   | expression2 {$$=$1;};

expression2 : expression2 '+' expression2 {$$=$1+$3;}
           | expression2 '-' expression2 {$$=$1+$3;}
           | expression2 '*' expression2 {$$=$1+$3;}
           | expression2 '/' expression2 {$$=$1+$3;}
           | expression2 EXP expression2 {$$=$1+$3;}
           | VARIABLE {$$=1;check=(dimension[$1]!=0);}
           | pos_constant {check=$1;$$=1;}
           | function_call {$$=1;}
           | expression_bracket{$$=1+$1;};

condition :  general_expression2 {
                if(check && ($1==1))
                {
                    check=false;
                    yyerror("invalid expression");
                }
                check=false;
              } COMPARE general_expression2{
                if(check && ($4==1))
                {
                    check=false;
                    yyerror("invalid expression");
                }
                check=false;
              }
          | general_expression2 {
            check=false;
          };

for_loop : FOR '(' for_initial ';' for_condition ';' for_assign ')' '{' gen_lines '}' | FOR '(' for_initial ';' for_condition ';' for_assign ')' oneline;

for_loop_paired : FOR '(' for_initial ';' for_condition ';' for_assign ')' '{' gen_lines '}' | FOR '(' for_initial ';' for_condition ';' for_assign ')' if_line;

for_initial : initial { dimension[$1]=0;}
            | initial EQ expression { dimension[$1]=0;}
            | VARIABLE is_array EQ expression
            | expression
            |
            ;

for_condition : condition
              | 
              ;

for_assign : initial_assign
           | 
           ;

while_loop : WHILE '(' condition ')' '{' gen_lines '}' | WHILE '(' condition ')' oneline;

while_loop_paired : WHILE '(' condition ')' '{' gen_lines '}' | WHILE '(' condition ')' if_line;

%%

void yyerror(char *s) {
    fprintf(stderr, "%d",num_lines+1);
    exit(1);
}

int main(void) {
    yyparse();
}