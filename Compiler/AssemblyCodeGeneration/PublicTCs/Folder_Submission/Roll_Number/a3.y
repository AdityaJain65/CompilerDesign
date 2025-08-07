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
  bool first_global=true;
  bool first_function=true;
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
  int if_part_count=0;
  int global_offset=0;
  int max_offset=0;
  int line=-1;
  stack<int>func_offset;
  map<int,vector<string>>parameters;
  map<int,vector<string>>for_assign_statements;
  map<int,vector<string>>for_assignment_statements;
  map<int,pair<string,string>>start_end_while;
  map<int,pair<string,string>>start_end_for;
  map<int,map<string,int>>int_scope;
  map<int,map<string,string>>string_scope;
  vector<string>expression_statements;
  map<int,vector<string>>function_parameters_statements;
  map<int,vector<string>>condition_code;
  vector<string>data_section;
  set<string>function_parameters;
  map<int,string>exit_labels;
  map<int,set<string>>check_scope; 
  map<int,string>True;
  map<int,string>False;
  map<int,int>stack_pointer_offset;
  map<int,int>stack_pointer_offset_while;
  map<string,string>var_type;
  int offset=0;
  int declaration_offset=4;
  int printf_count=0;
  map<string,int>offset_from_base_pointer;
  vector<string>assembly_code;
  string generate_t_var()
  {
      return "t"+to_string(++t_count);
  }
  string generate_l_label()
  {
      return ".L"+to_string(++l_count);
  }
  string generate_printf_string()
  {
      return "fmt"+to_string(++printf_count);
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
      // cout<<word;
      assembly_code.push_back(word);
      if(word[word.size()-1]!='\n')
      assembly_code.push_back(" ");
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
  string conditional_jmp(string relational_operator)
  {
     if(relational_operator=="<")
     return "jl";
     if(relational_operator==">")
     return "jg";
     if(relational_operator=="<=")
     return "jle";
     if(relational_operator==">=")
     return "jge";
     if(relational_operator=="==")
     return "je";
     if(relational_operator=="!=")
     return "jne";
  }

%}

%union {
    char* var_name;
    char* int_number;
    char* compare;
    char* and_label;
    int count;
    char* string;
};

%token EQ IF ELSE WHILE RETURN INT CHAR MAIN AND OR PRINTF HEADER
%token<var_name> VARIABLE
%token<int_number> INT_NUMBER
%token<var_name> CHARACTER
%token<compare> COMPARE
%token<string>STRING
%type<var_name> int_expression
%type<var_name> string_expression assignment_initial assignment
%type<var_name> E T F expression_terminals function_call 
%type<int_number> integer_literal 
%type<count>  initial_if  outer_most_paired_conditional
%type<count> unpaired_conditional paired_conditionals if_statement
%type<count> initial_while if_part
%type<count> function_parameters condition and_condition one_condition print_parameters

%%

// to check: scope while declaring functions, undefined_variable, precedence of operators (especially *, **)
code : HEADER program;
program : global_declaration program | function_program {
  if(data_section.size()!=0)
  {
    // cout<<"   .data\n";
    assembly_code.push_back("   .data\n");
    for(auto strings : data_section)
    {
      // cout<<strings<<endl;
      assembly_code.push_back(strings);
      assembly_code.push_back("\n");
    }
  }
  for(auto code : assembly_code)
  {
    cout<<code;
  }
};

global_declaration : INT VARIABLE ';'{
               if(first_global)
               {
                  // cout<<"   .bss\n";
                  assembly_code.push_back("   .bss\n");
                  // cout<<$2<<":  "<<".space "<<4<<endl;
                  assembly_code.push_back($2);
                  assembly_code.push_back(":  ");
                  assembly_code.push_back(".space ");
                  assembly_code.push_back(to_string(4));
                  assembly_code.push_back("\n");
                  first_global=false;
               }
               else
               {
                  // cout<<$2<<":  "<<".space "<<4<<endl;
                  assembly_code.push_back($2);
                  assembly_code.push_back(":  ");
                  assembly_code.push_back(".space ");
                  assembly_code.push_back(to_string(4));
                  assembly_code.push_back("\n");
               }
               check_scope[0].insert($2);
               var_type[$2]="int";
            }
            | CHAR VARIABLE '[' integer_literal ']' ';'{
               if(first_global)
               {
                  // cout<<".bss\n";
                  // cout<<$2<<":  "<<".space "<<$4<<endl;
                  assembly_code.push_back("   .bss\n");
                  assembly_code.push_back($2);
                  assembly_code.push_back(":  ");
                  assembly_code.push_back(".space ");
                  assembly_code.push_back($4);
                  assembly_code.push_back("\n");
                  first_global=false;
               }
               else
               {
                  // cout<<$2<<":  "<<".space "<<$4<<endl;
                  assembly_code.push_back($2);
                  assembly_code.push_back(":  ");
                  assembly_code.push_back(".space ");
                  assembly_code.push_back($4);
                  assembly_code.push_back("\n");
               }
               check_scope[0].insert($2);
               var_type[$2]="char array";
            };      

