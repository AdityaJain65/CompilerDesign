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
  map<string,vector<string>>productions;
  int count1=0;
  int list_count=0;
  map<int,vector<string>>mp_lists;
  map<int,vector<string>>mp;
  vector<string>ordered_nt;
  void print_productions()
  {
    for(auto x: productions)
    {
      cout<<x.first<<" -> ";
      for(int i=0;i<x.second.size();i++)
      {
        cout<<x.second[i];
        if(i!=x.second.size()-1)
        cout<<" | ";
      }
      cout<<";\n";
    }
  }
  vector<string> replace(vector<string>vec,string p)
  {
    vector<string>temp1;
    for(auto x: vec)
    {
      string temp="";
      temp.push_back(x[0]);
      if(temp==p)
      {
        for(auto y:productions[p])
        {
          temp1.push_back(y+x.substr(1));
        }
      }
      else
      temp1.push_back(x);
    }
    return temp1;
  }
%}

%union {
    char* variable;
    int number;
};

%token ARROW EOP
%token<variable> NONTERMINAL
%token<variable> TERMINAL
%type<number>ALT;
%type<number>ALTLIST;

%%

 G : P G 
   | P;

 P : NONTERMINAL ARROW ALTLIST EOP{
  vector<string>temp;
  for(auto x: ordered_nt)
  {
    mp_lists[$3]=replace(mp_lists[$3],x);
  }
  for(auto x:mp_lists[$3])
  {
    string temp1="";
    temp1.push_back(x[0]);
    if(temp1!=(string)$1)
    {
      productions[$1].push_back(x);
    }
    else
    {
      temp.push_back(x.substr(1));
    }
  }
  if(temp.size()!=0)
  {
    for(auto &x:productions[$1])
    {
       x=x+(string)$1+"\'";
    }
     if(productions[$1].size()==0)
    productions[$1].push_back((string)$1+"\'");
    for(auto x:temp)
    {
      productions[(string)$1+"\'"].push_back(x+(string)$1+"\'");
    }
    productions[(string)$1+"\'"].push_back("eps");
  }
  ordered_nt.push_back($1);
 };

 ALTLIST: ALT { 
                 $$=list_count++;
                 mp_lists[$$].insert(mp_lists[$$].end(),mp[$1].begin(),mp[$1].end());
        }
        | ALT '|' ALTLIST{
                 $$=list_count++;
                 mp_lists[$$].insert(mp_lists[$$].end(),mp[$1].begin(),mp[$1].end());
                 mp_lists[$$].insert(mp_lists[$$].end(),mp_lists[$3].begin(),mp_lists[$3].end());
        };

 ALT : ALT TERMINAL {
          $$=count1;
          count1=count1+1;
          vector<string>vec1=mp[$1];
          for (auto x: vec1)
          {
            mp[$$].push_back(x+(string)$2);
          }
     }
     | ALT NONTERMINAL {
          $$=count1++;
          vector<string>vec1=mp[$1];
          for (auto x: vec1)
          {
            mp[$$].push_back(x+(string)$2);
          }
     }
     | TERMINAL{
         $$=count1++;
         mp[$$].push_back($1);
     } 
     | NONTERMINAL{
        $$=count1++;
        mp[$$].push_back($1);
     };

%%

void yyerror(char *s) {
    cerr<<s<<endl;
    exit(1);
}

int main(void) {
    yyparse();
    print_productions();
    return 0;
}