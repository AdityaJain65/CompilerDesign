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
  int scope=0;
  bool check=false;
  int t_count=0;
  int l_count=0;
  string and_label="";
  string if_label="";
  string else_label="";
  string exit_label="";
  string loop_top="";
  string for_loop_top="";
  int while_num=0;
  int for_num=0;
  int for_assign_num=0;
  int for_assignment_num=0;
  int init_t_count=0;
  int final_t_count=0;
  int param_count=0;
  int func_para_count=0;
  int num=0;
  map<int,vector<string>>parameters;
  map<int,vector<string>>for_assign_statements;
  map<int,vector<string>>for_assignment_statements;
  map<int,pair<string,string>>start_end_while;
  map<int,pair<string,string>>start_end_for;
  map<int,map<string,int>>int_scope;
  map<int,map<string,string>>string_scope;
  vector<string>expression_statements;
  map<int,vector<string>>condition_code;
  map<int,set<string>>check_scope;
  string generate_t_var()
  {
      return "t"+to_string(++t_count);
  }
    string generate_l_label()
  {
      return "L"+to_string(++l_count);
  }
  string generate_param_var()
  {
    return "param"+to_string(++param_count);
  }
  void reset_param_count()
  {
    param_count=0;
  }
  vector<string>swap_bool(vector<string>vec)
  {
    vector<string>temp;
    for(int i=0;i<vec.size();i++)
    {
      if(vec[i]=="!#true")
      temp.push_back("!#false");
      else if(vec[i]=="!#false")
      temp.push_back("!#true");
      else
      temp.push_back(vec[i]);
    }
    return temp;
  }
  vector<string>replace(vector<string>vec,string to_replace,string label)
  {
    vector<string>temp;
    for(int i=0;i<vec.size();i++)
    {
      if(vec[i]==to_replace)
      temp.push_back(label);
      else
      temp.push_back(vec[i]);
    }
    return temp;
  }
  void print_output(vector<string>code)
  {
    for(auto word:code)
    {
      cout<<word;
      if(word[word.size()-1]!='\n')
      cout<<" ";
    }
  }
  void check_variable_error(string variable)
  {
     if(check_scope[0].count(variable)==0&&check_scope[1].count(variable)==0)
     {
        string error = "undefined variable " + variable; 
        yyerror((char*)error.c_str());
     }
     return;
  }
  map<int,string>True;
  map<int,string>False;
%}

%union {
    char* var_name;
    char* int_number;
    char* compare;
    char* and_label;
    int count;
    char* string;
};

%token EQ IF ELSE FOR WHILE RETURN EXP INT CHAR MAIN AND OR
%token<var_name> VARIABLE
%token<int_number> INT_NUMBER
%token<var_name> CHARACTER
%token<compare> COMPARE
%token<string>STRING
%type<var_name> int_expression
%type<var_name> string_expression assignment_initial assignment
%type<var_name> E T F expression_terminals function_call if_part
%type<count>  initial_if  outer_most_paired_conditional
%type<count> unpaired_conditional paired_conditionals if_statement
%type<count> initial_while 
%type<count> for_loop_initial
%type<count>for_assignment for_assign function_parameters condition and_condition one_condition

%%

// to check: scope while declaring functions, undefined_variable, precedence of operators (especially *, **)
code : program;
program : global_declaration program
        | function_program;

global_declaration : INT VARIABLE ';'{
               cout<<"global "<<$2<<endl;
              //  int_scope[scope][$2]=0;
               check_scope[0].insert($2);
            }
            | CHAR VARIABLE '[' INT_NUMBER ']' ';'{
                cout<<"global "<<$2<<endl; 
                // string_scope[scope][$2]="";
                check_scope[0].insert($2);
            }
            | INT VARIABLE EQ {expression_statements.clear();} int_expression ';'{
                cout<<"global "<<$2<<endl; 
                for(auto code_lines:expression_statements)
                cout<<code_lines<<endl;
                expression_statements.clear();
                cout<<$2<<" = "<<$5<<endl;
                check_scope[0].insert($2);
           } ;