integer_literal : INT_NUMBER {$$=strdup($1);}| '+' INT_NUMBER {$$=strdup($2);}
      | '-' INT_NUMBER {
        string temp="-"+(string)$2;
        $$=strdup((char*)temp.c_str());
      };

function_program : function function_program;
                 | main_function ;

// function
function : function_declaration '{' {scope++;} function_body '}' {
  offset=0;
  assembly_code[line]=to_string(abs(max_offset));
  line=-1;
  max_offset=0;
  offset_from_base_pointer.clear();
  function_parameters.clear();
  scope--;
  check_scope[1].clear();
  reset_param_count();
  };
function_declaration : INT VARIABLE {
  if(first_function)
  {
    //  cout<<"    .text\n";
     assembly_code.push_back("    .text\n");
     first_function=false;
  }
  // cout<<"    .globl "<<$2<<endl;
  // cout<<$2<<":\n";
  assembly_code.push_back("    .globl ");
  assembly_code.push_back((string)$2 + "\n");
  assembly_code.push_back((string)$2 + ":\n");
  } '(' declaration_parameters ')'{declaration_offset=4;reset_param_count();};
declaration_parameters : multiple_parameters | ;
multiple_parameters : one_parameter | one_parameter ',' multiple_parameters;
one_parameter : INT VARIABLE  {
                // int_scope[1][$2]=0;
                check_scope[1].insert($2);
                // cout<<$2<<" = "<<generate_param_var()<<endl;
                declaration_offset+=4;
                offset_from_base_pointer[$2]=declaration_offset;
                var_type[$2]="int";
              }
              | CHAR VARIABLE '[' ']'{
                // string_scope[1][$2]="";
                check_scope[1].insert($2);
// check this   
                declaration_offset+=4;
                var_type[$2]="char array";
                offset_from_base_pointer[$2]=declaration_offset;
                function_parameters.insert($2);
                // cout<<$2<<" = "<<generate_param_var()<<endl;
              };

// TAC also needed
// main
main_function : INT MAIN {
  if(first_function)
  {
     assembly_code.push_back("    .text\n");
     first_function=false;
  }
  // cout<<"    .globl "<<"main\n";
  // cout<<"main"<<":\n";
  assembly_code.push_back("    .globl main\n");
  assembly_code.push_back("main:\n");
  } '(' ')' '{'{scope++;} function_body '}' {
              offset=0;
              assembly_code[line]=to_string(abs(max_offset));
              line=-1;
              max_offset=0;
              offset_from_base_pointer.clear();
              scope--;
              check_scope[1].clear();
              reset_param_count();
              };

// function_body
function_body : declaration function_body
              | {
                  assembly_code.push_back("pushl   %ebp\n");
                  assembly_code.push_back("movl    %esp, %ebp\n");
                  assembly_code.push_back("subl   $");
                  assembly_code.push_back("!#offset");
                  line=assembly_code.size()-1;
                  assembly_code.push_back(", %esp\n");
                  // cout<<"subl    $1000000, %esp\n";
                } fun_lines return_line;
fun_lines : oneline fun_lines | ;
oneline : assignment | call_function  | conditionals | while_loop | empty_line | print;

declaration : INT VARIABLE ';'{
               check_scope[1].insert($2);
               offset-=4;
               max_offset=min(max_offset,offset);
               offset_from_base_pointer[$2]=offset;
               var_type[$2]="int";
            }
            | CHAR VARIABLE '[' integer_literal ']' ';'{
               check_scope[1].insert($2);
               expression_statements.clear();
               offset-=atoi($4);
               max_offset=min(max_offset,offset);
               offset_from_base_pointer[$2]=offset;
               var_type[$2]="char array";
            }; 

