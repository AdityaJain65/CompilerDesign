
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
  int count1=0;
  map<int,map<string,map<int,int>>>map_track;
  map<string,map<string,map<int,int>>>polynomials;
  map<string,int>values;
  int power(int a,int b)
  {
    int c=1;
    for(int i=0;i<b;i++)
    c*=a;
    return c;
  }
  map<string,map<int,int>>multiply_coefficients(int coeff,map<string,map<int,int>>poly)
  {
    map<string,map<int,int>>temp=poly;
    for(auto ptr=temp.begin();ptr!=temp.end();ptr++)
    {
      string variable=ptr->first;
      for(auto ptr1=ptr->second.begin();ptr1!=ptr->second.end();ptr1++)
      {
        (ptr1->second)*=(coeff);
      }
    }
    return temp;
  }
  map<string,map<int,int>>add_polynomials(map<string,map<int,int>>poly_1,map<string,map<int,int>>poly_2)
  {
    map<string,map<int,int>>temp=poly_1;
    for(auto map_v : poly_2)
    {
      for(auto x : map_v.second)
      {
          temp[map_v.first][x.first]+=x.second;
      }
    }
    return temp;
  }
  map<string,map<int,int>>subtract_polynomials(map<string,map<int,int>>poly_1,map<string,map<int,int>>poly_2)
  {
    map<string,map<int,int>>temp=poly_1;
    for(auto map_v : poly_2)
    {
      for(auto x : map_v.second)
      {
          temp[map_v.first][x.first]-=x.second;
      }
    }
    return temp;
  }
  void evaluate_polynomial(string poly)
  {
    int value=0;
    for(auto map_v : polynomials[poly])
    {
        string var=map_v.first;
        for(auto x : map_v.second)
        {
            // cout<<x.second<<" "<<x.first<<" "<<values[var]<<endl;
            if(var!="constants")
            value+=(x.second)*(power(values[var],x.first));
            else
            value+=x.second;
            // cout<<var<<" "<<value<<endl;
        }
    }
    cout<<poly<<": "<<value<<endl;
  }
%}

%union {
    char* polynomial;
    int number;
    int number1;
    char* var;
};

%token<number> INT
%token<polynomial> POLY
%type<var> variable 
%type<number>exp coefficient 
%type<number1>rhs term one_term

%%
code :program;
program : assignment program | compute;
compute : evaluate compute | ;
assignment : POLY '=' rhs{
  polynomials[$1]=map_track[$3];
};
rhs : rhs '+' term {
   $$=count1++;
   map_track[$$]=add_polynomials(map_track[$1],map_track[$3]);
}|  rhs '-' term{
   $$=count1++;
   map_track[$$]=subtract_polynomials(map_track[$1],map_track[$3]);
}| term{
  $$=count1++;
  map_track[$$]=map_track[$1];
};
term : '-' one_term 
  {
  $$=count1++;
  map_track[$$]=multiply_coefficients(-1,map_track[$2]);
}| '+' one_term 
  {
  $$=count1++;
  map_track[$$]=map_track[$2];
}| one_term
  {
  $$=count1++;
  map_track[$$]=map_track[$1];
};
one_term : coefficient variable{} exp{
  $$=count1++;
    map_track[$$][$2][$4]+=$1;
} | INT {
  $$=count1++;
  map_track[$$]["constants"][0]+=$1;
}|POLY{
  $$=count1++;
  map_track[$$]=polynomials[$1];
};
coefficient :  INT {
    $$=$1;
}|{$$=1;};
variable : 'x' {
            $$=strdup("x");
          }| 'y' {
            $$=strdup("y");
          }| 'z' {
           $$=strdup("z");
          };
exp : {
  $$=1;
}| '^' INT{
     $$=$2; 
};
evaluate: POLY ':' initialise{
  string poly=$1;
  evaluate_polynomial(poly);
  values.clear();
};
initialise : | list;
list : variable '=' INT {
  values[$1]=$3;
}|  variable '=' INT ',' list{
  values[$1]=$3;
}|variable '=' '-' INT {
  values[$1]=(-1)*$4;
}|  variable '=' '-' INT ',' list{
  values[$1]=(-1)*$4;};
%%

void yyerror(char *s) {
    cerr<<s<<endl;
    exit(1);
}

int main(void) {
    yyparse();
    return 0;
}