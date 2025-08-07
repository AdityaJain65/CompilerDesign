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
  map<string,vector<vector<string>>>productions;
  int list_count;
  int alt_count;
  map<string,set<string>>first_pos;
  map<string,set<string>>follow_pos;
  map<int,vector<vector<string>>>mp_lists;
  map<int,vector<string>>mp_alt;
  vector<string>order;
  map<string,bool>nullable;
  map<pair<string,string>,set<string>>table;

void take_union(set<string>&s1,set<string>s2)
{
  for(auto x:s2)
  s1.insert(x);
}
bool is_non_terminal(string non_terminal)
{
      return (productions.find(non_terminal)!=productions.end());
}
void compute_nullable()
{
  nullable["eps"]=true;
  reverse(order.begin(),order.end());
  while(1)
  {
  bool changed=false;
  for(auto non_terminal : order)
  {
    vector<vector<string>>prod=productions[non_terminal];
    bool is_nullable=true;
    for(auto alternative : prod)
    {
      for(auto x: alternative)
        is_nullable&=nullable[x];
    }
    if(is_nullable&&!nullable[non_terminal])
    {
      nullable[non_terminal]=true;
      changed=true;
      break;
    }
  }
  if(!changed)
  break;
  }
}
void compute_first_pos()
{
  while(1)
  {
  bool changed=false;
  for(auto non_terminal : order)
  {
    int initial_size=first_pos[non_terminal].size();
    if(nullable[non_terminal])
    first_pos[non_terminal].insert("eps");
    vector<vector<string>>prod=productions[non_terminal];
    for(auto alternative : prod)
    {
        for(auto x: alternative)
        {
          if(is_non_terminal(x))
          take_union(first_pos[non_terminal],first_pos[x]);
          else
          first_pos[non_terminal].insert(x);
          if(!nullable[x])
          break;
        }
    }
    int final_size=first_pos[non_terminal].size();
    changed=(initial_size!=final_size);
  }
  if(!changed)
  break;
  }
}

void compute_follow_pos()
{
  follow_pos[order[order.size()-1]].insert("$");
  while(1)
  {
  bool changed=false;
  for(auto non_terminal : order)
  {
    vector<vector<string>>prod=productions[non_terminal];
    for(auto alternative : prod)
    {
        bool null=true;
        for(int i=alternative.size()-1;i>=0;i--)
        { 
           int initial_size=follow_pos[alternative[i]].size();
           if(is_non_terminal(alternative[i]))
           {
             if(null)
             {
              take_union(follow_pos[alternative[i]],follow_pos[non_terminal]);
              null=null&nullable[alternative[i]];
             }
             else
             { 
               string next=alternative[i+1];
               if(!is_non_terminal(next))
               {
                follow_pos[alternative[i]].insert(next);
               }
               else
               {
                if(nullable[non_terminal])
                {
                  take_union(follow_pos[alternative[i]],follow_pos[next]);
                }
                take_union(follow_pos[alternative[i]],first_pos[next]);
               }
             }
           }
           else
           null=false;
           int final_size=first_pos[alternative[i]].size();
           changed=(initial_size!=final_size);
        }
    }
  }
  if(!changed)
  break;
  }
}
set<string> first(vector<string>rule)
{
  //  cout<<rule.size()<<endl;
   set<string>s;
   bool null=true;
   for(auto x:rule)
   {
      // cout<<"**"<<x<<endl;
      if(is_non_terminal(x))
      take_union(s,first_pos[x]);
      else
      s.insert(x);
      // cout<<s.size()<<endl;
      if(!nullable[x])
      {
        null=false;
        break;
      }
   }
   if(!null)
   s.erase("eps");
  //  cout<<1<<"*"<<s.size()<<endl;
   return s;
}
string generate_rule(string non_terminal,vector<string>alts)
{
   string production="";
   production += non_terminal;
   production += "->";
   for(int i=0;i<alts.size();i++)
   {
      production+=alts[i];
   }
  //  cout<<production<<endl;
   return production;
}
void compute_table()
{ 
     for(auto non_terminal:order)
     {
      // cout<<non_terminal<<endl;
        for(auto alternative : productions[non_terminal])
        {
          set<string>first_position=first(alternative);
          for(auto x:first_position)
          {
            // cout<<x<<endl;
            if(!is_non_terminal(x))
            table[{non_terminal,x}].insert(generate_rule(non_terminal,alternative));
          }
          if(first_position.count("eps"))
          {
            for(auto x:follow_pos[non_terminal])
            {
              if(!is_non_terminal(x))
              {
                 table[{non_terminal,x}].insert(generate_rule(non_terminal,alternative));
              }
            }
            if(follow_pos[non_terminal].count("$"))
            {
                table[{non_terminal,"$"}].insert(generate_rule(non_terminal,alternative));
            }
          }
        }
     }
}
%}

