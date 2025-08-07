// // %{
// // 	#include <stdio.h>
// // 	#include <string.h>
// //   #include<string>
// //   #include<bits/stdc++.h>
// // 	#include <stdlib.h>
// //   using namespace std;
// // 	void yyerror(char *);
// // 	int yylex(void);
// // 	extern char *yytext;
// //   extern int num_lines;
// //   int scope=0;
// //   map<string,int>dimension;
// //   bool check=false;
// //   int t_count=0;
// //   int l_count=0;
// //   string and_label="";
// //   string if_label="";
// //   string else_label="";
// //   string exit_label="";
// //   string loop_top="";
// //   string for_loop_top="";
// //   int while_num=0;
// //   int for_num=0;
// //   int for_assign_num=0;
// //   int for_assignment_num=0;
// //   int init_t_count=0;
// //   int final_t_count=0;
// //   map<int,vector<string>>for_assign_statements;
// //   map<int,vector<string>>for_assignment_statements;
// //   map<int,pair<string,string>>start_end_while;
// //   map<int,pair<string,string>>start_end_for;
// //   vector<string>expression_statements;
// //   string generate_t_var()
// //   {
// //       return "t"+to_string(++t_count);
// //   }
// //     string generate_l_label()
// //   {
// //       return "L"+to_string(++l_count);
// //   }
// //   bool is_declared(string variable)
// //   {
// //       return (dimension.find(variable)!=dimension.end());
// //   }
// //   void update_t_var(vector<string>&code)
// //   {
// //     map<string,string>map_variables;
// //     vector<string>tokens;
// //     for(int i=0;i<code.size();i++)
// //     {
// //       tokens.clear();
// //       for(int j=0;j<code[i].size();j++)
// //       {
// //           string token="";
// //           if(code[i][j]=='t')
// //           {
// //               token="t";
// //               j++;
// //               while(j<code[i].size()&&code[i][j]<='9'&&code[i][j]>='0')
// //               {
// //               token.push_back(code[i][j]);
// //               j++;
// //               }
// //               if(token.size()!=1)
// //               {
// //                   if(map_variables.find(token)==map_variables.end())
// //                   {
// //                   map_variables[token]=generate_t_var();
// //                   }
// //                   tokens.push_back(map_variables[token]);
// //               }
// //               else
// //               {
// //               tokens.push_back(token);
// //               }
// //           }
// //           else
// //           {
// //             token.push_back(code[i][j]);
// //             tokens.push_back(token);
// //           }
// //       }
// //       code[i]="";
// //       for(auto token : tokens)
// //       code[i]+=token;
// //     }
// //   }
// //   map<int,map<string,int>>int_scope;
// //   map<int,map<string,string>>string_scope;
// // %}

// // %union {
// //     char* var_name;
// //     char* int_number;
// //     char* compare;
// //     char* and_label;
// //     int count;
// // };

// // %token EQ PRINT STRING IF ELSE FOR WHILE RETURN EXP INT CHAR MAIN AND OR
// // %token<var_name> VARIABLE
// // %token<int_number> INT_NUMBER
// // %token<var_name> CHARACTER
// // %token<compare> COMPARE
// // %type<var_name> int_expression
// // %type<var_name> string_expression
// // %type<var_name> E T F expression_terminals function_call one_condition expression
// // %type<var_name> condition and_condition initial_if initial_else outer_most_paired_conditional outer_most_else_statement else_statement
// // %type<and_label> unpaired_conditional paired_conditionals if_statement
// // %type<count> initial_while
// // %type<count> for_loop_initial
// // %type<count>for_assignment for_assign

// // %%

// // // to check: scope while declaring functions, undefined_variable, precedence of operators (especially *, **)
// // code : program;
// // program : declaration program
// //         | function_program;

// // declaration : INT VARIABLE ';'{
// //                int_scope[scope][$2]=0;
// //             }
// //             | CHAR VARIABLE '[' INT_NUMBER ']' ';'{
// //                 string_scope[scope][$2]="";
// //             };

// // function_program : function function_program;
// //                  | main_function;

// // // function
// // function : function_declaration '{' {scope++;} function_body '}' {int_scope[scope].clear();string_scope[scope].clear();scope--;};
// // function_declaration : INT VARIABLE '(' declaration_parameters ')';
// // declaration_parameters : multiple_parameters | ;
// // multiple_parameters : one_parameter | one_parameter ',' multiple_parameters;
// // one_parameter : INT VARIABLE  {int_scope[1][$2]=0;}
// //               | CHAR VARIABLE '[' {expression_statements.clear(); }size ']'{string_scope[1][$2]="";};
// // size : int_expression {
// //   for(auto code_lines:expression_statements)
// //   cout<<code_lines<<endl;
// //   expression_statements.clear();
// // }| ;

// // // main
// // main_function : INT MAIN '(' declaration_parameters ')' '{' function_body '}' ;

// // // function_body
// // function_body : declaration function_body
// //               | fun_lines;
// // fun_lines : fun_lines oneline | ;
// // oneline : assignment | call_function | print | return_line | conditionals | for_loop | while_loop | empty_line;

// // // assignment
// // //      -> considered expressions as string
// // assignment : assignment_initial ';';
// // assignment_initial: VARIABLE EQ {expression_statements.clear();} int_expression {
// //                 for(auto code_lines:expression_statements)
// //                 cout<<code_lines<<endl;
// //                 expression_statements.clear();
// //                 cout<<$1<<" = "<<$4<<endl;
// //            } | VARIABLE '[' {expression_statements.clear();} int_expression {
// //                for(auto code_lines:expression_statements)
// //                 cout<<code_lines<<endl;} ']' {expression_statements.clear();} EQ string_expression {
// //                 for(auto code_lines:expression_statements)
// //                 cout<<code_lines<<endl;
// //                 expression_statements.clear();
// //                 cout<<$1<<'['<<$4<<']'<<" = "<<$9<<endl;
// //                 };
// // // expressions -> int , string
// // int_expression : E{
// //                  if((string)$$=="t"+to_string(t_count))
// //                  $$=$1;
// //                  else
// //                  {
// //                     string temp_var = generate_t_var();
// //                     expression_statements.push_back(temp_var+" = "+(string)$1);
// //                     // cout<<temp_var<<" = "<<$1<<endl;
// //                     strcpy($$,(char*)(temp_var.c_str()));
// //                  }
// //                };
// // E : E '+' T {
// //       string temp_var = generate_t_var();
// //       expression_statements.push_back(temp_var+" = "+(string)$1+" + "+(string)$3);
// //       // cout<<temp_var<<" = "<<$1<<" + "<<$3<<endl;
// //       strcpy($$,(char*)(temp_var.c_str()));
// //   }
// //   | E '-' T {
// //       string temp_var = generate_t_var();
// //       expression_statements.push_back(temp_var+" = "+(string)$1+" - "+(string)$3);
// //       //cout<<temp_var<<" = "<<$1<<" - "<<$3<<endl;
// //       strcpy($$,(char*)(temp_var.c_str()));
// //   }
// //   | T {$$=$1;};
// // T : T '/' F {
// //       string temp_var = generate_t_var();
// //       expression_statements.push_back(temp_var+" = "+(string)$1+" / "+(string)$3);
// //       //cout<<temp_var<<" = "<<$1<<" / "<<$3<<endl;
// //       strcpy($$,(char*)(temp_var.c_str()));
// //   }
// //   | T '*' F {
// //       string temp_var = generate_t_var();
// //       expression_statements.push_back(temp_var+" = "+(string)$1+" * "+(string)$3);
// //       //cout<<temp_var<<" = "<<$1<<" * "<<$3<<endl;
// //       strcpy($$,(char*)(temp_var.c_str()));
// //   }
// //   | F {$$=$1;};
// // F : expression_terminals EXP F {
// //       string temp_var = generate_t_var();
// //       expression_statements.push_back(temp_var+" = "+(string)$1+" ** "+(string)$3);
// //       //cout<<temp_var<<" = "<<$1<<" ** "<<$3<<endl;
// //       strcpy($$,(char*)(temp_var.c_str()));
// //   }
// //   | expression_terminals {$$=$1;};
// // expression_terminals : '(' E ')' {
// //                         strcpy($$,$2);
// //                      }
// //                      | INT_NUMBER {
// //                         strcpy($$,$1);
// //                      }
// //                      | VARIABLE {
// //                         strcpy($$,$1);
// //                      }
// //                      | function_call {
// //                         strcpy($$,$1);
// //                      };

