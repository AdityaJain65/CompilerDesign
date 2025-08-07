%token TYPE VARIABLE EQ POS_NUMBER PRINT OP SEMI POS_FLOAT NEG_NUMBER NEG_FLOAT
%left '+' '-' 
%left '*' '/'

%{
	#include <stdio.h>
	#include <string.h>
	#include <stdlib.h>
    struct var_type{
        char var_name[100];
        char type[10];
    };
	void yyerror(char *);
	int yylex(void);
	extern char *yytext;
    char* type;
    char* id;
    struct var_type map[100];
    int curr=0;
    int check;
    // char* op;
    // char* var_name;
    // char* var_name2;
    // char* var_name3;
    // char*num;
    // For negative just do [-]([0-9])+[.]([0-9])+
%}

%union {
    int num;
    int neg_num;
    float fnum;
    float neg_fnum;
    char*vtype;
    char*name;
    char*op;
};

%type<num> POS_NUMBER
%type<neg_num> NEG_NUMBER
%type<neg_fnum> NEG_FLOAT
%type<fnum> POS_FLOAT
%type<vtype> TYPE
%type<name> VARIABLE 
%type<op> OP

%%
program: lines

lines: oneline | oneline lines;
oneline: 
declaration|print|assign_simple|assign_complex;
declaration:
  TYPE VARIABLE SEMI {
          check=1;
          for(int i=0;i<curr;i++)
          {
            if(strcmp(map[i].var_name,$2)==0)
            {
                check=0;
                break;
            }
          }
          if(!check)
          {
            printf("variable %s redeclared!\n",$2);
          }
          else
          {
            if(strcmp($1, "int")==0)
            strcpy(map[curr].type,"%d");
            else
            strcpy(map[curr].type,"%f");
            strcpy(map[curr].var_name,$2);
            curr++;
            printf("%s %s;\n",$1,$2);
          }
	};
assign_simple:
  VARIABLE EQ POS_NUMBER SEMI {
            check=0;
            for(int i=0;i<curr;i++)
            {
                if(strcmp(map[i].var_name,$1)==0)
                {
                    check=1;
                    break;
                }
            }
            if(!check)
            {
                printf("variable %s undefined!\n",$1);
            }
            else
            {
                printf("%s = %d;\n",$1,$3);
            }
    }
    |VARIABLE EQ NEG_NUMBER SEMI {
            check=0;
            for(int i=0;i<curr;i++)
            {
                if(strcmp(map[i].var_name,$1)==0)
                {
                    check=1;
                    break;
                }
            }
            if(!check)
            {
                printf("variable %s undefined!\n",$1);
            }
            else
            {
                printf("%s = %d;\n",$1,$3);
            }
    }
    | VARIABLE EQ POS_FLOAT SEMI {
            check=0;
            for(int i=0;i<curr;i++)
            {
                if(strcmp(map[i].var_name,$1)==0)
                {
                    check=1;
                    break;
                }
            }
            if(!check)
            {
                printf("variable %s undefined!\n",$1);
            }
            else
            {
                printf("%s = %f;\n",$1,$3);
            }
    }
    | VARIABLE EQ NEG_FLOAT SEMI {
            check=0;
            for(int i=0;i<curr;i++)
            {
                if(strcmp(map[i].var_name,$1)==0)
                {
                    check=1;
                    break;
                }
            }
            if(!check)
            {
                printf("variable %s undefined!\n",$1);
            }
            else
            {
                printf("%s = %f;\n",$1,$3);
            }
    }
    | VARIABLE EQ VARIABLE SEMI {
            check=0;
            for(int i=0;i<curr;i++)
            {
                if(strcmp(map[i].var_name,$1)==0)
                {
                    check=1;
                    break;
                }
            }
            if(!check)
            {
                printf("variable %s undefined!\n",$1);
            }
            else 
            {
                check=0;
                for(int i=0;i<curr;i++)
                {
                    if(strcmp(map[i].var_name,$3)==0)
                    {
                        check=1;
                        break;
                    }
                }
                if(!check)
                {
                    printf("variable %s undefined!\n",$3);
                }
                else
                {
                    printf("%s = %s;\n",$1,$3);
                }
            }
    };
    assign_complex:
    VARIABLE EQ VARIABLE  OP VARIABLE SEMI{
            check=0;
            for(int i=0;i<curr;i++)
            {
                if(strcmp(map[i].var_name,$1)==0)
                {
                    check=1;
                    break;
                }
            }
            if(!check)
            {
                printf("variable %s undefined!\n",$1);
            }
            else 
            {
                check=0;
                for(int i=0;i<curr;i++)
                {
                    if(strcmp(map[i].var_name,$3)==0)
                    {
                        check=1;
                        break;
                    }
                }
                if(!check)
                {
                    printf("variable %s undefined!\n",$3);
                }
                else
                {
                    check=0;
                    for(int i=0;i<curr;i++)
                {
                    if(strcmp(map[i].var_name,$5)==0)
                    {
                        check=1;
                        break;
                    }
                }
                if(!check)
                {
                    printf("variable %s undefined!\n",$5);
                }
                else
                {
                    printf("%s = %s %s %s;\n",$1,$3,$4,$5);
                }
                }
            }
    }
    | VARIABLE EQ VARIABLE OP POS_NUMBER SEMI {
            check=0;
            for(int i=0;i<curr;i++)
            {
                if(strcmp(map[i].var_name,$1)==0)
                {
                    check=1;
                    break;
                }
            }
            if(!check)
            {
                printf("variable %s undefined!\n",$1);
            }
            else 
            {
                check=0;
                for(int i=0;i<curr;i++)
                {
                    if(strcmp(map[i].var_name,$3)==0)
                    {
                        check=1;
                        break;
                    }
                }
                if(!check)
                {
                    printf("variable %s undefined!\n",$3);
                }
                else
                {
                    printf("%s = %s %s %d;\n",$1,$3,$4,$5);
                }
            }
    }
    | VARIABLE EQ VARIABLE OP POS_FLOAT SEMI {
            check=0;
            for(int i=0;i<curr;i++)
            {
                if(strcmp(map[i].var_name,$1)==0)
                {
                    check=1;
                    break;
                }
            }
            if(!check)
            {
                printf("variable %s undefined!\n",$1);
            }
            else 
            {
                check=0;
                for(int i=0;i<curr;i++)
                {
                    if(strcmp(map[i].var_name,$3)==0)
                    {
                        check=1;
                        break;
                    }
                }
                if(!check)
                {
                    printf("variable %s undefined!\n",$3);
                }
                else
                {
                    printf("%s = %s %s %f;\n",$1,$3,$4,$5);
                }
            }
    };
    print:
     PRINT VARIABLE SEMI {
            check=0;
            id="!";
            for(int i=0;i<curr;i++)
            {
                if(strcmp(map[i].var_name,$2)==0)
                {
                    check=1;
                    id=map[i].type;
                    break;
                }
            }
            if(!check)
            {
                printf("variable %s undefined!\n",$2);
            }
            else
            {
                printf("printf(\"%s\\n\", %s);\n",id,$2);
            }
    }
    ;
%%

void yyerror(char *s) {
    fprintf(stderr, "%s\n", s);
}

int main(void) {
    printf("void main(){\n");
    yyparse();
    printf("}\n");
    return 0;
}
