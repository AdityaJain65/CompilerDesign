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
  map<int,bool>true_conjuncts;
  set<char>all_variables;
  int num_varaibles;
  class node{
    public:
      char var;
      node*left;
      node*right;
      node*parent;
      node()
      {
        var='!';
        left=nullptr;
        right=nullptr;
        parent=nullptr;
      }
  };
  vector<vector<node*>>level_nodes;
  class pass_paramters{
    public:
    int index;
    int value;
    node*current;
    pass_paramters()
    {
      index=-1;
      value=-1;
      current=nullptr;
    }
  };
  node*root=nullptr;
  void create_robdd()
  {
    for(int i=num_varaibles-1;i>=0;i--)
    {
      for(int j=0;j<level_nodes[i].size();j++)
      {
        if(level_nodes[i][j]->left==level_nodes[i][j]->right)
        {
          // cout<<1<<" "<<level_nodes[i][j]->var<<endl;
          if(level_nodes[i][j]==root)
          {
            node*temp=root;
            root=level_nodes[i][j]->left;
            free(temp);
          }
          else
          {
            if(level_nodes[i][j]->parent->left==level_nodes[i][j])
            {
              node*temp=level_nodes[i][j];
              level_nodes[i][j]->parent->left=level_nodes[i][j]->left;
              level_nodes[i][j]->left->parent=level_nodes[i][j]->parent;
              //cout<<"++"<<level_nodes[i][j]<<endl;
              //cout<<level_nodes[i][j]->parent->left<<" "<<level_nodes[i][j]->parent<<endl;
              free(temp);
            }
            else
            {
              node*temp=level_nodes[i][j];
              level_nodes[i][j]->parent->right=level_nodes[i][j]->left;
              level_nodes[i][j]->left->parent=level_nodes[i][j]->parent;
              //cout<<"++"<<level_nodes[i][j]<<endl;
              //cout<<level_nodes[i][j]->parent->right<<" "<<level_nodes[i][j]->parent<<endl;
              free(temp);
            }
          }
          level_nodes[i][j]=nullptr;
        }
      }
      map<pair<node*,node*>,vector<node*>>mp;
      for(int j=0;j<level_nodes[i].size();j++)
      {
         if(level_nodes[i][j]!=nullptr)
         {
                 //cout<<"***\n"<<level_nodes[i][j]<<" "<<level_nodes[i][j]->left<<" "<<level_nodes[i][j]->right<<endl;
                 mp[{level_nodes[i][j]->left,level_nodes[i][j]->right}].push_back(level_nodes[i][j]);
                //  cout<<level_nodes[i][j]->var<<endl;
         }
      }
      for(auto x :mp)
      {
        vector<node*>same_vector=x.second;
        // cout<<same_vector.size()<<endl;
        if(same_vector.size()==1)
        continue;
        // cout<<2<<" "<<same_vector[0]->var<<endl;
        node*new_node=new node();
        new_node->left=same_vector[0]->left;
        new_node->right=same_vector[0]->right;
        new_node->var=same_vector[0]->var;
        for(int i=0;i<same_vector.size();i++)
        {
           node*temp=same_vector[i];
           if(temp->parent->left==temp)
           temp->parent->left=new_node;
           else
           temp->parent->right=new_node;
           free(temp);
        }
      }
    }
  }
  void create_bdd()
  {  
     num_varaibles=all_variables.size();
     level_nodes.resize(num_varaibles);
     char variables[num_varaibles];
     int index=0;
     for(auto var : all_variables)
     {
      variables[index++]=var;
     }
     index=0;
     root=new node();
     root->var=variables[0];
     node*zero_leaf=new node();
     zero_leaf->var='0';
     node*one_leaf=new node();
     one_leaf->var='1';
     queue<pass_paramters>q;
     pass_paramters temp;
     temp.index=0;
     temp.value=0;
     temp.current=root;
     q.push(temp);
     while(!q.empty())
     {
      pass_paramters temp=q.front();
      level_nodes[temp.index].push_back(temp.current);
      q.pop();
      if(temp.index!=num_varaibles-1)
      {
        node*left_child=new node();
        left_child->parent=temp.current;
        temp.current->left=left_child;
        left_child->var=variables[temp.index+1];
        pass_paramters temp_left;
        temp_left.index=temp.index+1;
        temp_left.current=left_child;
        temp_left.value=(temp.value);
        q.push(temp_left);
        node*right_child=new node();
        right_child->parent=temp.current;
        right_child->var=variables[temp.index+1];
        pass_paramters temp_right;
        temp_right.index=temp.index+1;
        temp_right.current=right_child;
        temp.current->right=right_child;
        temp_right.value=(1<<(variables[temp.index]-'a')|temp.value);
        q.push(temp_right);
      }
      else
      {
        int left_value=temp.value;
        if(true_conjuncts[left_value])
        {
          temp.current->left=one_leaf;
        }
        else
        {
          temp.current->left=zero_leaf;
        }
        int right_value=temp.value|(1<<(variables[temp.index]-'a'));
        if(true_conjuncts[right_value])
        {
          temp.current->right=one_leaf;
        }
        else
        {
          temp.current->right=zero_leaf;
        }
      }
     }
    //  for(int i=0;i<num_varaibles;i++)
    //  cout<<level_nodes[i].size()<<endl;
     create_robdd();
  }
  void print_output()
  {
    queue<pair<node*,int>>q;
    q.push({root,0});
    int index=0;
    map<node*,bool>visited;
    visited[root]=true;
    while(!q.empty())
    {
      vector<node*>temp_vector;
      while(q.size()>0&&q.front().second==index)
      {
        temp_vector.push_back(q.front().first);
        q.pop();
      }
      index++;
      for(auto temp:temp_vector)
      {
      if(temp->left!=nullptr)
      {
        cout<<'('<<temp->var<<",0) -> "<<temp->left->var<<endl;
        if(!visited[temp->left])
        {
          q.push({temp->left,index});
          visited[temp->left]=true;
        }
      }
      }
      for(auto temp:temp_vector)
      {
      if(temp->right!=nullptr)
      {
        cout<<'('<<temp->var<<",1) -> "<<temp->right->var<<endl;
        if(!visited[temp->right])
        {
          q.push({temp->right,index});
          visited[temp->right]=true;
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

%token<variable>  VARIABLE
%type<number> one_var and_part 

%%

program : conjunct_list{create_bdd();print_output();};

conjunct_list : conjunct '|' conjunct_list | conjunct;

conjunct : '(' and_part ')'{
             true_conjuncts[$2]=true;
        };
and_part : one_var '&' and_part {
              $$=($1|$3);
         }| one_var{
          $$=$1;
         };
one_var : VARIABLE {
            char var=*($1);
            $$=(1<<(var-'a'));
            all_variables.insert(var);
        }| '~' VARIABLE{
          $$=0;
          char var=*($2);
          all_variables.insert(var);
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