// // string_expression : CHARACTER | VARIABLE '[' INT_NUMBER ']';

// // // function_call
// // function_call : VARIABLE '(' ')'  | VARIABLE '(' function_parameters ')' ;
// // call_function : function_call ';';
// // function_parameters : int_expression
// //                     | STRING
// //                     | function_parameters ',' int_expression
// //                     | function_parameters ',' STRING;

// // // print
// // print: PRINT '(' STRING print_parameters ')' ';';
// // print_parameters : ',' function_parameters | ;

// // // return
// // return_line : RETURN {expression_statements.clear();} int_expression {
// //                 for(auto code_lines:expression_statements)
// //                 cout<<code_lines<<endl;
// //                 expression_statements.clear();
// //                 } ';';

// // // conditionals
// // conditionals : unpaired_conditional {cout<<$1<<":\n";}| outer_most_paired_conditional{cout<<$1<<":\n";};
// // unpaired_conditional : initial_if  '{' fun_lines '}' {strcpy($$,$1);}| initial_if  oneline{strcpy($$,$1);};
// // outer_most_paired_conditional : if_statement outer_most_else_statement{strcpy($$,$2);};
// // if_statement : initial_if '{' fun_lines '}' {strcpy($$,$1);else_label=$$;} | initial_if if_line {strcpy($$,$1);else_label=$$;};
// // if_line : paired_conditionals {cout<<$1<<":\n";}| assignment | print | call_function | for_loop_paired | while_loop_paired | return_line | empty_line;
// // paired_conditionals : if_statement else_statement{strcpy($$,$2);} ;
// // else_statement : initial_else '{' fun_lines '}' {strcpy($$,$1);} 
// //                | initial_else if_line {strcpy($$,$1);} ;
// // outer_most_else_statement : initial_else '{' fun_lines '}'{strcpy($$,$1);} 
// //                          | initial_else oneline {strcpy($$,$1);} ;
// // initial_if : IF {if_label="#";} '(' condition ')'{
// //              string else_label="";
// //              string exit_label="";
// //              if(strcmp($4,"#")==0)
// //              {
// //                 else_label=and_label;
// //                 cout<<"goto "<<else_label<<endl;
// //                 cout<<if_label<<":\n";
// //                 exit_label=else_label;
// //              }
// //              else
// //              {
// //                 else_label=generate_l_label();
// //                 cout<<"goto "<<else_label<<endl;
// //                 cout<<if_label<<":\n";
// //                 exit_label=else_label;
// //              }
// //              strcpy($$,(char*)else_label.c_str());
// //             //  cout<<"*****"<<$$<<endl;
// //            };

// // initial_else : ELSE {   
// //                string exit_label=generate_l_label();
// //                cout<<"goto "<<exit_label<<endl;
// //                cout<<else_label<<":\n";
// //                strcpy($$,(char*)exit_label.c_str());
// //              };
// // // condition
// // condition : condition_1 OR and_condition {
// //             else_label=$3;
// //             strcpy($$,"#");
// //            }
// //            | and_condition {
// //              else_label=$1;
// //              strcpy($$,"#");
// //            }
// //            | condition_1 OR one_condition{
// //              if(if_label=="#")
// //              if_label=generate_l_label();
// //              cout<<"if (" << $3 << ") goto "<< if_label<<endl;
// //              strcpy($$,$3);
// //            }
// //            | one_condition{
// //              if(if_label=="#")
// //              if_label=generate_l_label();
// //              cout<<"if (" << $1 << ") goto "<< if_label<<endl;
// //              strcpy($$,$1);
// //            };

// // condition_1 : condition_1 OR and_condition {
// //             cout<<$3<<":\n";
// //            }
// //            | and_condition {
// //             cout<<$1<<":\n";
// //            }
// //            | condition_1 OR one_condition{
// //             if(if_label=="#")
// //             if_label=generate_l_label();
// //             cout<<"if (" << $3 << ") goto "<< if_label<<endl;
// //            }
// //            | one_condition{
// //             if(if_label=="#")
// //             if_label=generate_l_label();
// //             cout<<"if (" << $1 << ") goto "<< if_label<<endl;
// //            };