declaration : INT VARIABLE ';'{
              //  int_scope[scope][$2]=0;
               check_scope[1].insert($2);
              //  cout<<$2<<endl;
            }
            | CHAR VARIABLE '[' int_expression ']' ';'{
                // string_scope[scope][$2]="";
               check_scope[1].insert($2);
               expression_statements.clear();
            }
            | INT VARIABLE EQ {expression_statements.clear();} int_expression ';' {
              for(auto code_lines:expression_statements)
              cout<<code_lines<<endl;
              expression_statements.clear();
              cout<<$2<<" = "<<$5<<endl;
              check_scope[1].insert($2);
              };
            

function_program : function function_program;
                 | ;

// function
function : function_declaration '{' {scope++;} function_body '}' {
  // int_scope[scope].clear();
  // string_scope[scope].clear();
  scope--;
  check_scope[1].clear();
  reset_param_count();
  };
function_declaration : INT VARIABLE {cout<<$2<<":\n";} '(' declaration_parameters ')'{reset_param_count();};
declaration_parameters : multiple_parameters | ;
multiple_parameters : one_parameter | one_parameter ',' multiple_parameters;
one_parameter : INT VARIABLE  {
                // int_scope[1][$2]=0;
                check_scope[1].insert($2);
                cout<<$2<<" = "<<generate_param_var()<<endl;
              }
              | CHAR VARIABLE '[' {expression_statements.clear(); }size ']'{
                // string_scope[1][$2]="";
                check_scope[1].insert($2);
                cout<<$2<<" = "<<generate_param_var()<<endl;
              };
size : int_expression {
  // for(auto code_lines:expression_statements)
  // cout<<code_lines<<endl;
  expression_statements.clear();
}| ;

// main
// main_function : INT MAIN {cout<<"main"<<":\n";} '(' declaration_parameters ')' '{' function_body '}' ;

// function_body
function_body : declaration function_body
              | fun_lines;
fun_lines : fun_lines oneline | ;
oneline : assignment | call_function | return_line | conditionals | for_loop | while_loop | empty_line;

// assignment
//      -> considered expressions as string
assignment : assignment_initial ';'{$$=strdup($1);};
assignment_initial: VARIABLE EQ {expression_statements.clear();} int_expression {
                check_variable_error($1);
                for(auto code_lines:expression_statements)
                cout<<code_lines<<endl;
                expression_statements.clear();
                cout<<$1<<" = "<<$4<<endl;
           } | VARIABLE '[' {expression_statements.clear();} int_expression {
               check_variable_error($1);
               for(auto code_lines:expression_statements)
                cout<<code_lines<<endl;} ']' {expression_statements.clear();} EQ string_expression {
                for(auto code_lines:expression_statements)
                cout<<code_lines<<endl;
                expression_statements.clear();
                cout<<$1<<'['<<$4<<']'<<" = "<<$9<<endl;
                };
// expressions -> int , string
int_expression : E{
                 if((string)$$=="t"+to_string(t_count))
                 $$=$1;
                 else
                 {
                    string temp_var = generate_t_var();
                    expression_statements.push_back(temp_var+" = "+(string)$1);
                    $$=strdup((char*)(temp_var.c_str()));
                 }
               };
E : E '+' T {
      string temp_var = generate_t_var();
      expression_statements.push_back(temp_var+" = "+(string)$1+" + "+(string)$3);
      $$=strdup((char*)(temp_var.c_str()));
  }
  | E '-' T {
      string temp_var = generate_t_var();
      expression_statements.push_back(temp_var+" = "+(string)$1+" - "+(string)$3);
      $$=strdup((char*)(temp_var.c_str()));
  }
  | T {$$=$1;};
T : T '/' F {
      string temp_var = generate_t_var();
      expression_statements.push_back(temp_var+" = "+(string)$1+" / "+(string)$3);
      $$=strdup((char*)(temp_var.c_str()));
  }
  | T '*' F {
      string temp_var = generate_t_var();
      expression_statements.push_back(temp_var+" = "+(string)$1+" * "+(string)$3);
      $$=strdup((char*)(temp_var.c_str()));
  }
  | F {$$=$1;};
F : expression_terminals EXP F {
      string temp_var = generate_t_var();
      expression_statements.push_back(temp_var+" = "+(string)$1+" ** "+(string)$3);
      $$=strdup((char*)(temp_var.c_str()));
  }
  | expression_terminals {$$=$1;};
