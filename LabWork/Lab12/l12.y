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
  int node=1;
  map<string,int>node_number;
  map<int,vector<int>>adj;
  map<int,vector<int>>children;
  map<string,int>value;
  int num=0;
  bool evaluate=true;
  map<int,bool>changed;
  map<int,bool>value_boolean;
  set<int>call_recursive_functions;
  void print_mapping()
  {
    for(auto node : node_number)
    {
      cout<<node.first<<" : "<<node.second<<endl;
    }
  }
  void print_graph()
  {
    for(auto node : adj)
    {
      cout<<node.first<<": ";
      for(auto children : node.second)
      {
        cout<<children<<" ";
      }
      cout<<endl;
    }
  }
  void dfs(int src,vector<bool>&visited)
  {
    for(auto child : adj[src])
    {
      if(!visited[child])
      {
        visited[child]=true;
        dfs(child,visited);
      }
    }
  }
  bool is_reachable(int src,int dest)
  {
    vector<bool>visited(node,false);
    visited[src]=true;
    dfs(src,visited);
    return visited[dest];
  }
  bool is_self_recursive(int src)
  {
    for(auto child : adj[src])
    {
      if(child==src)
      {
        return true;
      }
    }
    return false;
  }
  bool is_eventually_recursive(int src)
  {
    if(is_self_recursive(src))
    return false;
    vector<bool>visited(node,false);
    dfs(src,visited);
    return visited[src];
  }
  bool are_co_recursive(int node1,int node2)
  {
    bool one_calls_two=false;
    for(auto child : adj[node1])
    {
      one_calls_two|=(child==node2);
    }
    bool two_calls_one=false;
    for(auto child : adj[node2])
    {
      two_calls_one|=(child==node1);
    }
    return (one_calls_two&&two_calls_one);
  }
  void call_recursive_function()
  {
    for(auto nodes : adj)
    {
      if(is_eventually_recursive(nodes.first)||is_self_recursive(nodes.first))
      call_recursive_functions.insert(nodes.first);
    }
  }
  int depth(int src)
  {
     queue<pair<int,int>>q;
     vector<bool>visited(node,false);
     vector<int>depths(node,-1);
     if(call_recursive_functions.count(src)==1)
     return -1;
     q.push({src,0});
     depths[src]=0;
     visited[src]=true;
     while(!q.empty())
     {
        pair<int,int>temp=q.front();
        q.pop();
        int u=temp.first;
        int dep=temp.second;
        for(auto child : adj[u])
        {
          if(!visited[child])
          {
            if(call_recursive_functions.count(child)==1)
            return -1;
            visited[child]=true;
            q.push({child,dep+1});
            depths[child]=dep+1;
          }
        }
     }
     return *max_element(depths.begin(),depths.end());
  }
%}

%union {
    char* compare; 
    char* int_number;
    char* var_name;
    int count=0;
};

%token EQ INT MAIN IF ELSE RETURN VOID AND OR DERMARCATOR DEAD REACHABLE SELF RECURSIVE EVENTUALLY
%token CO  DEPTH
%token<var_name> VARIABLE
%token<int_number>INT_NUMBER 
%token<compare> COMPARE
%type<count> FunctionCallStatement Expression BooleanExpression FunctionBody MainBody Statements IfStatement function
%type<count> BooleanPrimaryExpression BinaryOperation PrimaryExpression Statement IfthenElseStatement IfthenStatement initial_if


%%
Program : FunctionDefinition Program | Main DERMARCATOR Queries;
FunctionDefinition : VOID VARIABLE {if(node_number[$2]==0){node_number[$2]=node;node++;}}'(' ')' '{' FunctionBody '}' {
  adj[node_number[$2]]=children[$7];
  value.clear();
  };
