#!/bin/bash

flex a4.l
bison -dy a4.y
g++ lex.yy.c y.tab.c

for i in {1..12}
do
  ./a.exe ./input_tac/test_case$i.txt ./input_query/test_case$i.txt 
  diff -w ./output/test_case$i.txt test_case$i.txt
  echo "test_case$i passed"
done