expression_terminals : '(' E ')' {
                        $$=strdup($2);
                     }
                     | INT_NUMBER {
                        $$=strdup($1);
                     }
                     | VARIABLE {
                        $$=strdup($1);
                        check_variable_error($1);
                     }
                     | function_call {
                        string temp_var=generate_t_var();
                        $$=strdup((char*)temp_var.c_str());
                        expression_statements.push_back(temp_var+" = retval");
                     };

string_expression : CHARACTER {$$=strdup($1);}| VARIABLE '[' int_expression ']' {
         string temp_var=generate_t_var();
         string temp=temp_var+" = " + (string)$1 + "[" + (string)$3 + "]";
         expression_statements.push_back(temp);
         $$=strdup((char*)temp_var.c_str());
         check_variable_error($1);
  };

// function_call
function_call : VARIABLE '(' ')' {
                expression_statements.push_back("call " + (string)$1);
                // cout<<"call "<<$1<<endl;
              } | VARIABLE '(' function_parameters ')' {
                  reverse(parameters[$3].begin(),parameters[$3].end());
                  for(auto parameter : parameters[$3])
                  {
                    expression_statements.push_back(generate_param_var() + " = " + parameter);
                    // cout<<generate_param_var()<<" = "<<parameter<<endl;
                  }
                  parameters.erase($3);
                  reset_param_count();
                  expression_statements.push_back("call " + (string)$1);
              };
call_function :   function_call ';'{
                      for(auto code_lines : expression_statements)
                      cout<<code_lines<<endl;
                      expression_statements.clear();
              };
function_parameters : int_expression {
                      $$=func_para_count++;
                    //   for(auto code_lines : expression_statements)
                    //   cout<<code_lines<<endl;
                    //   expression_statements.clear();
                      parameters[$$].push_back($1);
                    }
                    | STRING {
                      $$=func_para_count++;
                    //   expression_statements.clear();
                         string temp_var=generate_t_var();
                         expression_statements.push_back(temp_var + " = " + (string)$1);
                    //   cout<<temp_var<<" = "<<$1<<endl;
                      parameters[$$].push_back(temp_var);
                    }
                    | int_expression {
                    //   for(auto code_lines : expression_statements)
                    //   cout<<code_lines<<endl;
                    //   expression_statements.clear();
                    }',' function_parameters {
                      $$=func_para_count++;
                      parameters[$$]=parameters[$4];
                      parameters.erase($4);
                      parameters[$$].push_back($1);
                    }
                    | STRING {
                      string temp_var=generate_t_var();
                      expression_statements.push_back(temp_var + " = " + string($1));
                    //   cout<<temp_var<<" = "<<$1<<endl;
                      $1=strdup((char*)(temp_var.c_str()));
                    }',' function_parameters {
                      $$=func_para_count++;
                    //   expression_statements.clear();
                      parameters[$$]=parameters[$4];
                      parameters.erase($4);
                      parameters[$$].push_back($1);
                    };

// print
// print: PRINT '(' STRING print_parameters ')' ';';
// print_parameters : ',' function_parameters | ;

// return
return_line : RETURN {expression_statements.clear();} int_expression {
                for(auto code_lines:expression_statements)
                cout<<code_lines<<endl;
                cout<<"retval = "<<$3<<endl;
                cout<<"return\n";
                expression_statements.clear();
                } ';';

// conditionals
conditionals : unpaired_conditional | outer_most_paired_conditional;
unpaired_conditional : initial_if  '{' fun_lines '}' {cout<<False[$1]<<":\n";} | initial_if  oneline {cout<<False[$1]<<":\n";};
outer_most_paired_conditional : if_part outer_most_else_statement {cout<<$1<<":\n";};
if_statement : initial_if '{' fun_lines '}' {$$=num++;False[$$]=False[$1];} | initial_if if_line {$$=num++;False[$$]=False[$1];};
if_line : paired_conditionals | assignment | call_function | for_loop_paired | while_loop_paired | return_line | empty_line;
paired_conditionals :  if_part else_statement {cout<<$1<<":\n";};
else_statement : ELSE '{' fun_lines '}' 
               | ELSE if_line ;