// // and_condition : one_condition {
// //                 string new_label=generate_l_label();
// //                 cout<< "if (" << $1 << ")" << " goto " << new_label << endl;
// //                 and_label=generate_l_label();;
// //                 cout<<"goto "<<and_label<<endl;
// //                 cout<<new_label+":\n";
// //               } AND and_condition_1 {strcpy($$,(char*)and_label.c_str());};
// // and_condition_1 : one_condition{
// //                   string new_label=generate_l_label();
// //                   cout<< "if (" << $1 << ")" << " goto " << new_label << endl;
// //                   cout<<"goto "<<and_label<<endl;
// //                   cout<<new_label+":\n";
// //                 } AND and_condition_1 
// //                 | one_condition{
// //                     if(if_label=="#")
// //                     if_label=generate_l_label();
// //                     cout<< "if (" << $1 << ")" << " goto " << if_label << endl;
// //                     //cout<<and_label+":\n";
// //                 };
// // one_condition :  int_expression {
// //                 for(auto code_lines:expression_statements)
// //                 cout<<code_lines<<endl;
// //               } COMPARE {expression_statements.clear();} int_expression {
// //                        for(auto code_lines:expression_statements)
// //                        cout<<code_lines<<endl;
// //                        string temp_var=generate_t_var();
// //                        cout<<temp_var<<" = "<<$1<<" "<<$3<<" "<<$5<<endl;
// //                        expression_statements.clear();
// //                        strcpy($$,(char*)temp_var.c_str());
// //               }
// //               | string_expression{
// //                        for(auto code_lines:expression_statements)
// //                        cout<<code_lines<<endl;
// //                        expression_statements.clear();
// //               }
// //                COMPARE {expression_statements.clear();}string_expression {
// //                        for(auto code_lines:expression_statements)
// //                        cout<<code_lines<<endl;
// //                        string temp_var=generate_t_var();
// //                        cout<<temp_var<<" = "<<$1<<" "<<$3<<" "<<$5<<endl;
// //                        strcpy($$,(char*)temp_var.c_str());
// //                        expression_statements.clear();
// //               }
// //               | expression {
// //                 for(auto code_lines:expression_statements)
// //                 cout<<code_lines<<endl;
// //                 expression_statements.clear();
// //                 strcpy($$,$1);
// //               }
// //               | '!' '(' one_condition ')'{
// //                        string temp_var=generate_t_var();
// //                        cout<< temp_var << " = not " << $3 << endl;
// //                        strcpy($$,(char*)temp_var.c_str());
// //               };
// // expression : int_expression {strcpy($$,$1);} | string_expression {strcpy($$,$1);} ;
// // // for_loop
// // for_loop :  for_loop_initial ';' for_assign ')' '{' fun_lines '}' {
// //               update_t_var(for_assign_statements[$3]);
// //               for(auto code_lines : for_assign_statements[$3])
// //               cout<<code_lines<<endl;
// //               cout<<"goto "<<start_end_for[$1].first<<endl;
// //               cout<<start_end_for[$1].second<<":\n";
// //          }| for_loop_initial ';' for_assign ')' oneline{
// //               update_t_var(for_assign_statements[$3]);
// //               for(auto code_lines : for_assign_statements[$3])
// //               cout<<code_lines<<endl;
// //               cout<<"goto "<<start_end_for[$1].first<<endl;
// //               cout<<start_end_for[$1].second<<":\n";
// //          };
// // for_loop_paired : for_loop_initial ';' for_assign ')' '{' fun_lines '}' {
// //               update_t_var(for_assign_statements[$3]);
// //               for(auto code_lines : for_assign_statements[$3])
// //               cout<<code_lines<<endl;
// //               cout<<"goto "<<start_end_for[$1].first<<endl;
// //               cout<<start_end_for[$1].second<<":\n";
// //          }| for_loop_initial ';' for_assign ')' if_line{
// //               update_t_var(for_assign_statements[$3]);
// //               for(auto code_lines : for_assign_statements[$3])
// //               cout<<code_lines<<endl;
// //               cout<<"goto "<<start_end_for[$1].first<<endl;
// //               cout<<start_end_for[$1].second<<":\n";
// //          };
// // for_initial : assignment_initial | ;
// // for_assign : for_assignment {
// //   $$=for_assign_num++;
// //   for_assign_statements[$$]=for_assignment_statements[$1];
// //   t_count=init_t_count;
// // }| {$$=for_assign_num++;};
// // for_assignment : VARIABLE EQ {expression_statements.clear();}int_expression  {
// //                 $$=for_assignment_num++;
// //                 for_assignment_statements[$$]=expression_statements;
// //                 for_assignment_statements[$$].push_back((string)$1 + " = " + (string)$4);
// //                 expression_statements.clear();
// //                 //cout<<$1<<" = "<<$4<<endl;
// //            }
// //            | VARIABLE '[' {expression_statements.clear();} int_expression ']' EQ string_expression {
// //                 $$=for_assignment_num++;
// //                 for_assignment_statements[$$]=expression_statements;
// //                 for_assignment_statements[$$].push_back((string)$1 + "[" + (string)$4 + "]" + " = " + (string)$7);
// //                 expression_statements.clear();
// //                 //cout<<$1<<'['<<$3<<']'<<" = "<<$3<<endl;
// //            };
// // for_loop_initial : FOR '(' for_initial {
// //                        for_loop_top=generate_l_label();
// //                        cout<<for_loop_top<<":\n";if_label="#";} ';' condition {
// //                         $$=for_num++;
// //                         if(strcmp($6,"#")==0)
// //                         {
// //                           cout<<"goto "<<and_label<<endl;
// //                           start_end_for[$$]={for_loop_top,and_label};
// //                         }
// //                         else
// //                         {
// //                           string new_label=generate_l_label();
// //                           cout<<"goto "<<new_label<<endl;
// //                           start_end_for[$$]={for_loop_top,new_label};
// //                         }
// //                         cout<<if_label<<":\n";
// //                         init_t_count=t_count;
// //                        };
// // // while_loop
// // while_loop : initial_while '{' fun_lines '}' {
// //                           cout<<"goto "<<start_end_while[$1].first<<endl;
// //                           cout<<start_end_while[$1].second<<":\n";
// //                           start_end_while.erase($1);
// //                     }| initial_while oneline{
// //                           cout<<"goto "<<start_end_while[$1].first<<endl;
// //                           cout<<start_end_while[$1].second<<":\n";
// //                           start_end_while.erase($1);
// //                     };
// // while_loop_paired : initial_while '{' fun_lines '}' {
// //                           cout<<"goto "<<start_end_while[$1].first<<endl;
// //                           cout<<start_end_while[$1].second<<":\n";
// //                           start_end_while.erase($1);
// //                     }
// //                     | initial_while if_line{
// //                           cout<<"goto "<<start_end_while[$1].first<<endl;
// //                           cout<<start_end_while[$1].second<<":\n";
// //                           start_end_while.erase($1);
// //                     };
// // initial_while : WHILE {loop_top=generate_l_label();
// //                 if_label="#";
// //                 cout << loop_top <<":\n";
// //                 } '(' condition ')' {
// //                         $$=while_num++;
// //                         if(strcmp($4,"#")==0)
// //                         {
// //                         cout<<"goto "<<and_label<<endl;
// //                         start_end_while[$$]={loop_top,and_label};
// //                         }
// //                         else
// //                         { 
// //                         string new_label=generate_l_label();
// //                         cout<<"goto "<<new_label<<endl;
// //                         start_end_while[$$]={loop_top,new_label};
// //                         }
// //                         cout<<if_label<<":\n";
                        
// //                 } ;
// // // empty_line
// // empty_line : ';';

// // %%

// // void yyerror(char *s) {
// //     fprintf(stderr, "%s %d",s,num_lines+1);
// //     exit(1);
// // }

