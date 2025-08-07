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
  int node_count=0;
  set<int>states_a;
  set<int>states_b;
  map<int,set<int>>first_pos;
  map<int,set<int>>last_pos;
  map<int,set<int>>follow_pos;
  map<int,bool>nullable;
  queue<set<int>>unmarked_states;
  map<set<int>,int>mapped_state;
  int state_count=0;
  int root;
  map<int,bool>final_states;
  map<pair<int,int>,set<char>>transition_pair;
  void make_dfs(int root)
  {  
    //  cout<<"states_a:\n";
    //  for(auto x:states_a)
    //  cout<<x<<" ";
    //  cout<<endl<<endl;
    //  cout<<"states_b:\n";
    //  for(auto x:states_b)
    //  cout<<x<<" ";
    //  cout<<endl<<endl;
    //  cout<<"first_pos:\n";
    //  for(auto s: first_pos)
    //  {
    //   cout<<s.first<<endl;
    //   for(auto x:s.second)
    //   cout<<x<<" ";
    //   cout<<endl<<endl;
    //  }
    //  cout<<endl;
    //  cout<<"last_pos:\n";
    //  for(auto s: last_pos)
    //  {
    //   cout<<s.first<<endl;
    //   for(auto x:s.second)
    //   cout<<x<<" ";
    //   cout<<endl<<endl;
    //  }
    //  cout<<endl;
    //  cout<<"follow_pos:\n";
    //  for(auto s: follow_pos)
    //  {
    //   cout<<s.first<<endl;
    //   for(auto x:s.second)
    //   cout<<x<<" ";
    //   cout<<endl<<endl;
    //  }
    //  cout<<endl;
     unmarked_states.push(first_pos[root]);
     mapped_state[first_pos[root]]=state_count++;
     final_states[mapped_state[first_pos[root]]]=first_pos[root].count(node_count);
     while(unmarked_states.size()!=0)
     {
       set<int>s=unmarked_states.front();
       unmarked_states.pop();
       set<int>a;
       set<int>b;
      //  cout<<"s:\n";
       for(auto x: s)
       {
          // cout<<x<<" ";
          if(states_a.count(x))
          {
            a.insert(follow_pos[x].begin(),follow_pos[x].end());
          }
          else if(states_b.count(x))
          {
            b.insert(follow_pos[x].begin(),follow_pos[x].end());
          }
       }
      //  cout<<"\na:\n";
      //  for(auto x:a)
      //  cout<<x<<" ";
      //  cout<<endl;
      //  cout<<"\nb:\n";
      //  for(auto x:b)
      //  cout<<x<<" ";
      //  cout<<endl<<endl;
       if(a.size()!=0&&mapped_state.find(a)==mapped_state.end())
       {
        mapped_state[a]=state_count++;
        unmarked_states.push(a);
        final_states[mapped_state[a]]=a.count(node_count);
       }
       if(b.size()!=0&&mapped_state.find(b)==mapped_state.end())
       {
        mapped_state[b]=state_count++;
        unmarked_states.push(b);
        final_states[mapped_state[b]]=b.count(node_count);
       }
       if(a.size()!=0)
       transition_pair[{mapped_state[s],mapped_state[a]}].insert('a');
       if(b.size()!=0)
       transition_pair[{mapped_state[s],mapped_state[b]}].insert('b');
     }
    //  for (auto x:transition)
    //  {
    //    cout<<x.first.first<<"->"<<x.first.second<<"->"<<x.second<<endl;
    //  }
  }
  void generate_graphviz_code()
  {
    cout<<"digraph DFA {\n";
    cout<<"rankdir=LR;\n";
    cout<<"node[shape=doublecircle];";
    for(auto states : final_states)
    {
      if(states.second)
      cout<<states.first<<";";
    }
    cout<<"\n";
    cout<<"node[shape=circle];\n";
    for(auto transit : transition_pair)
    {
      int u=transit.first.first;
      int v=transit.first.second;
      set<char>alphabets=transit.second;
      if(alphabets.size()==2)
      {
        cout<<u<<"->"<<v<<"[label=\"a,b\"];\n";
      }
      else if(alphabets.count('a'))
      {
        cout<<u<<"->"<<v<<"[label=\"a\"];\n";
      }
      else
      {
        cout<<u<<"->"<<v<<"[label=\"b\"];\n";
      }
    }
    cout<<"}\n";
  }
%}

%union {
     int state_num;
};

%type<state_num>regex
%type<state_num>pattern2
%type<state_num>pattern1
%type<state_num>pattern
%type<state_num>or
%type<state_num>terms

%%

regex : pattern2 {
              $$=node_count;
              root=$$;
              node_count++;
              if(nullable[$1])
              {
                 first_pos[$$].insert(node_count);
              }
              first_pos[$$].insert(first_pos[$1].begin(),first_pos[$1].end());
              last_pos[$$].insert(node_count);
              for(auto x: last_pos[$1])
              {
                follow_pos[x].insert(node_count);
              }
      };
pattern2: pattern2 '|' pattern {
              $$=node_count;
              node_count++;
              nullable[$$]=(nullable[$1]|nullable[$3]);
              first_pos[$$].insert(first_pos[$3].begin(),first_pos[$3].end());
              first_pos[$$].insert(first_pos[$1].begin(),first_pos[$1].end());
              last_pos[$$].insert(last_pos[$1].begin(),last_pos[$1].end());
              last_pos[$$].insert(last_pos[$3].begin(),last_pos[$3].end());
          // cout<<"or:\n";
          // cout<<"state:\n";
          // cout<<$$<<endl;
          // cout<<"first_pos:\n";
          // for(auto x : first_pos[$$])
          // cout<<x<<" ";
          // cout<<endl;
          // cout<<"last_pos:\n";
          // for(auto x : last_pos[$$])
          // cout<<x<<" ";
          // cout<<endl<<endl;
        }
        | pattern {
              $$=$1;
        }