outer_most_else_statement : ELSE '{' fun_lines '}' 
                         | ELSE oneline  ;
initial_if : IF  '(' condition ')'{
             string label = generate_l_label();
             condition_code[$3]=replace(condition_code[$3],"!#true",label);
             True[$3]=label;
             label = generate_l_label();
             False[$3]=label;
             condition_code[$3]=replace(condition_code[$3],"!#false",label);
             $$=num++;
             print_output(condition_code[$3]);
             cout<<True[$3]<<":\n";
             False[$$]=False[$3];
           };

if_part : if_statement {   
               string exit_label=generate_l_label();
               cout<<"goto "<<exit_label<<endl;
               cout<<False[$1]<<":\n";
               $$=strdup((char*)exit_label.c_str());
             } 


// condition
condition : and_condition {
  $$=num++;
  // string label = generate_l_label();
  // condition_code[$$]=replace(condition_code[$1],"true",label);
  // True[$$]=label;
  // label = generate_l_label();
  condition_code[$$]=condition_code[$1];
  condition_code[$$].push_back("goto");
  condition_code[$$].push_back("!#false");
  condition_code[$$].push_back("\n");
  // False[$$]=label;
} | and_condition OR condition {
  $$=num++;
  // True[$$]=True[$3];
  // condition_code[$$]=replace(condition_code[$1],"true",True[$$]);
  condition_code[$$]=condition_code[$1];
  condition_code[$$].insert(condition_code[$$].end(),condition_code[$3].begin(),condition_code[$3].end());
  // False[$$]=False[$3];
};
and_condition : one_condition {
  $$=num++;
  vector<string>vec=condition_code[$1];
  string label=generate_l_label();
  False[$$]=label;
  condition_code[$$]=replace(vec,"!#false",label);
  condition_code[$$].push_back(label+":\n");
}| one_condition AND and_condition {
  $$=num++;
  vector<string>vec=condition_code[$1];
  False[$$]=False[$3];
  string label=generate_l_label();
  condition_code[$$]=replace(vec,"!#true",label);
  condition_code[$$]=replace(condition_code[$$],"!#false",False[$$]);
  condition_code[$$].push_back(label+":\n");
  condition_code[$$].insert(condition_code[$$].end(),condition_code[$3].begin(),condition_code[$3].end());
}
one_condition : int_expression COMPARE int_expression {
  $$=num++;
  string temp_var=generate_t_var();
  string temp= temp_var+ " = " + (string)$1 + " " + (string)$2 + " " + (string)$3;
  expression_statements.push_back(temp);
  temp= "if ("+ temp_var + ") goto !#true";
  expression_statements.push_back(temp);
  temp= "goto !#false";
  expression_statements.push_back(temp);
  for(int i=0;i<expression_statements.size();i++)
  {
    string word="";
    for(int j=0;j<expression_statements[i].size();j++)
    {
      if(expression_statements[i][j]==' ')
      {
        condition_code[$$].push_back(word);
        word="";
      }
      else
      word.push_back(expression_statements[i][j]);
    }
    condition_code[$$].push_back(word);
    condition_code[$$].push_back("\n");
  }
  // 
  expression_statements.clear();
}| '(' condition ')' {
  $$=num++;
  condition_code[$$]=condition_code[$2];
}| '!' '(' condition ')'{
  $$=num++;
  // cout<<"*******\n";
  // print_output(condition_code[$3]);
  condition_code[$$]=swap_bool(condition_code[$3]);
  // cout<<"*******\n";
  // print_output(condition_code[$$]);
  // cout<<"*******\n";
}


// expression : int_expression {strcpy($$,$1);} | string_expression {strcpy($$,$1);} ;


// for_loop
for_loop :  for_loop_initial ';' for_assign ')' '{' fun_lines '}' {
              // update_t_var(for_assign_statements[$3]);
              for(auto code_lines : for_assign_statements[$3])
              cout<<code_lines<<endl;
              cout<<"goto "<<start_end_for[$1].first<<endl;
              cout<<start_end_for[$1].second<<":\n";
         }| for_loop_initial ';' for_assign ')' oneline{
              // update_t_var(for_assign_statements[$3]);
              for(auto code_lines : for_assign_statements[$3])
              cout<<code_lines<<endl;
              cout<<"goto "<<start_end_for[$1].first<<endl;
              cout<<start_end_for[$1].second<<":\n";
         };