%union {
    char* variable;
    int number;
};

%token ARROW EOP EPS GRAMMAR FIRST FOLLOW QUERY PROD
%token<variable> NONTERMINAL
%token<variable> TERMINAL
%type<number>ALT
%type<number>ALTLIST

%%
 program : GRAMMAR G;
 G : P G 
   | P {
     compute_nullable();
    compute_first_pos();
    compute_follow_pos();
    compute_table();
    for(auto x: order)
    follow_pos[x].erase("eps");
   } query;

 P : NONTERMINAL ARROW ALTLIST EOP{
  productions[$1].insert(productions[$1].end(),mp_lists[$3].begin(),mp_lists[$3].end());
  order.push_back($1);
 };

 ALTLIST: ALT {
          $$=list_count++;
          mp_lists[$$].push_back(mp_alt[$1]);
        }
        | ALT '|' ALTLIST{
          $$=list_count++;
          mp_lists[$$].push_back(mp_alt[$1]);
          mp_lists[$$].insert(mp_lists[$$].end(),mp_lists[$3].begin(),mp_lists[$3].end());
          mp_lists.erase($3);
        };

 ALT : ALT TERMINAL {
            $$=alt_count++;
            mp_alt[$$].insert(mp_alt[$$].end(),mp_alt[$1].begin(),mp_alt[$1].end());
            mp_alt[$$].push_back($2);\
            mp_alt[$1].clear();
     }
     | ALT NONTERMINAL {
            $$=alt_count++;
            mp_alt[$$].insert(mp_alt[$$].end(),mp_alt[$1].begin(),mp_alt[$1].end());
            mp_alt[$$].push_back($2);
            mp_alt[$1].clear();
     }
     | TERMINAL{
            $$=alt_count++;
            mp_alt[$$].push_back($1);
     }
     | NONTERMINAL{
            $$=alt_count++;
            mp_alt[$$].push_back($1);
     }
     | EPS{
            $$=alt_count++;
            mp_alt[$$].push_back("eps");
     };

query : QUERY query1 | ;
query1 : FIRST NONTERMINAL {
           cout<<"{";
           for(auto x: first_pos[$2])
           if(x!=(*first_pos[$2].rbegin()))
           cout<<x<<",";
           else
           cout<<x<<"}"<<endl;
       } query1 | FOLLOW NONTERMINAL {
           cout<<"{";
           for(auto x: follow_pos[$2])
           if(x!=*follow_pos[$2].rbegin())
           cout<<x<<",";
           else
           cout<<x<<"}"<<endl;
       } query1 | PROD NONTERMINAL TERMINAL
       {
             if(table[{$2,$3}].size()==0)
             cout<<"."<<endl;
             for(auto x:table[{$2,$3}])
             cout<<x<<endl;
       } query1 | ; 

%%

void yyerror(char *s) {
    cerr<<s<<endl;
    exit(1);
}

int main(void) {
    yyparse();
    return 0;
}