// assignment
//      -> considered expressions as string
assignment : assignment_initial ';';
assignment_initial: VARIABLE EQ {expression_statements.clear();} int_expression {
                check_variable_error($1);
                string var=(string)$1;
                if(check_scope[1].count($1)==1)
                {
                  // string sign ="+ ";
                  // if(offset_from_base_pointer[$1]<0)
                  // sign="";
                  var=to_string(offset_from_base_pointer[$1])  + "(%ebp)";
                }
                expression_statements.push_back("movl   " + to_string(offset_from_base_pointer[$4])+"(%ebp)" + ", %ebx");
                expression_statements.push_back("movl   %ebx, " + var);
                for(auto code_lines:expression_statements)
                {
                  assembly_code.push_back(code_lines);
                  assembly_code.push_back("\n");
                }
                expression_statements.clear();
           } | VARIABLE '[' {expression_statements.clear();} int_expression {
               check_variable_error($1);
              for(auto code_lines:expression_statements)
                {
                  assembly_code.push_back(code_lines);
                  assembly_code.push_back("\n");
                }} ']' {expression_statements.clear();} EQ string_expression {
                if(check_scope[1].count($1)==0)
                {
                    expression_statements.push_back("leal    " + (string)$1 + ", %ebx");
                    expression_statements.push_back("addl    " + to_string(offset_from_base_pointer[$4]) + "(%ebp), %ebx");
                    // expression_statements.push_back("addl    " + (string)$1 + ", %eax");
                }
                else
                {
                    string sign="+ ";
                    if(offset_from_base_pointer[$1]<0)
                    sign="";
                    expression_statements.push_back("leal    " + to_string(offset_from_base_pointer[$1]) + "(%ebp), %ebx");
                    if(function_parameters.count($1)==1)
                    {
                      expression_statements.push_back("movl    0(%ebx), %ebx");
                    }
                    // expression_statements.push_back("movl    0(%ebx), %ebx");
                    expression_statements.push_back("addl    " + to_string(offset_from_base_pointer[$4]) + "(%ebp), %ebx");
                }
                expression_statements.push_back("movb   " + to_string(offset_from_base_pointer[$9])+ "(%ebp)" +", %al");
                expression_statements.push_back("movb   %al, 0(%ebx)");
                for(auto code_lines:expression_statements)
                {
                  assembly_code.push_back(code_lines);
                  assembly_code.push_back("\n");
                }
                expression_statements.clear();
                // cout<<$1<<'['<<$4<<']'<<" = "<<$9<<endl;
                };
// expressions -> int , string
int_expression : E{
                 if((string)$$=="t"+to_string(t_count))
                 $$=$1;
                 else
                 {
                    string temp_var = generate_t_var();
                    // expression_statements.push_back(temp_var+" = "+(string)$1);
                    offset-=4;
                    offset_from_base_pointer[temp_var]=offset;
                    max_offset=min(max_offset,offset);
                    expression_statements.push_back("movl   " + to_string(offset_from_base_pointer[$1]) + "(%ebp), %ebx");
                    expression_statements.push_back("movl   %ebx, " + to_string(offset) + "(%ebp)");
                    // expression_statements.push_back("movl   " + to_string(offset_from_base_pointer[$1]) + "(%ebp), " + to_string(offset)+"(%ebp)");
                    $$=strdup((char*)(temp_var.c_str()));
                 }
               };
E : E '+' T {
      string temp_var = generate_t_var();
      $$=strdup((char*)(temp_var.c_str()));
      // expression_statements.push_back(temp_var+" = "+(string)$1+" + "+(string)$3);
      offset-=4;
      offset_from_base_pointer[temp_var]=offset;
      max_offset=min(max_offset,offset);
      expression_statements.push_back("movl   " + to_string(offset_from_base_pointer[$1]) + "(%ebp), %eax");
      expression_statements.push_back("addl   " + to_string(offset_from_base_pointer[$3]) + "(%ebp), %eax");
      expression_statements.push_back("movl   %eax, " + to_string(offset) + "(%ebp)");
      //expression_statements.push_back("movl   %eax, " + to_string(offset_from_base_pointer[$$]) + "(%ebp)");
  }
  | E '-' T {
      string temp_var = generate_t_var();
      $$=strdup((char*)(temp_var.c_str()));
      offset-=4;
      offset_from_base_pointer[temp_var]=offset;
      max_offset=min(max_offset,offset);
      // expression_statements.push_back(temp_var+" = "+(string)$1+" - "+(string)$3);
      expression_statements.push_back("movl   " + to_string(offset_from_base_pointer[$1]) + "(%ebp), %eax");
      expression_statements.push_back("subl   " + to_string(offset_from_base_pointer[$3]) + "(%ebp), %eax");
      expression_statements.push_back("movl   %eax, " + to_string(offset) + "(%ebp)");
      // expression_statements.push_back("movl   %eax, " + to_string(offset_from_base_pointer[$$]) + "(%ebp)");
  }
  | T {$$=$1;};