for_loop_paired : for_loop_initial ';' for_assign ')' '{' fun_lines '}' {
              // update_t_var(for_assign_statements[$3]);
              for(auto code_lines : for_assign_statements[$3])
              cout<<code_lines<<endl;
              cout<<"goto "<<start_end_for[$1].first<<endl;
              cout<<start_end_for[$1].second<<":\n";
         }| for_loop_initial ';' for_assign ')' if_line{
              // update_t_var(for_assign_statements[$3]);
              for(auto code_lines : for_assign_statements[$3])
              cout<<code_lines<<endl;
              cout<<"goto "<<start_end_for[$1].first<<endl;
              cout<<start_end_for[$1].second<<":\n";
         };
for_initial : assignment_initial | ;
for_assign : for_assignment {
  $$=for_assign_num++;
  for_assign_statements[$$]=for_assignment_statements[$1];
  // t_count=init_t_count;
}| {$$=for_assign_num++;};
for_assignment : VARIABLE EQ {expression_statements.clear();}int_expression  {
                $$=for_assignment_num++;
                for_assignment_statements[$$]=expression_statements;
                for_assignment_statements[$$].push_back((string)$1 + " = " + (string)$4);
                expression_statements.clear();
           }
           | VARIABLE '[' {expression_statements.clear();} int_expression ']' EQ string_expression {
                $$=for_assignment_num++;
                for_assignment_statements[$$]=expression_statements;
                for_assignment_statements[$$].push_back((string)$1 + "[" + (string)$4 + "]" + " = " + (string)$7);
                expression_statements.clear();
           };
for_loop_initial : FOR '(' for_initial {
                       for_loop_top=generate_l_label();
                       cout<<for_loop_top<<":\n";if_label="#";} ';' condition {
                        $$=for_num++;
                        string label = generate_l_label();
                        condition_code[$6]=replace(condition_code[$6],"!#true",label);
                        True[$6]=label;
                        label = generate_l_label();
                        False[$6]=label;
                        condition_code[$6]=replace(condition_code[$6],"!#false",label);
                        print_output(condition_code[$6]);
                        start_end_for[$$]={for_loop_top,False[$6]};
                        cout<<True[$6]<<":\n";
                        // init_t_count=t_count;
                       };
// while_loop
while_loop : initial_while '{' fun_lines '}' {
                          cout<<"goto "<<start_end_while[$1].first<<endl;
                          cout<<start_end_while[$1].second<<":\n";
                          start_end_while.erase($1);
                    }| initial_while oneline{
                          cout<<"goto "<<start_end_while[$1].first<<endl;
                          cout<<start_end_while[$1].second<<":\n";
                          start_end_while.erase($1);
                    };
while_loop_paired : initial_while '{' fun_lines '}' {
                          cout<<"goto "<<start_end_while[$1].first<<endl;
                          cout<<start_end_while[$1].second<<":\n";
                          start_end_while.erase($1);
                    }
                    | initial_while if_line{
                          cout<<"goto "<<start_end_while[$1].first<<endl;
                          cout<<start_end_while[$1].second<<":\n";
                          start_end_while.erase($1);
                    };
initial_while : WHILE {loop_top=generate_l_label();
                cout << loop_top <<":\n";
                } '(' condition ')' {
                         string label = generate_l_label();
                         condition_code[$4]=replace(condition_code[$4],"!#true",label);
                         True[$4]=label;
                         label = generate_l_label();
                         False[$4]=label;
                         condition_code[$4]=replace(condition_code[$4],"!#false",label);
                         print_output(condition_code[$4]);
                         $$=while_num++;
                         start_end_while[$$]={loop_top,False[$4]};
                         cout<<True[$4]<<":\n";                    
                } ;
// empty_line
empty_line : ';';

%%

void yyerror(char *s) {
    cerr<<s<<endl;
    exit(1);
}

int main(void) {
    yyparse();
}