// // int main(void) {
// //     yyparse();
// // }
// %{
// 	#include <stdio.h>
// 	#include <string.h>
//   #include<string>
//   #include<bits/stdc++.h>
// 	#include <stdlib.h>
//   using namespace std;
// 	void yyerror(char *);
// 	int yylex(void);
// 	extern char *yytext;
//   extern int num_lines;
//   int scope=0;
//   map<string,int>dimension;
//   bool check=false;
//   int t_count=0;
//   int l_count=0;
//   string and_label="";
//   string if_label="";
//   string else_label="";
//   string exit_label="";
//   string loop_top="";
//   string for_loop_top="";
//   int while_num=0;
//   int for_num=0;
//   int for_assign_num=0;
//   int for_assignment_num=0;
//   int init_t_count=0;
//   int final_t_count=0;
//   int param_count=0;
//   int func_para_count=0;
//   map<int,vector<string>>parameters;
//   map<int,vector<string>>for_assign_statements;
//   map<int,vector<string>>for_assignment_statements;
//   map<int,pair<string,string>>start_end_while;
//   map<int,pair<string,string>>start_end_for;
//   map<int,map<string,int>>int_scope;
//   map<int,map<string,string>>string_scope;
//   vector<string>expression_statements;
//   string generate_t_var()
//   {
//       return "t"+to_string(++t_count);
//   }
//     string generate_l_label()
//   {
//       return "L"+to_string(++l_count);
//   }
//   string generate_param_var()
//   {
//     return "param"+to_string(++param_count);
//   }
//   void reset_param_count()
//   {
//     param_count=0;
//   }
//   bool is_declared(string variable)
//   {
//       return (dimension.find(variable)!=dimension.end());
//   }
//   void update_t_var(vector<string>&code)
//   {
//     map<string,string>map_variables;
//     vector<string>tokens;
//     for(int i=0;i<code.size();i++)
//     {
//       tokens.clear();
//       for(int j=0;j<code[i].size();j++)
//       {
//           string token="";
//           if(code[i][j]=='t')
//           {
//               token="t";
//               j++;
//               while(j<code[i].size()&&code[i][j]<='9'&&code[i][j]>='0')
//               {
//               token.push_back(code[i][j]);
//               j++;
//               }
//               if(token.size()!=1)
//               {
//                   if(map_variables.find(token)==map_variables.end())
//                   {
//                   map_variables[token]=generate_t_var();
//                   }
//                   tokens.push_back(map_variables[token]);
//               }
//               else
//               {
//               tokens.push_back(token);
//               }
//           }
//           else
//           {
//             token.push_back(code[i][j]);
//             tokens.push_back(token);
//           }
//       }
//       code[i]="";
//       for(auto token : tokens)
//       code[i]+=token;
//     }
//   }
// %}

// %union {
//     char* var_name;
//     char* int_number;
//     char* compare;
//     char* and_label;
//     int count;
//     char* string;
// };

// %token EQ IF ELSE FOR WHILE RETURN EXP INT CHAR MAIN AND OR
// %token<var_name> VARIABLE
// %token<int_number> INT_NUMBER
// %token<var_name> CHARACTER
// %token<compare> COMPARE
// %token<string>STRING
// %type<var_name> int_expression
// %type<var_name> string_expression
// %type<var_name> E T F expression_terminals function_call one_condition expression
// %type<var_name> condition and_condition initial_if initial_else outer_most_paired_conditional outer_most_else_statement else_statement
// %type<and_label> unpaired_conditional paired_conditionals if_statement
// %type<count> initial_while
// %type<count> for_loop_initial
// %type<count>for_assignment for_assign function_parameters

// %%

// // to check: scope while declaring functions, undefined_variable, precedence of operators (especially *, **)
// code : program;
// program : global_declaration program
//         | function_program;

// global_declaration : INT VARIABLE ';'{
//                cout<<"global "<<$2<<endl;
//                int_scope[scope][$2]=0;
//             }
//             | CHAR VARIABLE '[' INT_NUMBER ']' ';'{
//                 cout<<"global "<<$2<<endl; 
//                 string_scope[scope][$2]="";
//             }
//             | INT VARIABLE EQ {expression_statements.clear();} int_expression ';'{
//                 cout<<"global "<<$2<<endl; 
//                 for(auto code_lines:expression_statements)
//                 cout<<code_lines<<endl;
//                 expression_statements.clear();
//                 cout<<$2<<" = "<<$5<<endl;
//            } ;

// declaration : INT VARIABLE ';'{
//                int_scope[scope][$2]=0;
//             }
//             | CHAR VARIABLE '[' INT_NUMBER ']' ';'{
//                 string_scope[scope][$2]="";
//             }
//             | INT assignment ;
            

// function_program : function function_program;
//                  | main_function;

// // function
// function : function_declaration '{' {scope++;} function_body '}' {int_scope[scope].clear();string_scope[scope].clear();scope--;reset_param_count();};
// function_declaration : INT VARIABLE {cout<<$2<<":\n";} '(' declaration_parameters ')';
// declaration_parameters : multiple_parameters | ;
// multiple_parameters : one_parameter | one_parameter ',' multiple_parameters;
// one_parameter : INT VARIABLE  {
//                 int_scope[1][$2]=0;
//                 cout<<$2<<" = "<<generate_param_var()<<endl;
//               }
//               | CHAR VARIABLE '[' {expression_statements.clear(); }size ']'{
//                 string_scope[1][$2]="";
//                 cout<<$2<<" = "<<generate_param_var()<<endl;
//               };
// size : int_expression {
//   for(auto code_lines:expression_statements)
//   cout<<code_lines<<endl;
//   expression_statements.clear();
// }| ;

// // main
// main_function : INT MAIN {cout<<"main"<<":\n";} '(' declaration_parameters ')' '{' function_body '}' ;

// // function_body
// function_body : declaration function_body
//               | fun_lines;
// fun_lines : fun_lines oneline | ;
// oneline : assignment | call_function | return_line | conditionals | for_loop | while_loop | empty_line;

// // assignment
// //      -> considered expressions as string
// assignment : assignment_initial ';';
// assignment_initial: VARIABLE EQ {expression_statements.clear();} int_expression {
//                 for(auto code_lines:expression_statements)
//                 cout<<code_lines<<endl;
//                 expression_statements.clear();
//                 cout<<$1<<" = "<<$4<<endl;
//            } | VARIABLE '[' {expression_statements.clear();} int_expression {
//                for(auto code_lines:expression_statements)
//                 cout<<code_lines<<endl;} ']' {expression_statements.clear();} EQ string_expression {
//                 for(auto code_lines:expression_statements)
//                 cout<<code_lines<<endl;
//                 expression_statements.clear();
//                 cout<<$1<<'['<<$4<<']'<<" = "<<$9<<endl;
//                 };
// // expressions -> int , string
// int_expression : E{
//                  if((string)$$=="t"+to_string(t_count))
//                  $$=$1;
//                  else
//                  {
//                     string temp_var = generate_t_var();
//                     expression_statements.push_back(temp_var+" = "+(string)$1);
//                     strcpy($$,(char*)(temp_var.c_str()));
//                  }
//                };
// E : E '+' T {
//       string temp_var = generate_t_var();
//       expression_statements.push_back(temp_var+" = "+(string)$1+" + "+(string)$3);
//       strcpy($$,(char*)(temp_var.c_str()));
//   }
//   | E '-' T {
//       string temp_var = generate_t_var();
//       expression_statements.push_back(temp_var+" = "+(string)$1+" - "+(string)$3);
//       strcpy($$,(char*)(temp_var.c_str()));
//   }
//   | T {$$=$1;};
// T : T '/' F {
//       string temp_var = generate_t_var();
//       expression_statements.push_back(temp_var+" = "+(string)$1+" / "+(string)$3);
//       strcpy($$,(char*)(temp_var.c_str()));
//   }
//   | T '*' F {
//       string temp_var = generate_t_var();
//       expression_statements.push_back(temp_var+" = "+(string)$1+" * "+(string)$3);
//       strcpy($$,(char*)(temp_var.c_str()));
//   }
//   | F {$$=$1;};
// F : expression_terminals EXP F {
//       string temp_var = generate_t_var();
//       expression_statements.push_back(temp_var+" = "+(string)$1+" ** "+(string)$3);
//       strcpy($$,(char*)(temp_var.c_str()));
//   }
//   | expression_terminals {$$=$1;};
// expression_terminals : '(' E ')' {
//                         strcpy($$,$2);
//                      }
//                      | INT_NUMBER {
//                         strcpy($$,$1);
//                      }
//                      | VARIABLE {
//                         strcpy($$,$1);
//                      }
//                      | function_call {
//                         string temp_var=generate_t_var();
//                         strcpy($$,(char*)temp_var.c_str());
//                         expression_statements.push_back(temp_var+" = retval");
//                      };