T : T '/' F {
      // expression_statements.push_back(temp_var+" = "+(string)$1+" / "+(string)$3);
      string temp_var = generate_t_var();
      $$=strdup((char*)(temp_var.c_str()));
      offset-=4;
      offset_from_base_pointer[temp_var]=offset;
      max_offset=min(max_offset,offset);
      expression_statements.push_back("movl   " + to_string(offset_from_base_pointer[$1]) + "(%ebp), %eax");
      expression_statements.push_back("cdq");
      expression_statements.push_back("idivl   " + to_string(offset_from_base_pointer[$3]) + "(%ebp), %eax");
      // expression_statements.push_back("movl   %eax, " + to_string(offset_from_base_pointer[$$]) + "(%ebp)");
      expression_statements.push_back("movl   %eax, " + to_string(offset) + "(%ebp)");
  }
  | T '*' F {
      // expression_statements.push_back(temp_var+" = "+(string)$1+" * "+(string)$3);
      string temp_var = generate_t_var();
      $$=strdup((char*)(temp_var.c_str()));
      offset-=4;
      offset_from_base_pointer[temp_var]=offset;
      max_offset=min(max_offset,offset);
      expression_statements.push_back("movl   " + to_string(offset_from_base_pointer[$1]) + "(%ebp), %eax");
      expression_statements.push_back("imull   " + to_string(offset_from_base_pointer[$3]) + "(%ebp), %eax");
      // expression_statements.push_back("movl   %eax, " + to_string(offset_from_base_pointer[$$]) + "(%ebp)");
      expression_statements.push_back("movl   %eax, " + to_string(offset) + "(%ebp)");
  }
  | F {$$=strdup($1);};
F : expression_terminals {$$=strdup($1);};
expression_terminals : '(' E ')' {
                        $$=strdup($2);
                     }
                     | integer_literal {
                        string temp_var=generate_t_var();
                        $$=strdup((char*)temp_var.c_str());
                        offset-=4;
                        offset_from_base_pointer[temp_var]=offset;
                        max_offset=min(max_offset,offset);
                        // expression_statements.push_back("movl   $" + (string)$1 + ", " + to_string(offset_from_base_pointer[$$])+"(%ebp)");
                        expression_statements.push_back("movl   $" + (string)$1 +"," + to_string(offset) + "(%ebp)");
                     }
                     | VARIABLE {
                        string temp_var=generate_t_var();
                        $$=strdup((char*)temp_var.c_str());
                        offset-=4;
                        offset_from_base_pointer[temp_var]=offset;
                        max_offset=min(max_offset,offset);
                        if(var_type[$1]=="int")
                        {
                        string var=(string)$1;
                        if(check_scope[1].count($1)==1)
                        {
                          // string sign="+ ";
                          // if(offset_from_base_pointer[$1]<0)
                          // sign="";
                          var=to_string(offset_from_base_pointer[$1]) + "(%ebp)";
                        }
                        expression_statements.push_back("movl   " + var  + ", %ebx");
                        expression_statements.push_back("movl   %ebx, " + to_string(offset) + "(%ebp)");
                        }
                        else
                        {
                          string var=(string)$1;
                          if(check_scope[1].count($1)==1)
                          {
                            var=to_string(offset_from_base_pointer[$1]) + "(%ebp)";
                            expression_statements.push_back("leal   " + var  + ", %ebx");
                            if(function_parameters.count($1)==1)
                            {
                              expression_statements.push_back("movl   0(%ebx), %ebx");
                            }
                            expression_statements.push_back("movl   %ebx, " + to_string(offset) + "(%ebp)");
                            // expression_statements.push_back("movl    " + var + to_string(offset) + "(%ebp)");
                          }
                          else
                          {
                            // expression_statements.push_back("pushl    $0");
                            // expression_statements.push_back("movl   $0," + to_string(offset) + "(%ebp)");
                            expression_statements.push_back("leal   " + var + ", %ebx");
                            expression_statements.push_back("movl   %ebx, " + to_string(offset) + "(%ebp)");
                          }
                        }
                        check_variable_error($1);
                     }
                     | function_call {
                        string temp_var=generate_t_var();
                        $$=strdup((char*)temp_var.c_str());
                        offset-=4;
                        offset_from_base_pointer[temp_var]=offset;
                        max_offset=min(max_offset,offset);
                        expression_statements.push_back("movl   %eax, " + to_string(offset) + "(%ebp)");
                        // expression_statements.push_back(temp_var+" = retval");
                     };