IntDeclaration : INT VARIABLE ';';
FunctionBody : IntDeclaration FunctionBody {$$=num++;children[$$]=children[$2];}| Statements return_line {
  $$=num++;
  children[$$]=children[$1];
} ;
Statements : Statement Statements {
$$=num++;
children[$$]=children[$1];
children[$$].insert(children[$$].end(),children[$2].begin(),children[$2].end());
}
| {$$=num++;};
return_line : RETURN ';';
Main : INT MAIN {if(node_number["main"]==0){node_number["main"]=node++;}} '(' ')' '{' MainBody '}' 
{
  adj[node_number["main"]]=children[$7];
  // print_mapping();print_graph();
  value.clear();call_recursive_function();
};
MainBody : IntDeclaration MainBody {$$=num++;children[$$]=children[$2];}| Statements main_return {
  $$=num++;
  children[$$]=children[$1];
};
// do we need to check that 0 is returned ?
main_return : RETURN INT_NUMBER ';';
Statement : AssignmentStatement {$$=num++;}
          | IfStatement {$$=num++;children[$$]=children[$1];}
          | FunctionCallStatement {$$=num++;children[$$]=children[$1];};
AssignmentStatement : VARIABLE EQ Expression ';'{if(evaluate){value[$1]=$3;}};
IfStatement : IfthenElseStatement {$$=num++;children[$$]=children[$1];}
            | IfthenStatement {$$=num++;children[$$]=children[$1];};
initial_if : IF '(' BooleanExpression {if(evaluate){changed[$3]=true;evaluate=value_boolean[$3];}}')'{$$=$3;};
IfthenStatement : initial_if '{' Statements '}' { 
  $$=num++;
  if(changed[$1])
  evaluate=true;
  if(value_boolean[$1]==1)
  {
    children[$$]=children[$3];
  }
};
IfthenElseStatement : initial_if '{' Statements '}' ELSE {if(changed[$1]){evaluate=!(value_boolean[$1]);}}'{' Statements '}' {
  $$=num++;
  if(changed[$1])
  evaluate=true;
  if(value_boolean[$1]==1)
  {
    children[$$]=children[$3];
  }
  else
  {
    children[$$]=children[$8];
  }
};
FunctionCallStatement : VARIABLE '(' ')' ';' {
  $$=num++;
  if(node_number[$1]==0)
  {
    node_number[$1]=node++;
  }
  children[$$].push_back(node_number[$1]);
};
BooleanExpression : BooleanPrimaryExpression {$$=num++;value_boolean[$$]=$1;}
                  | BooleanPrimaryExpression OR BooleanPrimaryExpression {$$=num++;value_boolean[$$]=($1|($3));}
                  | BooleanPrimaryExpression AND BooleanPrimaryExpression {$$=num++;value_boolean[$$]=($1&($3));};
BooleanPrimaryExpression : Expression COMPARE Expression {
  string relational_operator=$2;
  if(relational_operator=="==")
  {
    $$=($1 == $3);
  }
  else if(relational_operator=="<")
  {
    $$=($1 < $3);
  }
  else if(relational_operator==">")
  {
    $$=($1 > $3);
  }
} | '(' BooleanExpression ')' {
  $$=value_boolean[$2];
}; 
Expression : BinaryOperation {$$ = $1;}
           | PrimaryExpression {$$ = $1;};
BinaryOperation : PrimaryExpression '+' PrimaryExpression {$$ = $1 + $3;}
                | PrimaryExpression '-' PrimaryExpression {$$ = $1 - $3;};
PrimaryExpression : '(' Expression ')' {$$ = $2;}
                  | VARIABLE {$$ = value[$1];}
                  | INT_NUMBER {$$ = atoi($1);};

Queries : SingleQuery Queries | SingleQuery;
SingleQuery : DEAD function {
  if(!is_reachable(node_number["main"],$2))
  cout<<"Yes\n";
  else
  cout<<"No\n";
} | REACHABLE function ',' function {
  if(is_reachable($2,$4))
  cout<<"Yes\n";
  else
  cout<<"No\n";
} | SELF '-' RECURSIVE function {
  if(is_self_recursive($4))
  cout<<"Yes\n";
  else
  cout<<"No\n";
} | EVENTUALLY '-' RECURSIVE function {
  if(is_eventually_recursive($4))
  cout<<"Yes\n";
  else
  cout<<"No\n";
} | CO '-' RECURSIVE function ',' function {
  if(are_co_recursive($4,$6))
  cout<<"Yes\n";
  else
  cout<<"No\n";
} | DEPTH function {
  cout<<depth($2)<<endl;
};
function : MAIN {$$=node_number["main"];}| VARIABLE {$$=node_number[$1];} ;
%%

void yyerror(char *s) {
    fprintf(stderr, "%s\n", s);
    exit(1);
}

int main(void) {
    yyparse();
    return 0;
}