// string_expression : CHARACTER | VARIABLE '[' INT_NUMBER ']';

// // function_call
// function_call : VARIABLE '(' ')' {
//                 cout<<"call "<<$1<<endl;
//               } | VARIABLE '(' function_parameters ')' {
//                   reverse(parameters[$3].begin(),parameters[$3].end());
//                   for(auto parameter : parameters[$3])
//                   {
//                     cout<<generate_param_var()<<" = "<<parameter<<endl;
//                   }
//                   parameters.erase($3);
//                   reset_param_count();
//                   cout<<"call "<<$1<<endl;
//               };
// call_function :   function_call ';';
// function_parameters : int_expression {
//                       $$=func_para_count++;
//                       for(auto code_lines : expression_statements)
//                       cout<<code_lines<<endl;
//                       expression_statements.clear();
//                       parameters[$$].push_back($1);
//                     }
//                     | STRING {
//                       $$=func_para_count++;
//                       expression_statements.clear();
//                       string temp_var=generate_t_var();
//                       cout<<temp_var<<" = "<<$1<<endl;
//                       parameters[$$].push_back(temp_var);
//                     }
//                     | int_expression {
//                       for(auto code_lines : expression_statements)
//                       cout<<code_lines<<endl;
//                       expression_statements.clear();
//                     }',' function_parameters {
//                       $$=func_para_count++;
//                       parameters[$$]=parameters[$4];
//                       parameters.erase($4);
//                       parameters[$$].push_back($1);
//                     }
//                     | STRING {
//                       string temp_var=generate_t_var();
//                       cout<<temp_var<<" = "<<$1<<endl;
//                       strcpy($1,(char*)temp_var.c_str());
//                     }',' function_parameters {
//                       $$=func_para_count++;
//                       expression_statements.clear();
//                       parameters[$$]=parameters[$4];
//                       parameters.erase($4);
//                       parameters[$$].push_back($1);
//                     };

// // print
// // print: PRINT '(' STRING print_parameters ')' ';';
// // print_parameters : ',' function_parameters | ;

// // return
// return_line : RETURN {expression_statements.clear();} int_expression {
//                 for(auto code_lines:expression_statements)
//                 cout<<code_lines<<endl;
//                 cout<<"retval = "<<$3<<endl;
//                 cout<<"return\n";
//                 expression_statements.clear();
//                 } ';';

// // conditionals
// conditionals : unpaired_conditional {cout<<$1<<":\n";}| outer_most_paired_conditional{cout<<$1<<":\n";};
// unpaired_conditional : initial_if  '{' fun_lines '}' {strcpy($$,$1);}| initial_if  oneline{strcpy($$,$1);};
// outer_most_paired_conditional : if_statement outer_most_else_statement{strcpy($$,$2);};
// if_statement : initial_if '{' fun_lines '}' {strcpy($$,$1);else_label=$$;} | initial_if if_line {strcpy($$,$1);else_label=$$;};
// if_line : paired_conditionals {cout<<$1<<":\n";}| assignment | call_function | for_loop_paired | while_loop_paired | return_line | empty_line;
// paired_conditionals : if_statement else_statement{strcpy($$,$2);} ;
// else_statement : initial_else '{' fun_lines '}' {strcpy($$,$1);} 
//                | initial_else if_line {strcpy($$,$1);} ;
// outer_most_else_statement : initial_else '{' fun_lines '}'{strcpy($$,$1);} 
//                          | initial_else oneline {strcpy($$,$1);} ;
// initial_if : IF {if_label="#";} '(' condition ')'{
//              string else_label="";
//              string exit_label="";
//              if(strcmp($4,"#")==0)
//              {
//                 else_label=and_label;
//                 cout<<"goto "<<else_label<<endl;
//                 cout<<if_label<<":\n";
//                 exit_label=else_label;
//              }
//              else
//              {
//                 else_label=generate_l_label();
//                 cout<<"goto "<<else_label<<endl;
//                 cout<<if_label<<":\n";
//                 exit_label=else_label;
//              }
//              strcpy($$,(char*)else_label.c_str());
//            };

// initial_else : ELSE {   
//                string exit_label=generate_l_label();
//                cout<<"goto "<<exit_label<<endl;
//                cout<<else_label<<":\n";
//                strcpy($$,(char*)exit_label.c_str());
//              };
// // condition
// condition : condition_1 OR and_condition {
//             else_label=$3;
//             strcpy($$,"#");
//            }
//            | and_condition {
//              else_label=$1;
//              strcpy($$,"#");
//            }
//            | condition_1 OR one_condition{
//              if(if_label=="#")
//              if_label=generate_l_label();
//              cout<<"if (" << $3 << ") goto "<< if_label<<endl;
//              strcpy($$,$3);
//            }
//            | one_condition{
//              if(if_label=="#")
//              if_label=generate_l_label();
//              cout<<"if (" << $1 << ") goto "<< if_label<<endl;
//              strcpy($$,$1);
//            };

// condition_1 : condition_1 OR and_condition {
//             cout<<$3<<":\n";
//            }
//            | and_condition {
//             cout<<$1<<":\n";
//            }
//            | condition_1 OR one_condition{
//             if(if_label=="#")
//             if_label=generate_l_label();
//             cout<<"if (" << $3 << ") goto "<< if_label<<endl;
//            }
//            | one_condition{
//             if(if_label=="#")
//             if_label=generate_l_label();
//             cout<<"if (" << $1 << ") goto "<< if_label<<endl;
//            };