string_expression : CHARACTER {
                  string temp_var=generate_t_var();
                  $$=strdup((char*)temp_var.c_str());
                  offset-=4;
                  offset_from_base_pointer[temp_var]=offset;
                  max_offset=min(max_offset,offset);
                  // expression_statements.push_back("pushl   $0");
                  expression_statements.push_back("movl   $0," + to_string(offset) + "(%ebp)");
                  if(((string)$1)!="\'\\0\'")
                  expression_statements.push_back("movb   $" + ((string)$1) + ", " + to_string(offset) + "(%ebp)" );
                  }| VARIABLE '[' int_expression ']' {
                    string temp_var=generate_t_var();
                    $$=strdup((char*)temp_var.c_str());
                    offset-=4;
                    offset_from_base_pointer[temp_var]=offset;
                    max_offset=min(max_offset,offset);
                    if(check_scope[1].count($1)==0)
                    {
                        expression_statements.push_back("leal    " + (string)$1 + ", %eax");
                        expression_statements.push_back("addl    " + to_string(offset_from_base_pointer[$3]) + "(%ebp), %eax");
                    }
                    else
                    {
                        string sign="+ ";
                        if(offset_from_base_pointer[$1]<0)
                        sign="";
                        expression_statements.push_back("leal    "  + to_string(offset_from_base_pointer[$1]) +  "(%ebp), %eax");
                        if(function_parameters.count($1)==1)
                        {
                          expression_statements.push_back("movl   0(%eax), %eax");
                        }
                        // expression_statements.push_back("movl    0(%eax), %eax");
                        expression_statements.push_back("addl    " + to_string(offset_from_base_pointer[$3]) + "(%ebp), %eax");
                    }
                    // expression_statements.push_back("pushl   $0");
                    expression_statements.push_back("movl   $0," + to_string(offset) + "(%ebp)");
                    // expression_statements.push_back("movb   0(%eax), " + to_string(offset) + "(%ebp)" );
                    expression_statements.push_back("movb   0(%eax), %al");
                    expression_statements.push_back("movb   %al, " + to_string(offset) + "(%ebp)");
                    // expression_statements.push_back("pushb   0(%eax)");
                    // string temp=temp_var+" = " + (string)$1 + "[" + (string)$3 + "]";
                    // expression_statements.push_back(temp);
                    check_variable_error($1);
                  };

// function_call
function_call : VARIABLE '(' ')' {
                expression_statements.push_back("call   " + (string)$1);
                // cout<<"call "<<$1<<endl;
                // cout<<"movl    " + to_string(stack_pointer_offset[$1]) + "(%ebp), %esp\n";
                // cout<<"pushl    %esp\n"; 
              } | VARIABLE '(' {} function_parameters ')' {
                  // reverse(parameters[$4].begin(),parameters[$4].end());
                  // expression_statements.push_back("pushl    %esp");
                  // expression_statements.insert(expression_statements.end(),function_parameters_statements[$4].begin(),function_parameters_statements[$4].end());
                  // expression_statements=function_parameters_statements[$4];
                  // offset=func_offset.top();
                  // func_offset.pop();
                  // expression_statements.push_back("movl    " + to_string(offset) + "(%ebp), %esp");
                  // expression_statements.push_back("pushl    %esp");
                  expression_statements=function_parameters_statements[$4];
                  for(auto parameter : parameters[$4])
                  {
                    // expression_statements.push_back(generate_param_var() + " = " + parameter);
                    // cout<<generate_param_var()<<" = "<<parameter<<endl;
                    offset-=4;
                    expression_statements.push_back("pushl    " + to_string(offset_from_base_pointer[parameter])+"(%ebp)");
                    max_offset=min(max_offset,offset);
                  }
                  reset_param_count();
                  expression_statements.push_back("call   " + (string)$1);
                  expression_statements.push_back("addl   $" + to_string(4*parameters[$4].size()) + ", %esp");
                  // cerr<<"!!!!!\n";
                  // for(auto code_lines : expression_statements)
                  //     cerr<<code_lines<<endl;
                  // cerr<<"!!!!!\n";
                  offset+=4*parameters[$4].size();
                  parameters.erase($4);
              };
call_function :   function_call ';'{
                      for(auto code_lines : expression_statements)
                      {
                        assembly_code.push_back(code_lines);
                        assembly_code.push_back("\n");
                      }
                      expression_statements.clear();
              };
function_parameters : int_expression {
                      $$=func_para_count++;
                      parameters[$$].push_back($1);
                      //
                      // offset=func_offset.top();
                      // expression_statements.push_back("movl    " + to_string(offset) + "(%ebp), %esp");
                      // expression_statements.push_back("pushl    %esp");
                      function_parameters_statements[$$]=expression_statements;
                      expression_statements.clear();
                      //
                    }
                    | function_parameters {
                    expression_statements.clear();
                    }',' int_expression {

                      $$=func_para_count++;
                      // offset=func_offset.top();
                      // expression_statements.push_back("movl    " + to_string(offset) + "(%ebp), %esp");
                      // expression_statements.push_back("pushl    %esp");
                      function_parameters_statements[$$]=expression_statements;
                      function_parameters_statements[$$].insert(function_parameters_statements[$$].end(),function_parameters_statements[$1].begin(),function_parameters_statements[$1].end());
                      expression_statements.clear();
                      parameters[$$].push_back($4);
                      parameters[$$].insert(parameters[$$].end(),parameters[$1].begin(),parameters[$1].end());
                      parameters.erase($1);    

                    };

