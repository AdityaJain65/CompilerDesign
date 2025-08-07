%token EQ LEFT RIGHT TEXT
%left '+' '-' 
%left '*' '/'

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
    set<string>not_closed;
    map<string,string>mp;
    string temp;
    struct ID{
         int id_present;
         char* id;
    };
    map<string,string>attribute_value;
    int track_time;
    char*temp1;
    set<string>ids;
    bool id_present;
    map<pair<string,string>,string>id_attribute_value;
    map<string,int>entry_time;
    map<string,int>exit_time;
    bool id_already_present(string id)
    {
        return (ids.count(id));
    }
    void getValue(string id,string attribute)
    {
        if(id_attribute_value.find({id,attribute})!=id_attribute_value.end())
        cout<<"\""<<id_attribute_value[{id,attribute}]<<"\""<<endl;
        else
        {
            cout<<"such a pair of id and attribute doesn't exist!\n";
        }
    }
    void isNested(string id1,string id2)
    {
          if(ids.count(id1)==0)
          {
            cout<<"element with id \"" + id1 +"\" doesn't exist!\n";
          }
          else if(ids.count(id2)==0)
          {
            cout<<"element with id \"" + id2+ "\" doesn't exist!\n";
          }
          else
          {
            if(entry_time[id2]<entry_time[id1]&&exit_time[id2]>exit_time[id1])
            {
                cout<<"Yes\n";
            }
            else if(entry_time[id1]<entry_time[id2]&&exit_time[id1]>exit_time[id2])
            {
                cout<<"Yes\n";
            }
            else
            {
                cout<<"No\n";
            }
          }
    }
%}

%union {
    int check;
    char* opentype;
    char* closetype;
    char* attribute;
    struct ID* track;
    char* value;
    char* text;
    void *child_vector;
};

%token<opentype> TAG
%token<closetype>CLOSE_TAG
%token<attribute>ATTRIBUTE
%token<value>VALUE
%type<value>oneline
%type<value>attributes
%type<value>multiple_attributes
%type<check>one_attribute
%type<child_vector>lines;
%%
lines : lines oneline text
      |
      ;
oneline   :   '<' TAG attributes '>' text lines '<' CLOSE_TAG '>'{
                if(strcmp($3,"no_id")!=0)
                {
                // cout<<1<<endl;
                // cout<<$3->id_present<<endl;
                // cout<<($3)->id<<endl;
                $$=strdup($3);
                // cout<<1<<endl;
                exit_time[$$]=track_time;
                track_time++;
                // cout<<entry_time[$$]<<" "<<exit_time[$$]<<" "<<$$<<endl;
                }
                if(strcmp($2,$8)!=0)
                {
                    temp="opening and closing tag doesn't match, error";
                    yyerror(strdup(temp.c_str()));
                }
            }
        ;
attributes: {$$=strdup("no_id");}| multiple_attributes{
    attribute_value.clear();
    $$=$1;};
multiple_attributes: one_attribute {
    if($1==1)
    {
        $$=strdup(temp1);
    }
    else
    {
        $$=strdup("no_id");
    }
    if(attribute_value.find("id")!=attribute_value.end())
    {
        entry_time[attribute_value["id"]]=track_time;
        track_time++;
        temp=attribute_value["id"];
        for(auto ptr: attribute_value)
        {
        id_attribute_value.insert({{temp,ptr.first},ptr.second});
        }
    }
}|one_attribute multiple_attributes{
       if($1==1)
    {
        //
        $$=strdup(temp1);
        // $$->id_present=1;
    }
    else
    {
        $$=$2;
    }
};
one_attribute: ATTRIBUTE EQ VALUE{
    temp=$3;
    temp.pop_back();
    temp.erase(0,1);
    attribute_value.insert({$1,temp});
    if(strcmp($1,"id")==0)
    {
        $$=1;
        temp1=$3;
        temp1++;
        temp1[strlen(temp1)-1]=0;
        if(id_already_present(temp))
        {
            temp="id already exists, error";
            yyerror(strdup(temp.c_str()));
        }
        else
        ids.insert(temp);
    }
    else
    {
        $$=2;
    }
};
text : | multiple_text;
multiple_text: X | X multiple_text;
X: ATTRIBUTE|TEXT;
%%

void yyerror(char *s) {
    fprintf(stderr, "%s on line %d\n", s,num_lines+1);
    exit(1);
}

int main(void) {
    yyparse();
    getValue("img1", "src");
    getValue("mytab", "src");
}