// and_condition : one_condition {
//                 string new_label=generate_l_label();
//                 cout<< "if (" << $1 << ")" << " goto " << new_label << endl;
//                 and_label=generate_l_label();;
//                 cout<<"goto "<<and_label<<endl;
//                 cout<<new_label+":\n";
//               } AND and_condition_1 {strcpy($$,(char*)and_label.c_str());};
// and_condition_1 : one_condition{
//                   string new_label=generate_l_label();
//                   cout<< "if (" << $1 << ")" << " goto " << new_label << endl;
//                   cout<<"goto "<<and_label<<endl;
//                   cout<<new_label+":\n";
//                 } AND and_condition_1 
//                 | one_condition{
//                     if(if_label=="#")
//                     if_label=generate_l_label();
//                     cout<< "if (" << $1 << ")" << " goto " << if_label << endl;
//                 };
// one_condition :  int_expression {
//                 for(auto code_lines:expression_statements)
//                 cout<<code_lines<<endl;
//               } COMPARE {expression_statements.clear();} int_expression {
//                        for(auto code_lines:expression_statements)
//                        cout<<code_lines<<endl;
//                        string temp_var=generate_t_var();
//                        cout<<temp_var<<" = "<<$1<<" "<<$3<<" "<<$5<<endl;
//                        expression_statements.clear();
//                        strcpy($$,(char*)temp_var.c_str());
//               }
//               | string_expression{
//                        for(auto code_lines:expression_statements)
//                        cout<<code_lines<<endl;
//                        expression_statements.clear();
//               }
//                COMPARE {expression_statements.clear();}string_expression {
//                        for(auto code_lines:expression_statements)
//                        cout<<code_lines<<endl;
//                        string temp_var=generate_t_var();
//                        cout<<temp_var<<" = "<<$1<<" "<<$3<<" "<<$5<<endl;
//                        strcpy($$,(char*)temp_var.c_str());
//                        expression_statements.clear();
//               }
//               | expression {
//                 for(auto code_lines:expression_statements)
//                 cout<<code_lines<<endl;
//                 expression_statements.clear();
//                 strcpy($$,$1);
//               }
//               | '!' '(' one_condition ')'{
//                        string temp_var=generate_t_var();
//                        cout<< temp_var << " = not " << $3 << endl;
//                        strcpy($$,(char*)temp_var.c_str());
//               };
// expression : int_expression {strcpy($$,$1);} | string_expression {strcpy($$,$1);} ;
// // for_loop
// for_loop :  for_loop_initial ';' for_assign ')' '{' fun_lines '}' {
//               update_t_var(for_assign_statements[$3]);
//               for(auto code_lines : for_assign_statements[$3])
//               cout<<code_lines<<endl;
//               cout<<"goto "<<start_end_for[$1].first<<endl;
//               cout<<start_end_for[$1].second<<":\n";
//          }| for_loop_initial ';' for_assign ')' oneline{
//               update_t_var(for_assign_statements[$3]);
//               for(auto code_lines : for_assign_statements[$3])
//               cout<<code_lines<<endl;
//               cout<<"goto "<<start_end_for[$1].first<<endl;
//               cout<<start_end_for[$1].second<<":\n";
//          };
// for_loop_paired : for_loop_initial ';' for_assign ')' '{' fun_lines '}' {
//               update_t_var(for_assign_statements[$3]);
//               for(auto code_lines : for_assign_statements[$3])
//               cout<<code_lines<<endl;
//               cout<<"goto "<<start_end_for[$1].first<<endl;
//               cout<<start_end_for[$1].second<<":\n";
//          }| for_loop_initial ';' for_assign ')' if_line{
//               update_t_var(for_assign_statements[$3]);
//               for(auto code_lines : for_assign_statements[$3])
//               cout<<code_lines<<endl;
//               cout<<"goto "<<start_end_for[$1].first<<endl;
//               cout<<start_end_for[$1].second<<":\n";
//          };
// for_initial : assignment_initial | ;
// for_assign : for_assignment {
//   $$=for_assign_num++;
//   for_assign_statements[$$]=for_assignment_statements[$1];
//   t_count=init_t_count;
// }| {$$=for_assign_num++;};
// for_assignment : VARIABLE EQ {expression_statements.clear();}int_expression  {
//                 $$=for_assignment_num++;
//                 for_assignment_statements[$$]=expression_statements;
//                 for_assignment_statements[$$].push_back((string)$1 + " = " + (string)$4);
//                 expression_statements.clear();
//            }
//            | VARIABLE '[' {expression_statements.clear();} int_expression ']' EQ string_expression {
//                 $$=for_assignment_num++;
//                 for_assignment_statements[$$]=expression_statements;
//                 for_assignment_statements[$$].push_back((string)$1 + "[" + (string)$4 + "]" + " = " + (string)$7);
//                 expression_statements.clear();
//            };
// for_loop_initial : FOR '(' for_initial {
//                        for_loop_top=generate_l_label();
//                        cout<<for_loop_top<<":\n";if_label="#";} ';' condition {
//                         $$=for_num++;
//                         if(strcmp($6,"#")==0)
//                         {
//                           cout<<"goto "<<and_label<<endl;
//                           start_end_for[$$]={for_loop_top,and_label};
//                         }
//                         else
//                         {
//                           string new_label=generate_l_label();
//                           cout<<"goto "<<new_label<<endl;
//                           start_end_for[$$]={for_loop_top,new_label};
//                         }
//                         cout<<if_label<<":\n";
//                         init_t_count=t_count;
//                        };
// // while_loop
// while_loop : initial_while '{' fun_lines '}' {
//                           cout<<"goto "<<start_end_while[$1].first<<endl;
//                           cout<<start_end_while[$1].second<<":\n";
//                           start_end_while.erase($1);
//                     }| initial_while oneline{
//                           cout<<"goto "<<start_end_while[$1].first<<endl;
//                           cout<<start_end_while[$1].second<<":\n";
//                           start_end_while.erase($1);
//                     };
// while_loop_paired : initial_while '{' fun_lines '}' {
//                           cout<<"goto "<<start_end_while[$1].first<<endl;
//                           cout<<start_end_while[$1].second<<":\n";
//                           start_end_while.erase($1);
//                     }
//                     | initial_while if_line{
//                           cout<<"goto "<<start_end_while[$1].first<<endl;
//                           cout<<start_end_while[$1].second<<":\n";
//                           start_end_while.erase($1);
//                     };
// initial_while : WHILE {loop_top=generate_l_label();
//                 if_label="#";
//                 cout << loop_top <<":\n";
//                 } '(' condition ')' {
//                         $$=while_num++;
//                         if(strcmp($4,"#")==0)
//                         {
//                         cout<<"goto "<<and_label<<endl;
//                         start_end_while[$$]={loop_top,and_label};
//                         }
//                         else
//                         { 
//                         string new_label=generate_l_label();
//                         cout<<"goto "<<new_label<<endl;
//                         start_end_while[$$]={loop_top,new_label};
//                         }
//                         cout<<if_label<<":\n";
                        
//                 } ;
// // empty_line
// empty_line : ';';

// %%

// void yyerror(char *s) {
//     fprintf(stderr, "%s %d",s,num_lines+1);
//     exit(1);
// }