// TAC also needed
// print
print: PRINTF '(' STRING {} print_parameters ')' ';'{
              // reverse(parameters[$5].begin(),parameters[$5].end());
              // expression_statements.push_back("pushl    %esp");
              expression_statements=function_parameters_statements[$5];
              // offset=func_offset.top();
              // func_offset.pop();
              for(auto parameter : parameters[$5])
              {
                offset-=4;
                max_offset=min(max_offset,offset);
                expression_statements.push_back("pushl    " + to_string(offset_from_base_pointer[parameter])+"(%ebp)");
              }
              string temp=generate_printf_string();
              offset-=4;
              max_offset=min(max_offset,offset);
              data_section.push_back(temp + ":   .asciz " + (string)$3);
              expression_statements.push_back("pushl    $"+temp);
              expression_statements.push_back("call   printf");
              expression_statements.push_back("addl   $" + to_string(4*parameters[$5].size()+4) + ", %esp");
              offset+=(4*parameters[$5].size()+4);
              // cout<<4*parameters[$4].size()+4<<endl;
              // cout<<offset<<endl;
              for(auto code_lines : expression_statements)
              {
                assembly_code.push_back(code_lines);
                assembly_code.push_back("\n");
              }
              expression_statements.clear();
};
print_parameters : ',' function_parameters 
{
$$=func_para_count++;
parameters[$$]=parameters[$2];
function_parameters_statements[$$]=function_parameters_statements[$2];
}| {$$=func_para_count++;};

// return
return_line : RETURN {expression_statements.clear();} int_expression {
                // cout<<"retval = "<<$3<<endl;
                expression_statements.push_back("movl   " + to_string(offset_from_base_pointer[$3])+"(%ebp), %eax");
                for(auto code_lines : expression_statements)
                {
                  assembly_code.push_back(code_lines);
                  assembly_code.push_back("\n");
                }
                expression_statements.clear();
                assembly_code.push_back("movl    %ebp, %esp\n");
                assembly_code.push_back("popl    %ebp\n");
                assembly_code.push_back("ret\n");
                } ';';

// conditionals
conditionals : unpaired_conditional | outer_most_paired_conditional;
unpaired_conditional : initial_if  '{' fun_lines '}' {
  assembly_code.push_back(False[$1]+":\n");
  offset=stack_pointer_offset[$1];
  assembly_code.push_back("movl    " + to_string(stack_pointer_offset[$1]) + "(%ebp), %esp\n");
  max_offset=min(max_offset,offset);
  // cout<<"pushl    %esp\n"; 
  assembly_code.push_back("movl    %esp, " + to_string(offset) + "(%ebp)\n"); 
} | initial_if  oneline {
  assembly_code.push_back(False[$1]+":\n");
  offset=stack_pointer_offset[$1];
  max_offset=min(max_offset,offset);
  assembly_code.push_back("movl    " + to_string(stack_pointer_offset[$1]) + "(%ebp), %esp\n");
  // cout<<"pushl    %esp\n"; 
  assembly_code.push_back("movl    %esp, " + to_string(offset) + "(%ebp)\n"); 
};
outer_most_paired_conditional : if_part outer_most_else_statement {
  assembly_code.push_back(exit_labels[$1]+":\n");
  offset=stack_pointer_offset[$1];
  assembly_code.push_back("movl    " + to_string(stack_pointer_offset[$1]) + "(%ebp), %esp\n");
  // cout<<"pushl    %esp\n"; 
  max_offset=min(max_offset,offset);
  assembly_code.push_back("movl    %esp, " + to_string(offset) + "(%ebp)\n"); 
  };
if_statement : initial_if '{' fun_lines '}' {$$=num++;False[$$]=False[$1];stack_pointer_offset[$$]=stack_pointer_offset[$1];} 
             | initial_if if_line {$$=num++;False[$$]=False[$1];stack_pointer_offset[$$]=stack_pointer_offset[$1];};
if_line : paired_conditionals | assignment | call_function | while_loop_paired | return_line | empty_line | print;
paired_conditionals :  if_part else_statement {
  assembly_code.push_back(exit_labels[$1]+":\n");
  offset=stack_pointer_offset[$1];
  max_offset=min(max_offset,offset);
  assembly_code.push_back("movl    " + to_string(stack_pointer_offset[$1]) + "(%ebp), %esp\n");
  // cout<<"pushl    %esp\n"; 
  assembly_code.push_back("movl    %esp, " + to_string(offset) + "(%ebp)\n");
};
else_statement : ELSE '{' fun_lines '}' 
               | ELSE if_line ;
