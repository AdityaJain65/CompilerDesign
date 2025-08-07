l4: l4.l l4.y
	bison -d l4.y
	flex l4.l
	g++ -o $@ l4.tab.c lex.yy.c -lfl