// int main(void) {
//     yyparse();
// }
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
  map<string,int>dimension;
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
  map<int,vector<string>>parameters;
  map<int,vector<string>>for_assign_statements;
  map<int,vector<string>>for_assignment_statements;
  map<int,pair<string,string>>start_end_while;
  map<int,pair<string,string>>start_end_for;
  map<int,map<string,int>>int_scope;
  map<int,map<string,string>>string_scope;
  vector<string>expression_statements;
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
  bool is_declared(string variable)
  {
      return (dimension.find(variable)!=dimension.end());
  }
  void update_t_var(vector<string>&code)
  {
    map<string,string>map_variables;
    vector<string>tokens;
    for(int i=0;i<code.size();i++)
    {
      tokens.clear();
      for(int j=0;j<code[i].size();j++)
      {
          string token="";
          if(code[i][j]=='t')
          {
              token="t";
              j++;
              while(j<code[i].size()&&code[i][j]<='9'&&code[i][j]>='0')
              {
              token.push_back(code[i][j]);
              j++;
              }
              if(token.size()!=1)
              {
                  if(map_variables.find(token)==map_variables.end())
                  {
                  map_variables[token]=generate_t_var();
                  }
                  tokens.push_back(map_variables[token]);
              }
              else
              {
              tokens.push_back(token);
              }
          }
          else
          {
            token.push_back(code[i][j]);
            tokens.push_back(token);
          }
      }
      code[i]="";
      for(auto token : tokens)
      code[i]+=token;
    }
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

%token EQ IF ELSE FOR WHILE RETURN EXP INT CHAR MAIN AND OR
%token<var_name> VARIABLE
%token<int_number> INT_NUMBER
%token<var_name> CHARACTER
%token<compare> COMPARE
%token<string>STRING
%type<var_name> int_expression
%type<var_name> string_expression
%type<var_name> E T F expression_terminals function_call one_condition expression
%type<var_name> condition and_condition initial_if initial_else outer_most_paired_conditional outer_most_else_statement else_statement
%type<and_label> unpaired_conditional paired_conditionals if_statement
%type<count> initial_while
%type<count> for_loop_initial
%type<count>for_assignment for_assign function_parameters

%%

// to check: scope while declaring functions, undefined_variable, precedence of operators (especially *, **)
code : program;
program : global_declaration program
        | function_program;

global_declaration : INT VARIABLE ';'{
               cout<<"global "<<$2<<endl;
               int_scope[scope][$2]=0;
            }
            | CHAR VARIABLE '[' INT_NUMBER ']' ';'{
                cout<<"global "<<$2<<endl; 
                string_scope[scope][$2]="";
            }
            | INT VARIABLE EQ {expression_statements.clear();} int_expression ';'{
                cout<<"global "<<$2<<endl; 
                for(auto code_lines:expression_statements)
                cout<<code_lines<<endl;
                expression_statements.clear();
                cout<<$2<<" = "<<$5<<endl;
           } ;

declaration : INT VARIABLE ';'{
               int_scope[scope][$2]=0;
            }
            | CHAR VARIABLE '[' INT_NUMBER ']' ';'{
                string_scope[scope][$2]="";
            }
            | INT assignment ;
            

function_program : function function_program;
                 | main_function;

// function
function : function_declaration '{' {scope++;} function_body '}' {int_scope[scope].clear();string_scope[scope].clear();scope--;reset_param_count();};
function_declaration : INT VARIABLE {cout<<$2<<":\n";} '(' declaration_parameters ')';
declaration_parameters : multiple_parameters | ;
multiple_parameters : one_parameter | one_parameter ',' multiple_parameters;
one_parameter : INT VARIABLE  {
                int_scope[1][$2]=0;
                cout<<$2<<" = "<<generate_param_var()<<endl;
              }
              | CHAR VARIABLE '[' {expression_statements.clear(); }size ']'{
                string_scope[1][$2]="";
                cout<<$2<<" = "<<generate_param_var()<<endl;
              };
size : int_expression {
  for(auto code_lines:expression_statements)
  cout<<code_lines<<endl;
  expression_statements.clear();
}| ;

// main
main_function : INT MAIN {cout<<"main"<<":\n";} '(' declaration_parameters ')' '{' function_body '}' ;

// function_body
function_body : declaration function_body
              | fun_lines;
fun_lines : fun_lines oneline | ;
oneline : assignment | call_function | return_line | conditionals | for_loop | while_loop | empty_line;

// assignment
//      -> considered expressions as string
assignment : assignment_initial ';';
assignment_initial: VARIABLE EQ {expression_statements.clear();} int_expression {
                for(auto code_lines:expression_statements)
                cout<<code_lines<<endl;
                expression_statements.clear();
                cout<<$1<<" = "<<$4<<endl;
           } | VARIABLE '[' {expression_statements.clear();} int_expression {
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
                    strcpy($$,(char*)(temp_var.c_str()));
                 }
               };
E : E '+' T {
      string temp_var = generate_t_var();
      expression_statements.push_back(temp_var+" = "+(string)$1+" + "+(string)$3);
      strcpy($$,(char*)(temp_var.c_str()));
  }
  | E '-' T {
      string temp_var = generate_t_var();
      expression_statements.push_back(temp_var+" = "+(string)$1+" - "+(string)$3);
      strcpy($$,(char*)(temp_var.c_str()));
  }
  | T {$$=$1;};
T : T '/' F {
      string temp_var = generate_t_var();
      expression_statements.push_back(temp_var+" = "+(string)$1+" / "+(string)$3);
      strcpy($$,(char*)(temp_var.c_str()));
  }
  | T '*' F {
      string temp_var = generate_t_var();
      expression_statements.push_back(temp_var+" = "+(string)$1+" * "+(string)$3);
      strcpy($$,(char*)(temp_var.c_str()));
  }
  | F {$$=$1;};
F : expression_terminals EXP F {
      string temp_var = generate_t_var();
      expression_statements.push_back(temp_var+" = "+(string)$1+" ** "+(string)$3);
      strcpy($$,(char*)(temp_var.c_str()));
  }
  | expression_terminals {$$=$1;};
expression_terminals : '(' E ')' {
                        strcpy($$,$2);
                     }
                     | INT_NUMBER {
                        strcpy($$,$1);
                     }
                     | VARIABLE {
                        strcpy($$,$1);
                     }
                     | function_call {
                        string temp_var=generate_t_var();
                        strcpy($$,(char*)temp_var.c_str());
                        expression_statements.push_back(temp_var+" = retval");
                     };

string_expression : CHARACTER | VARIABLE '[' INT_NUMBER ']';

// function_call
function_call : VARIABLE '(' ')' {
                cout<<"call "<<$1<<endl;
              } | VARIABLE '(' function_parameters ')' {
                  reverse(parameters[$3].begin(),parameters[$3].end());
                  for(auto parameter : parameters[$3])
                  {
                    cout<<generate_param_var()<<" = "<<parameter<<endl;
                  }
                  parameters.erase($3);
                  reset_param_count();
                  cout<<"call "<<$1<<endl;
              };