outer_most_else_statement : ELSE '{' fun_lines '}' 
                         | ELSE oneline  ;
//
initial_if : IF  '('{ offset-=4;assembly_code.push_back("movl    %esp, " + to_string(offset) + "(%ebp)\n");max_offset=min(max_offset,offset); global_offset=offset;} condition ')'{
             string label = generate_l_label();
             condition_code[$4]=replace(condition_code[$4],"!#true",label);
             True[$4]=label;
             label = generate_l_label();
             False[$4]=label;
             condition_code[$4]=replace(condition_code[$4],"!#false",label);
             $$=num++;
             print_output(condition_code[$4]);
             stack_pointer_offset[$$]=global_offset;
             assembly_code.push_back(True[$4] + ":\n");
             offset=stack_pointer_offset[$$];
             assembly_code.push_back("movl    " + to_string(stack_pointer_offset[$$]) + "(%ebp), %esp\n");
             // cout<<"pushl    %esp\n"; 
             assembly_code.push_back("movl    %esp, " + to_string(offset) + "(%ebp)\n");
             global_offset=0;
             False[$$]=False[$4];
             max_offset=min(max_offset,offset);
           };

if_part : if_statement {   
               $$=$1;
               string exit_label=generate_l_label();
               assembly_code.push_back("jmp   " + exit_label + "\n");
               assembly_code.push_back(False[$1] + ":\n");
               offset=stack_pointer_offset[$1];
               assembly_code.push_back("movl    " + to_string(stack_pointer_offset[$1]) + "(%ebp), %esp\n");
               // cout<<"pushl    %esp\n"; 
               assembly_code.push_back("movl    %esp, " + to_string(offset) + "(%ebp)\n");
               max_offset=min(max_offset,offset);
               exit_labels[$$]=exit_label;
             } 


// condition
condition : and_condition {
  $$=num++;
  // string label = generate_l_label();
  // condition_code[$$]=replace(condition_code[$1],"true",label);
  // True[$$]=label;
  // label = generate_l_label();
  condition_code[$$]=condition_code[$1];
  condition_code[$$].push_back("jmp   ");
  condition_code[$$].push_back("!#false");
  condition_code[$$].push_back("\n");
  // False[$$]=label;
} | and_condition {offset=global_offset;} OR condition {
  $$=num++;
  // True[$$]=True[$3];
  // condition_code[$$]=replace(condition_code[$1],"true",True[$$]);
  condition_code[$$]=condition_code[$1];
  condition_code[$$].push_back("movl    " + to_string(global_offset) + "(%ebp), %esp\n");
  // cerr<<global_offset<<endl;
  // condition_code[$$].push_back("pushl    %esp\n");
  condition_code[$$].push_back("movl    %esp, " + to_string(global_offset) + "(%ebp)\n");
  condition_code[$$].insert(condition_code[$$].end(),condition_code[$4].begin(),condition_code[$4].end());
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
  // string temp_var=generate_t_var();
  // string temp= temp_var+ " = " + (string)$1 + " " + (string)$2 + " " + (string)$3;
  // expression_statements.push_back(temp);
  // temp= "if ("+ temp_var + ") goto !#true";
  // expression_statements.push_back(temp);
  expression_statements.push_back("movl   " + to_string(offset_from_base_pointer[$1]) + "(%ebp), %eax");
  expression_statements.push_back("cmpl   " + to_string(offset_from_base_pointer[$3]) + "(%ebp), %eax");
  string jmp_instruction = conditional_jmp($2);
  expression_statements.push_back(jmp_instruction + "   !#true");
  expression_statements.push_back("jmp   !#false");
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
  expression_statements.clear();
}| '(' condition ')' {
  $$=num++;
  condition_code[$$]=condition_code[$2];
}| '!' '(' condition ')'{
  $$=num++;
  condition_code[$$]=swap_bool(condition_code[$3]);
}

