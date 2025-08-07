
/* A Bison parser, made by GNU Bison 2.4.1.  */

/* Skeleton interface for Bison's Yacc-like parsers in C
   
      Copyright (C) 1984, 1989, 1990, 2000, 2001, 2002, 2003, 2004, 2005, 2006
   Free Software Foundation, Inc.
   
   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.
   
   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.
   
   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <http://www.gnu.org/licenses/>.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.
   
   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */


/* Tokens.  */
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
   /* Put the tokens into the symbol table, so that GDB and other debuggers
      know about them.  */
   enum yytokentype {
     EQ = 258,
     INT = 259,
     MAIN = 260,
     IF = 261,
     ELSE = 262,
     RETURN = 263,
     VOID = 264,
     AND = 265,
     OR = 266,
     DERMARCATOR = 267,
     DEAD = 268,
     REACHABLE = 269,
     SELF = 270,
     RECURSIVE = 271,
     EVENTUALLY = 272,
     CO = 273,
     DEPTH = 274,
     VARIABLE = 275,
     INT_NUMBER = 276,
     COMPARE = 277
   };
#endif
/* Tokens.  */
#define EQ 258
#define INT 259
#define MAIN 260
#define IF 261
#define ELSE 262
#define RETURN 263
#define VOID 264
#define AND 265
#define OR 266
#define DERMARCATOR 267
#define DEAD 268
#define REACHABLE 269
#define SELF 270
#define RECURSIVE 271
#define EVENTUALLY 272
#define CO 273
#define DEPTH 274
#define VARIABLE 275
#define INT_NUMBER 276
#define COMPARE 277




#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
typedef union YYSTYPE
{

/* Line 1676 of yacc.c  */
#line 129 "temp.y"

    char* compare; 
    char* int_number;
    char* var_name;
    int count=0;



/* Line 1676 of yacc.c  */
#line 105 "y.tab.h"
} YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define yystype YYSTYPE /* obsolescent; will be withdrawn */
# define YYSTYPE_IS_DECLARED 1
#endif

extern YYSTYPE yylval;


