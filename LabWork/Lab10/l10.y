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
  int num=0;
  map<int,map<string,int>>use_count;
  map<string,int>add_count(map<string,int>map1,map<string,int>map2,int multiple1,int multiple2)
  {
    map<string,int>temp;
    for(auto count : map1)
    {
      temp[count.first]+=(multiple1*count.second);
    }
    for(auto count : map2)
    {
      temp[count.first]+=(multiple2*count.second);
    }
    return temp;
  }
  map<string,int>max_count(map<string,int>map1,map<string,int>map2)
  {
    map<string,int>temp=map1;
    for(auto count : map2)
    {
      temp[count.first]=max(temp[count.first],count.second);
    }
    return temp;
  }
  void print_frequent_K(map<string,int>var_freq,int K)
  {
    vector<pair<int,string>>vec;
    for(auto count : var_freq)
    {
      vec.push_back({count.second,count.first});
    }
    sort(vec.begin(),vec.end(),greater());
    set<string>final_output;
    for(int i=0;i<K;i++)
    {
      if(i==vec.size())
      break;
      final_output.insert(vec[i].second);
    }
    for(auto variable : final_output)
    cout<<variable<<" ";
    cout<<endl;
  }
%}

%union {
    char* variable;
    int count;
};

%token<count> INT IF ELSE PRINT WHILE
%token<variable> VAR
%type<count> lines1 line lines cond expr ifs ifelses whiles

%%
P : lines1 INT{
  print_frequent_K(use_count[$1],$2);
};
lines1 : line {
  $$=num++;
  use_count[$$]=use_count[$1];
}| line lines1{
  $$=num++;
  use_count[$$]=add_count(use_count[$1],use_count[$2],1,1);
};
lines : {$$=num++;} | line lines{
  $$=num++;
  use_count[$$]=add_count(use_count[$1],use_count[$2],1,1);
};
line : VAR '=' expr {
  $$=num++;
  use_count[$$]=use_count[$3];
  use_count[$$][$1]+=1;
}| PRINT VAR {
  $$=num++;
  use_count[$$][$2]+=1;
}| ifs | ifelses | whiles;
expr : expr '+' expr{
  $$=num++;
  use_count[$$]=add_count(use_count[$1],use_count[$3],1,1);
}| expr '-' expr {
  $$=num++;
  use_count[$$]=add_count(use_count[$1],use_count[$3],1,1);
}| INT {
  $$=num++;
}| VAR {
  $$=num++;
  use_count[$$][$1]+=1;
};
ifs : IF '(' cond ')' '{' lines '}' {
  $$=num++;
  use_count[$$]=add_count(use_count[$3],use_count[$6],1,1);
};
ifelses : IF '(' cond ')' '{' lines '}' ELSE '{' lines '}'{
   $$=num++;
   use_count[$$]=max_count(use_count[$6],use_count[$10]);
   use_count[$$]=add_count(use_count[$$],use_count[$3],1,1);
};
whiles : WHILE '(' cond ')' '{' lines '}'{
  $$=num++;
  use_count[$$]=add_count(use_count[$3],use_count[$6],11,10);
};
cond : VAR '<' VAR {
   $$=num++;
   use_count[$$][$1]+=1;
   use_count[$$][$3]+=1;
}| INT '<' VAR {
   $$=num++;
   use_count[$$][$3]+=1;
}| VAR '<' INT {
   $$=num++;
   use_count[$$][$1]+=1;
}| INT '<' INT{
   $$=num++;
};
%%

void yyerror(char *s) {
    cerr<<s<<endl;
    exit(1);
}

int main(void) {
    yyparse();
    return 0;
}