// while_loop
while_loop : initial_while '{' fun_lines '}' {
                          assembly_code.push_back("movl    " + to_string(stack_pointer_offset_while[$1]) + "(%ebp), %esp\n");
                          assembly_code.push_back("jmp    " + start_end_while[$1].first + "\n");
                          assembly_code.push_back(start_end_while[$1].second + ":\n");
                          offset=stack_pointer_offset_while[$1];
                          assembly_code.push_back("movl    " + to_string(stack_pointer_offset_while[$1]) + "(%ebp), %esp\n");
                          // cout<<"pushl    %esp\n"; 
                          max_offset=min(offset,max_offset);
                          assembly_code.push_back("movl    %esp, " + to_string(offset) + "(%ebp)\n");
                          start_end_while.erase($1);
                    }| initial_while oneline{
                          // cout<<"movl    " + to_string(stack_pointer_offset_while[$1]) + "(%ebp), %esp\n";
                          // cout<<"jmp    "<<start_end_while[$1].first<<endl;
                          // cout<<start_end_while[$1].second<<":\n";
                          assembly_code.push_back("movl    " + to_string(stack_pointer_offset_while[$1]) + "(%ebp), %esp\n");
                          assembly_code.push_back("jmp    " + start_end_while[$1].first + "\n");
                          assembly_code.push_back(start_end_while[$1].second + ":\n");
                          offset=stack_pointer_offset_while[$1];
                          // cout<<"movl    " + to_string(stack_pointer_offset_while[$1]) + "(%ebp), %esp\n";
                          // cout<<"pushl    %esp\n"; 
                          // cout<<"movl    %esp, " + to_string(offset) + "(%ebp)\n";
                          // start_end_while.erase($1);
                          assembly_code.push_back("movl    " + to_string(stack_pointer_offset_while[$1]) + "(%ebp), %esp\n");
                          // cout<<"pushl    %esp\n"; 
                          max_offset=min(offset,max_offset);
                          assembly_code.push_back("movl    %esp, " + to_string(offset) + "(%ebp)\n");
                          start_end_while.erase($1);
                    };
while_loop_paired : initial_while '{' fun_lines '}' {
                          // cout<<"movl    " + to_string(stack_pointer_offset_while[$1]) + "(%ebp), %esp\n";
                          // cout<<"jmp    "<<start_end_while[$1].first<<endl;
                          // cout<<start_end_while[$1].second<<":\n";
                          assembly_code.push_back("movl    " + to_string(stack_pointer_offset_while[$1]) + "(%ebp), %esp\n");
                          assembly_code.push_back("jmp    " + start_end_while[$1].first + "\n");
                          assembly_code.push_back(start_end_while[$1].second + ":\n");
                          offset=stack_pointer_offset_while[$1];
                          // cout<<"movl    " + to_string(stack_pointer_offset_while[$1]) + "(%ebp), %esp\n";
                          // cout<<"pushl    %esp\n"; 
                          // cout<<"movl    %esp, " + to_string(offset) + "(%ebp)\n";
                          // start_end_while.erase($1);
                          assembly_code.push_back("movl    " + to_string(stack_pointer_offset_while[$1]) + "(%ebp), %esp\n");
                          // cout<<"pushl    %esp\n"; 
                          max_offset=min(offset,max_offset);
                          assembly_code.push_back("movl    %esp, " + to_string(offset) + "(%ebp)\n");
                          start_end_while.erase($1);
                    }
                    | initial_while if_line{
                          assembly_code.push_back("movl    " + to_string(stack_pointer_offset_while[$1]) + "(%ebp), %esp\n");
                          assembly_code.push_back("jmp    " + start_end_while[$1].first + "\n");
                          assembly_code.push_back(start_end_while[$1].second + ":\n");
                          offset=stack_pointer_offset_while[$1];
                          // cout<<"movl    " + to_string(stack_pointer_offset_while[$1]) + "(%ebp), %esp\n";
                          // // cout<<"pushl    %esp\n"; 
                          // cout<<"movl    %esp, " + to_string(offset) + "(%ebp)\n";
                          // start_end_while.erase($1);
                          assembly_code.push_back("movl    " + to_string(stack_pointer_offset_while[$1]) + "(%ebp), %esp\n");
                          // cout<<"pushl    %esp\n"; 
                          max_offset=min(offset,max_offset);
                          assembly_code.push_back("movl    %esp, " + to_string(offset) + "(%ebp)\n");
                          start_end_while.erase($1);
                    };
initial_while : WHILE {loop_top=generate_l_label();
                offset-=4; global_offset=offset;
                max_offset=min(offset,max_offset);
                assembly_code.push_back(loop_top + ":\n");
                // cout<<"pushl    %esp\n"; 
                assembly_code.push_back("movl    %esp, " + to_string(offset) + "(%ebp)\n");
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
                        assembly_code.push_back(True[$4] + ":\n"); 
                        stack_pointer_offset_while[$$]=global_offset;
                        offset=stack_pointer_offset_while[$$];
                        max_offset=min(offset,max_offset);
                        assembly_code.push_back("movl    " + to_string(stack_pointer_offset_while[$$]) + "(%ebp), %esp\n");
                        // cout<<"pushl    %esp\n"; 
                        assembly_code.push_back("movl    %esp, " + to_string(offset) + "(%ebp)\n");
                        global_offset=0;                   
                } ;
// empty_line
empty_line : ';';

%%

void yyerror(char *s) {
    cerr<<s<<num_lines<<endl;
    exit(1);
}

int main(void) {
    yyparse();
}