pattern : pattern1 {
               $$=$1;
        } 
        | pattern pattern1 {
              $$=node_count;
              node_count++;
              nullable[$$]=(nullable[$1]&nullable[$2]);
              if(nullable[$1])
              {
                 first_pos[$$].insert(first_pos[$2].begin(),first_pos[$2].end());
              }
              first_pos[$$].insert(first_pos[$1].begin(),first_pos[$1].end());
              if(nullable[$2])
              {
                 last_pos[$$].insert(last_pos[$1].begin(),last_pos[$1].end());
              }
              last_pos[$$].insert(last_pos[$2].begin(),last_pos[$2].end());
              for(auto x: last_pos[$1])
              {
                follow_pos[x].insert(first_pos[$2].begin(),first_pos[$2].end());
              }
          // cout<<"cat:\n";
          // cout<<"state:\n";
          // cout<<$$<<endl;
          // cout<<"first_pos:\n";
          // for(auto x : first_pos[$$])
          // cout<<x<<" ";
          // cout<<endl;
          // cout<<"last_pos:\n";
          // for(auto x : last_pos[$$])
          // cout<<x<<" ";
          // cout<<endl<<endl;
        };
pattern1 : terms {
         $$=$1;
         }
         | 'a' {
          $$=node_count;
          states_a.insert(node_count);
          first_pos[node_count].insert(node_count);
          last_pos[node_count].insert(node_count);
          // cout<<"a:\n";
          // cout<<"state:\n";
          // cout<<node_count<<endl;
          // cout<<"first_pos:\n";
          // for(auto x : first_pos[$$])
          // cout<<x<<" ";
          // cout<<endl;
          // cout<<"last_pos:\n";
          // for(auto x : last_pos[$$])
          // cout<<x<<" ";
          // cout<<endl<<endl;
          node_count++;
         }
         | 'b' {
          $$=node_count;
          states_b.insert(node_count);
          first_pos[node_count].insert(node_count);
          last_pos[node_count].insert(node_count);
          // cout<<"b:\n";
          // cout<<"state:\n";
          // cout<<node_count<<endl;
          // cout<<"first_pos:\n";
          // for(auto x : first_pos[$$])
          // cout<<x<<" ";
          // cout<<endl;
          // cout<<"last_pos:\n";
          // for(auto x : last_pos[$$])
          // cout<<x<<" ";
          // cout<<endl<<endl;
          node_count++;
         }
         |'a' '*' {
          states_a.insert(node_count);
          first_pos[node_count].insert(node_count);
          last_pos[node_count].insert(node_count);
          node_count++;
          $$=node_count;
          first_pos[node_count].insert(node_count-1);
          last_pos[node_count].insert(node_count-1);
          nullable[node_count]=true;
          for(auto x: last_pos[node_count])
          {
            follow_pos[x].insert(first_pos[node_count].begin(),first_pos[node_count].end());
          }
          // cout<<"a*:\n";
          // cout<<"state:\n";
          // cout<<node_count<<endl;
          // cout<<"first_pos:\n";
          // for(auto x : first_pos[$$])
          // cout<<x<<" ";
          // cout<<endl;
          // cout<<"last_pos:\n";
          // for(auto x : last_pos[$$])
          // cout<<x<<" ";
          // cout<<endl<<endl;
          node_count++;
         }
         | 'b' '*'{
          states_b.insert(node_count);
          first_pos[node_count].insert(node_count);
          last_pos[node_count].insert(node_count);
          node_count++;
          $$=node_count;
          first_pos[node_count].insert(node_count-1);
          last_pos[node_count].insert(node_count-1);
          nullable[node_count]=true;
          for(auto x: last_pos[node_count])
          {
            follow_pos[x].insert(first_pos[node_count].begin(),first_pos[node_count].end());
          }
          // cout<<"b*:\n";
          // cout<<"state:\n";
          // cout<<node_count<<endl;
          // cout<<"first_pos:\n";
          // for(auto x : first_pos[$$])
          // cout<<x<<" ";
          // cout<<endl;
          // cout<<"last_pos:\n";
          // for(auto x : last_pos[$$])
          // cout<<x<<" ";
          // cout<<endl<<endl;
          node_count++;
         };
terms : '(' pattern2 ')' '*' {
          // cout<<1<<endl;
          $$=node_count;
          first_pos[node_count]=first_pos[$2];
          last_pos[node_count]=last_pos[$2];
          nullable[node_count]=true;
          for(auto x: last_pos[node_count])
          {
            follow_pos[x].insert(first_pos[node_count].begin(),first_pos[node_count].end());
          }
          // cout<<"pattern*\n";
          // cout<<"state:\n";
          // cout<<node_count<<endl;
          // cout<<"first_pos:\n";
          // for(auto x : first_pos[$$])
          // cout<<x<<" ";
          // cout<<endl;
          // cout<<"last_pos:\n";
          // for(auto x : last_pos[$$])
          // cout<<x<<" ";
          // cout<<endl<<endl;
          node_count++;
      }
      | or {
        $$=$1;
      };
       
or : '(' pattern2 ')' {
       $$=$2;
   };

%%

void yyerror(char *s) {
    cerr<<s<<endl;
    exit(1);
}

int main(void) {
    yyparse();
    make_dfs(root);
    generate_graphviz_code();
}