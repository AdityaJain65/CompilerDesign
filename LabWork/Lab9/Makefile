l9: l9.l l9.y
	bison -d l9.y
	flex l9.l
	g++ -o $@ l9.tab.c lex.yy.c -lfl
