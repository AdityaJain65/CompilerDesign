%{
	#include<stdio.h>
	#include<string.h>
  #include<string>
  #include<bits/stdc++.h>
  #include<fstream>
  #include<stdlib.h>
  using namespace std;
  void yyerror(char *);
  int yylex(void);
  extern char *yytext;
  extern int num_lines;
  extern FILE* yyin;
  map<int,set<string>>live_in;
  map<int,set<string>>live_out;
  map<int,set<string>>use;
  map<int,string>def;
  map<string,int>label_line;
  map<int,string>unconditional_jmp_label;
  map<int,string>conditional_jmp_label;
  void take_union(set<string>&s1,set<string>s2)
  {
    for(auto var : s2)
    {
      s1.insert(var);
    }
  }
  bool is_unconditional_jmp(int line)
  {
    return (unconditional_jmp_label.find(line)!=unconditional_jmp_label.end());
  }
  bool is_conditional_jmp(int line)
  {
    return (conditional_jmp_label.find(line)!=conditional_jmp_label.end());
  }
  bool is_assignment(int line)
  {
    return (def.find(line)!=def.end());
  }
  void process()
  {
    while(1)
    {
     bool stop=true;
     for(int i=num_lines-1;i>=0;i--)
     {
       int prev_in_size=live_in[i].size();
       int prev_out_size=live_out[i].size();
       if(is_unconditional_jmp(i))
       {
         live_in[i]=live_in[label_line[unconditional_jmp_label[i]]];
         live_out[i]=live_in[i];
       }
       else if(is_conditional_jmp(i))
       {
         live_out[i]=live_in[label_line[conditional_jmp_label[i]]];
         take_union(live_out[i],live_in[i+1]);
         live_in[i]=live_out[i];
         take_union(live_in[i],use[i]);
       }
       else if(is_assignment(i))
       {
          live_out[i]=live_in[i+1];
          live_in[i]=live_out[i];
          live_in[i].erase(def[i]);
          take_union(live_in[i],use[i]);
       }
       else
       {
        live_out[i]=live_in[i+1];
        live_in[i]=live_out[i];
        take_union(live_in[i],use[i]);
       }
       int current_in_size=live_in[i].size();
       int current_out_size=live_out[i].size();
       if(current_in_size!=prev_in_size||current_out_size!=prev_out_size)
       {
        stop=false;
       }
     }
     if(stop)
     break;
    }
  }
  void answer_queries(char *file_name)
  {
    string input_directory=file_name;
    string output_file="";
    for(int i=input_directory.size()-1;i>=0;i--)
    {
      if(input_directory[i]=='/')
      break;
      else
      output_file.push_back(input_directory[i]);
    }
    reverse(output_file.begin(),output_file.end());
    ifstream ifile;
    ofstream ofile;
    ifile.open(file_name);
    ofile.open(output_file);
    int line_num;
    while(ifile>>line_num)
    {
       bool empty=true;
       for(auto live_var : live_out[line_num-1])
       {
        if(live_var!=*(live_out[line_num-1].rbegin()))
        ofile<<live_var<<" ";
        else
        ofile<<live_var;
        empty=false;
       }
       if(empty)
       ofile<<" ";
       ofile<<endl;
    }
    ifile.close(); 
    ofile.close();
  }
%}

%union {
    char* var_name;
};

%token IF GOTO COMPARE INT_NUMBER READ PRINT EQ
%token<var_name> VARIABLE

%%
Program : TACLine Program | ;

TACLine : AssignmentStatement {num_lines++;}
        | UnaryAsssignmentStatement {num_lines++;}
        | ConditionalJump {num_lines++;}
        | UnconditionalJump {num_lines++;}
        | LabelDefiniton {num_lines++;}
        | IOStatement {num_lines++;};

AssignmentStatement : VARIABLE EQ Expression {def[num_lines]=$1;};

Expression : VARIABLE operator VARIABLE {use[num_lines].insert($1);use[num_lines].insert($3);}
           | VARIABLE operator INT_NUMBER {use[num_lines].insert($1);}
           | INT_NUMBER operator VARIABLE {use[num_lines].insert($3);}
           | INT_NUMBER operator INT_NUMBER
           | VARIABLE {use[num_lines].insert($1);}
           | INT_NUMBER;

operator : '+' | '-' | '*' | '/';

UnaryAsssignmentStatement : VARIABLE EQ unary_operator VARIABLE {use[num_lines].insert($4);def[num_lines]=$1;};

unary_operator : '-' | '!';

ConditionalJump : IF VARIABLE COMPARE VARIABLE GOTO VARIABLE{
  use[num_lines].insert($2);use[num_lines].insert($4);
  conditional_jmp_label[num_lines]=$6;
  };

UnconditionalJump : GOTO VARIABLE {unconditional_jmp_label[num_lines]=$2;};

LabelDefiniton : VARIABLE ':' {label_line[$1]=num_lines;};

IOStatement : PRINT VARIABLE {use[num_lines].insert($2);};

%%

void yyerror(char *s) {
    cerr<<s<<num_lines<<endl;
    exit(1);
}

int main(int argc, char* argv[]) {
    num_lines=0;
    yyin=fopen(argv[1],"r");
    yyparse();
    fclose(yyin);
    process();
    answer_queries(argv[2]);
}