call_function :   function_call ';';
function_parameters : int_expression {
                      $$=func_para_count++;
                      for(auto code_lines : expression_statements)
                      cout<<code_lines<<endl;
                      expression_statements.clear();
                      parameters[$$].push_back($1);
                    }
                    | STRING {
                      $$=func_para_count++;
                      expression_statements.clear();
                      string temp_var=generate_t_var();
                      cout<<temp_var<<" = "<<$1<<endl;
                      parameters[$$].push_back(temp_var);
                    }
                    | int_expression {
                      for(auto code_lines : expression_statements)
                      cout<<code_lines<<endl;
                      expression_statements.clear();
                    }',' function_parameters {
                      $$=func_para_count++;
                      parameters[$$]=parameters[$4];
                      parameters.erase($4);
                      parameters[$$].push_back($1);
                    }
                    | STRING {
                      string temp_var=generate_t_var();
                      cout<<temp_var<<" = "<<$1<<endl;
                      strcpy($1,(char*)temp_var.c_str());
                    }',' function_parameters {
                      $$=func_para_count++;
                      expression_statements.clear();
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
conditionals : unpaired_conditional {cout<<$1<<":\n";}| outer_most_paired_conditional{cout<<$1<<":\n";};
unpaired_conditional : initial_if  '{' fun_lines '}' {strcpy($$,$1);}| initial_if  oneline{strcpy($$,$1);};
outer_most_paired_conditional : if_statement outer_most_else_statement{strcpy($$,$2);};
if_statement : initial_if '{' fun_lines '}' {strcpy($$,$1);else_label=$$;} | initial_if if_line {strcpy($$,$1);else_label=$$;};
if_line : paired_conditionals {cout<<$1<<":\n";}| assignment | call_function | for_loop_paired | while_loop_paired | return_line | empty_line;
paired_conditionals : if_statement else_statement{strcpy($$,$2);} ;
else_statement : initial_else '{' fun_lines '}' {strcpy($$,$1);} 
               | initial_else if_line {strcpy($$,$1);} ;
outer_most_else_statement : initial_else '{' fun_lines '}'{strcpy($$,$1);} 
                         | initial_else oneline {strcpy($$,$1);} ;
initial_if : IF {if_label="#";} '(' condition ')'{
             string else_label="";
             string exit_label="";
             if(strcmp($4,"#")==0)
             {
                else_label=and_label;
                cout<<"goto "<<else_label<<endl;
                cout<<if_label<<":\n";
                exit_label=else_label;
             }
             else
             {
                else_label=generate_l_label();
                cout<<"goto "<<else_label<<endl;
                cout<<if_label<<":\n";
                exit_label=else_label;
             }
             strcpy($$,(char*)else_label.c_str());
           };

initial_else : ELSE {   
               string exit_label=generate_l_label();
               cout<<"goto "<<exit_label<<endl;
               cout<<else_label<<":\n";
               strcpy($$,(char*)exit_label.c_str());
             };
// condition
condition : condition_1 OR and_condition {
            else_label=$3;
            strcpy($$,"#");
           }
           | and_condition {
             else_label=$1;
             strcpy($$,"#");
           }
           | condition_1 OR one_condition{
             if(if_label=="#")
             if_label=generate_l_label();
             cout<<"if (" << $3 << ") goto "<< if_label<<endl;
             strcpy($$,$3);
           }
           | one_condition{
             if(if_label=="#")
             if_label=generate_l_label();
             cout<<"if (" << $1 << ") goto "<< if_label<<endl;
             strcpy($$,$1);
           };

condition_1 : condition_1 OR and_condition {
            cout<<$3<<":\n";
           }
           | and_condition {
            cout<<$1<<":\n";
           }
           | condition_1 OR one_condition{
            if(if_label=="#")
            if_label=generate_l_label();
            cout<<"if (" << $3 << ") goto "<< if_label<<endl;
           }
           | one_condition{
            if(if_label=="#")
            if_label=generate_l_label();
            cout<<"if (" << $1 << ") goto "<< if_label<<endl;
           };

and_condition : one_condition {
                string new_label=generate_l_label();
                cout<< "if (" << $1 << ")" << " goto " << new_label << endl;
                and_label=generate_l_label();;
                cout<<"goto "<<and_label<<endl;
                cout<<new_label+":\n";
              } AND and_condition_1 {strcpy($$,(char*)and_label.c_str());};
and_condition_1 : one_condition{
                  string new_label=generate_l_label();
                  cout<< "if (" << $1 << ")" << " goto " << new_label << endl;
                  cout<<"goto "<<and_label<<endl;
                  cout<<new_label+":\n";
                } AND and_condition_1 
                | one_condition{
                    if(if_label=="#")
                    if_label=generate_l_label();
                    cout<< "if (" << $1 << ")" << " goto " << if_label << endl;
                };
one_condition :  int_expression {
                for(auto code_lines:expression_statements)
                cout<<code_lines<<endl;
              } COMPARE {expression_statements.clear();} int_expression {
                       for(auto code_lines:expression_statements)
                       cout<<code_lines<<endl;
                       string temp_var=generate_t_var();
                       cout<<temp_var<<" = "<<$1<<" "<<$3<<" "<<$5<<endl;
                       expression_statements.clear();
                       strcpy($$,(char*)temp_var.c_str());
              }
              | string_expression{
                       for(auto code_lines:expression_statements)
                       cout<<code_lines<<endl;
                       expression_statements.clear();
              }
               COMPARE {expression_statements.clear();}string_expression {
                       for(auto code_lines:expression_statements)
                       cout<<code_lines<<endl;
                       string temp_var=generate_t_var();
                       cout<<temp_var<<" = "<<$1<<" "<<$3<<" "<<$5<<endl;
                       strcpy($$,(char*)temp_var.c_str());
                       expression_statements.clear();
              }
              | expression {
                for(auto code_lines:expression_statements)
                cout<<code_lines<<endl;
                expression_statements.clear();
                strcpy($$,$1);
              }
              | '!' '(' one_condition ')'{
                       string temp_var=generate_t_var();
                       cout<< temp_var << " = not " << $3 << endl;
                       strcpy($$,(char*)temp_var.c_str());
              };
expression : int_expression {strcpy($$,$1);} | string_expression {strcpy($$,$1);} ;
// for_loop
for_loop :  for_loop_initial ';' for_assign ')' '{' fun_lines '}' {
              update_t_var(for_assign_statements[$3]);
              for(auto code_lines : for_assign_statements[$3])
              cout<<code_lines<<endl;
              cout<<"goto "<<start_end_for[$1].first<<endl;
              cout<<start_end_for[$1].second<<":\n";
         }| for_loop_initial ';' for_assign ')' oneline{
              update_t_var(for_assign_statements[$3]);
              for(auto code_lines : for_assign_statements[$3])
              cout<<code_lines<<endl;
              cout<<"goto "<<start_end_for[$1].first<<endl;
              cout<<start_end_for[$1].second<<":\n";
         };
for_loop_paired : for_loop_initial ';' for_assign ')' '{' fun_lines '}' {
              update_t_var(for_assign_statements[$3]);
              for(auto code_lines : for_assign_statements[$3])
              cout<<code_lines<<endl;
              cout<<"goto "<<start_end_for[$1].first<<endl;
              cout<<start_end_for[$1].second<<":\n";
         }| for_loop_initial ';' for_assign ')' if_line{
              update_t_var(for_assign_statements[$3]);
              for(auto code_lines : for_assign_statements[$3])
              cout<<code_lines<<endl;
              cout<<"goto "<<start_end_for[$1].first<<endl;
              cout<<start_end_for[$1].second<<":\n";
         };
for_initial : assignment_initial | ;
for_assign : for_assignment {
  $$=for_assign_num++;
  for_assign_statements[$$]=for_assignment_statements[$1];
  t_count=init_t_count;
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
                        if(strcmp($6,"#")==0)
                        {
                          cout<<"goto "<<and_label<<endl;
                          start_end_for[$$]={for_loop_top,and_label};
                        }
                        else
                        {
                          string new_label=generate_l_label();
                          cout<<"goto "<<new_label<<endl;
                          start_end_for[$$]={for_loop_top,new_label};
                        }
                        cout<<if_label<<":\n";
                        init_t_count=t_count;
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
                if_label="#";
                cout << loop_top <<":\n";
                } '(' condition ')' {
                        $$=while_num++;
                        if(strcmp($4,"#")==0)
                        {
                        cout<<"goto "<<and_label<<endl;
                        start_end_while[$$]={loop_top,and_label};
                        }
                        else
                        { 
                        string new_label=generate_l_label();
                        cout<<"goto "<<new_label<<endl;
                        start_end_while[$$]={loop_top,new_label};
                        }
                        cout<<if_label<<":\n";
                        
                } ;
// empty_line
empty_line : ';';

%%

void yyerror(char *s) {
    fprintf(stderr, "%s %d",s,num_lines+1);
    exit(1);
}

int main(void) {
    yyparse();
}